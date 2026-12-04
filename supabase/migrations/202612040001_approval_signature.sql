alter table public.cataloging_requests
  add column approval_signature text
  check (approval_signature in ('handwritten', 'electronic'));

create or replace function public.open_student_request_v12(payload jsonb)
returns table (request_id uuid, generated_protocol text)
language plpgsql security definer set search_path = '' as $$
declare
  deposit_text text := payload ->> 'depositDate';
  defense_text text := payload ->> 'defenseDate';
  deposit_value date;
  defense_value date;
  safe_payload jsonb;
  created_id uuid;
  created_protocol text;
begin
  if public.has_retrospective_access() and coalesce((payload #>> '{people,birthYearAcknowledged}')::boolean,false) then raise exception 'representative_is_not_author'; end if;
  if deposit_text is null or defense_text is null
    or deposit_text !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
    or defense_text !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' then
    raise exception 'valid_cataloging_dates_required';
  end if;
  begin
    deposit_value := deposit_text::date;
    defense_value := defense_text::date;
  exception when datetime_field_overflow or invalid_datetime_format then
    raise exception 'valid_cataloging_dates_required';
  end;
  if extract(year from deposit_value) < 1900 or defense_value > deposit_value
    or extract(year from defense_value) < 1900 then
    raise exception 'valid_cataloging_dates_required';
  end if;

  safe_payload := jsonb_set(payload, '{depositYear}', to_jsonb(extract(year from deposit_value)::integer), true);
  safe_payload := jsonb_set(safe_payload, '{defenseYear}', to_jsonb(extract(year from defense_value)::integer), true);
  select opened.request_id, opened.generated_protocol into created_id, created_protocol
    from public.open_student_request_v11(safe_payload) opened;
  update public.request_card_details
    set deposit_date = deposit_value, defense_date = defense_value
    where request_card_details.request_id = created_id;
  update public.cataloging_requests
    set approval_signature = payload ->> 'approvalSignature'
    where id = created_id;
  return query select created_id, created_protocol;
end;
$$;
