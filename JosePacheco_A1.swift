struct Producto {
    var nombre: String
    var precio: Double
    var stock: Int
}

// Productos
var productos = [
    Producto(nombre: "Blusa Casual", precio: 299.0, stock: 15),
    Producto(nombre: "Pantalón de vestir", precio: 499.0, stock: 30),
    Producto(nombre: "Vestido de gala ", precio: 799.0, stock: 25),
    Producto(nombre: "Zapato para caballero", precio: 399.0, stock: 18)
]

func mostrarMenu() {
    print("\nBoutique Norma")
    print("Artículos disponibles:")
    for (index, producto) in productos.enumerated() {
        print("\(index + 1). \(producto.nombre) - $\(producto.precio) (Stock: \(producto.stock))")
    }
    print("5. Salir")
}

func procesarCompra(indice: Int) {
    let producto = productos[indice]
    print("Has elegido: \(producto.nombre)")
    print("¿Cuantas unidades deseas comprar?")
    
    if let cantidadStr = readLine(), let cantidad = Int(cantidadStr) {
        if cantidad <= producto.stock {
            let total = Double(cantidad) * producto.precio
            print("Compra exitosa: \(cantidad) x \(producto.nombre)")
            print("Total a pagar: $\(total)")
            productos[indice].stock -= cantidad
        } else {
            print("No hay suficiente stock disponible.")
        }
    } else {
        print("Entrada no válida.")
    }
}

// Bucle
var salir = false
while !salir {
    mostrarMenu()
    print("Elige un número del 1 al 5:")
    
    if let opcionStr = readLine(), let opcion = Int(opcionStr) {
        if opcion >= 1 && opcion <= 4 {
            procesarCompra(indice: opcion - 1)
        } else if opcion == 5 {
            print("Gracias por visitar Boutique Norma.")
            salir = true
        } else {
            print("Opción no válida.")
        }
    } else {
        print("Entrada no válida.")
    }
}
