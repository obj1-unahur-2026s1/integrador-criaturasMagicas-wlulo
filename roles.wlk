import criaturas.*
object guardian{
    method extraDelRol(){
        return 100
    }
    method esExtraordinario(unaCriatura){
        return unaCriatura.poderMagico() > 50
    }
    method rolRitual(){
        return new Domador(mascotas = [new Mascota(edad = 1, tieneCuernos = false)]) 
    }
}

class Domador{
    const mascotas= []
    method extraDelRol(){
        return 150 * self.cantMascotasConCuernos()
    }
    method entrenarMascota(unaMascota){
        return mascotas.add(unaMascota)
    }
    method esExtraordinario(unaCriatura){
        return unaCriatura.poderMagico() >= 15 and
        mascotas.all({m=> m.esVeterana()})
    }
    method rolRitual(){
        if(self.cantMascotasConCuernos() > 0){
            return hechicero
        }
        else{
            self.error("no se puede cambiar de rol")
        }
    }
    method cantMascotasConCuernos(){
        return mascotas.count({m=> m.tieneCuernos()})
    }
}

object hechicero{
    method extraDelRol(){
        return 0
    }
    method esExtraordinario(unaCriatura){
        return true
    }
    method rolRitual(){
        return guardian
    }
}

class Mascota{
    var edad
    const tieneCuernos = true
    method cumplirAños(){
        edad += 1
    }
    method tieneCuernos(){
        return tieneCuernos
    }
    method esVeterana(){
        return edad >= 10
    }

}