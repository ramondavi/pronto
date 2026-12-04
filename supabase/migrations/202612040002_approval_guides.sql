update public.knowledge_base_entries
set body_html = replace(body_html,
  'Você informará um link para o PDF completo; o Pronto! não recebe esse arquivo. Se o trabalho exigir folha, página ou ata de aprovação, confira se ela está no PDF final.',
  'Se houver assinatura manuscrita na ata, informe o link público de uma pasta com o PDF do trabalho sem a ata e o PDF separado da ata assinada. Se todas as assinaturas forem eletrônicas, informe o link do PDF com a ata incluída.')
where slug = 'preparar-solicitacao';

update public.knowledge_base_entries
set body_html = body_html || '<h2>Arquivos para o depósito</h2><p>Se houver assinatura manuscrita, deposite o PDF do trabalho com a ficha e sem a ata. Envie a ata em PDF separado com acesso restrito. Se todas as assinaturas forem eletrônicas, mantenha a ata dentro do PDF do trabalho com a ficha.</p>'
where slug = 'concluir-autodeposito';

update public.staff_guide_pages
set draft_html = case when draft_html = published_html then draft_html || '<p>Se houver assinatura manuscrita, confira na pasta o PDF final do trabalho e o PDF separado da ata, incluindo data e assinaturas.</p>' else draft_html end,
    published_html = published_html || '<p>Se houver assinatura manuscrita, confira na pasta o PDF final do trabalho e o PDF separado da ata, incluindo data e assinaturas.</p>'
where published_slug = 'conferir-declaracoes-acesso-trabalho';
