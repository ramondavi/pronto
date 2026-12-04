export function GovernmentBar({ portalLabel = "Portal do Governo Brasileiro" }: { portalLabel?: string }) {
  return <div id="barra-brasil"><nav id="menu-barra-temp" aria-label={portalLabel}>
    <a href="https://www.gov.br/">{portalLabel}</a>
    <a href="https://www.gov.br/pt-br/servicos">Serviços</a>
    <a href="https://www.gov.br/acessoainformacao/">Acesso à informação</a>
  </nav></div>;
}
