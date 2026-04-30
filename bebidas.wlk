object whisky {
  method rendimientoQueOtorga(dosisConsumida) = 0.9 ** dosisConsumida
}

object terere {
  method rendimientoQueOtorga(dosisConsumida) = 1.max(0.1 * dosisConsumida)
}

object cianuro {
  method rendimientoQueOtorga(dosisConsumida) = 0
}

// NUEVAS BEBIDAS

object licudado{
  const frutas = #{}

  method agregarFruta(unaFruta){
    frutas.add(unaFruta)
  }

  method limpiar(){
    frutas.clear()
  }

  method rendimientoQueOtorga(dosisConsumida){
      const rendimientoPorLitro = frutas.sum({f => f.nutrientes()})
      return (rendimientoPorLitro * dosisConsumida) / 1000
  }
}

object aguaSaborizada{
   var property bebidaBase = whisky

   method rendimientoQueOtorga(dosisConsumida){

    const dosisBebida = dosisConsumida / 4

    const aporteBebida = bebidaBase.rendimientoQueOtorga(dosisBebida)

    return 1 + aporteBebida
  }
}

object coctel{
   const bebidas = [ ]

   method agregarBebida(unaBebida){
      bebidas.add(unaBebida)
   }

   method rendimientoQueOtorga(dosisConsumida){

      const dosisIndividual = dosisConsumida / bebidas.size()

      const rendimientos = bebidas.map({b => b.rendimientoQueOtorga(dosisIndividual)})

      return rendimientos.fold(1, { acum, n => acum * n })    
  }
}
