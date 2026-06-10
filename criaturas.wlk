import roles.*
class Criatura{
  var poderMagico
  var astucia
  var rol
  method cambiarAstucia(unaCantidad){
    astucia = unaCantidad
  }
  method perder15DePoder(){
    poderMagico = poderMagico * 0.85
  }
  method poderOfensivo(){
    return poderMagico * 10 + rol.extraDelRol()
  }

  method extraDelRol(){
    return rol.extraDelRol()
  }
  method esAstuta()
  method esExtraordinaria(){
    return rol.esExtraordinario()
  }

  method esFormidable(){
    return self.esAstuta() or self.esExtraordinaria()
  }
  method ritual(){
    rol = rol.rolRitual()
  }
}

class Hada inherits Criatura{
  var kilometrosVolables = 2
  method aumentarKilometros(){
    kilometrosVolables = (kilometrosVolables + 1).min(25)
  }
  override method esAstuta(){
    return astucia > 50
  }
  override method esExtraordinaria(){
    return super() and kilometrosVolables > 10
  }
}

class Duende inherits Criatura{
  override method poderOfensivo(){
    return super()* 1.1  
  }
}

class Colonia{
  const criaturas = []

  method poderOfensivo(){
    return criaturas.sum({c=>c.poderOfensivo()})
  }
  method cantidadDeCriaturasFormidables(){
    return criaturas.count({c=>c.esFormidable()})
  }
  method atacarA(unArea){
    if(self.poderOfensivo()> unArea.poderDefensivo()){
      unArea.esUsurpada(self)
    }
    else{
      criaturas.forEach({c=> c.perder15DePoder()})
    }
  }
}

class Area{
  var colonia = new Colonia(criaturas = [])
  method poderDefensivo()
  method esUsurpada(unaColonia){
    colonia = unaColonia
  }
}
class Castillo inherits Area{
  override method poderDefensivo(){
    return 200 * colonia.cantidadDeCriaturasFormidables()
  }
}

class Claro inherits Area{
  override method poderDefensivo(){
    return 100 + colonia.poderDefensivo()
  }
}