// 1. crear la clase productos con atributos: codigo, nombre,categoria, precio, cantidad.class
// 2. crea un metodo para mostrar la informacion completa del productos
// 3. crea una clase llamada
// carritocompra con unas lista de tipo productos y dos metodos, 
//uno para agregar productos a comprar y el otro para imprimir el total de la compra


// 1. Clase Producto con atributos
class Producto {
  String codigo;
  String nombre;
  String categoria;
  double precio;
  int cantidad;

  // Constructor
  Producto(this.codigo, this.nombre, this.categoria, this.precio, this.cantidad);

  // 2. Método para mostrar la información completa del producto
  void mostrarInformacion() {
    print("Código: $codigo");
    print("Nombre: $nombre");
    print("Categoría: $categoria");
    print("Precio: \$${precio.toStringAsFixed(3)}");
    print("Cantidad: $cantidad");
    print("------------------------------------");
  }
}

// 3. Clase CarritoCompra
class CarritoCompra {
  List<Producto> productos = [];

  // Método para agregar productos al carrito
  void agregarProducto(Producto producto) {
    productos.add(producto);
    print("✅ Producto '${producto.nombre}' agregado al carrito.\n");
  }

  // Método para imprimir el total de la compra
  void imprimirTotal() {
    double total = 0;
    for (var producto in productos) {
      total += producto.precio * producto.cantidad;
    }

    print("====================================");
    print("🛒 Total de la compra: \$${total.toStringAsFixed(3)}");
    print("====================================");
  }
}

void main() {
  // Crear productos
  var p1 = Producto("001", "Shampoo", "Cuidado capilar", 15.50, 2);
  var p2 = Producto("002", "Acondicionador", "Hidratador capilar", 8.75, 1);
  var p3 = Producto("003", "Jabón", "Higiene", 3.20, 3);

  // Crear carrito y agregar productos
  var carrito = CarritoCompra();
  carrito.agregarProducto(p1);
  carrito.agregarProducto(p2);
  carrito.agregarProducto(p3);

  // Mostrar información de cada producto
  print("🧾 Detalle de productos en el carrito:\n");
  for (var producto in carrito.productos) {
    producto.mostrarInformacion();
  }

  // Imprimir total
  carrito.imprimirTotal();
}
