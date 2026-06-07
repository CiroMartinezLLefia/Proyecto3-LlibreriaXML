(: Consulta 1: Llistar tots els llibres de tots els catàlegs de la base de dades :)
<resultat>
  {
    for $llibre in collection("LlibreriaDB")/cataleg/llibres/llibre
    order by $llibre/titol
    return
      <llibre>
        <titol>{data($llibre/titol)}</titol>
        <autor>{data($llibre/autor)}</autor>
        <isbn>{data($llibre/isbn)}</isbn>
        <any>{data($llibre/any)}</any>
        <editorial>{data($llibre/editorial)}</editorial>
        <preu>{data($llibre/preu)}</preu>
        <llibreria>{data($llibre/ancestor::cataleg/llibreria/nom)}</llibreria>
      </llibre>
  }
</resultat>
