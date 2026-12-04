"use client";

import { usePathname } from "next/navigation";
import { useState } from "react";
import Script from "next/script";
import { GovernmentBar } from "./government-bar";

export function ConditionalGovernmentBar({ portalLabel }: { portalLabel: string }) {
  const pathname = usePathname();
  const [useCapeScript, setUseCapeScript] = useState(false);
  if (pathname.startsWith("/guia-equipe")) return null;
  return <>
    <GovernmentBar portalLabel={portalLabel} />
    {useCapeScript ? (
      <Script id="barra-brasil-capes" src="https://barrabrasil.capes.gov.br/2.0/barra_2.0.js" strategy="afterInteractive" />
    ) : (
      <Script id="barra-brasil-oficial" src="https://barra.brasil.gov.br/barra_2.0.js" strategy="afterInteractive" onError={() => setUseCapeScript(true)} />
    )}
  </>;
}
