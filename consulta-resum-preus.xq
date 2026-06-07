(: Consulta 3: Resum de cada llibreria amb el recompte de llibres i el preu mitjà :)
<resum-llibreries>
  {
    for $cat in collection("LlibreriaDB")/cataleg
    let $llibres := $cat/llibres/llibre
    let $preus := $llibres/preu
    return
      <llibreria>
        <nom>{data($cat/llibreria/nom)}</nom>
        <ciutat>{data($cat/llibreria/ciutat)}</ciutat>
        <total-llibres>{count($llibres)}</total-llibres>
        <preu-mitja>
          {
            if (exists($preus)) then
              round(avg($preus) * 100) div 100
            else
              "N/D"
          }
        </preu-mitja>
      </llibreria>
  }
</resum-llibreries>
