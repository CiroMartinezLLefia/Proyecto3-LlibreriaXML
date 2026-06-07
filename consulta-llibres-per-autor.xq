(: Consulta 2: Llistar els llibres d'un autor concret passat com a paràmetre :)
declare variable $autor as xs:string external := "Miguel de Cervantes";

<resultat autor="{$autor}">
  {
    for $llibre in collection("LlibreriaDB")/cataleg/llibres/llibre[autor = $autor]
    order by $llibre/any descending
    return
      <llibre>
        <titol>{data($llibre/titol)}</titol>
        <isbn>{data($llibre/isbn)}</isbn>
        <any>{data($llibre/any)}</any>
        <editorial>{data($llibre/editorial)}</editorial>
        <preu>{data($llibre/preu)}</preu>
        <llibreria>{data($llibre/ancestor::cataleg/llibreria/nom)}</llibreria>
      </llibre>
  }
</resultat>
