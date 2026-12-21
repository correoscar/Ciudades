Telemetria = class
  
  
  init = function()
    dominio = "https://arteenmedida.com/api/resultados"
  end
  
  saveResults = function(tiempo, gana)
    system.javascript("fetch('" + dominio + "', {
            method: 'POST',
            headers: {'Content-Type': 'application/json'},
            body: JSON.stringify({ tiempo: " + tiempo + ",resultado:" + gana + " })
            })")
  end
  
  
end