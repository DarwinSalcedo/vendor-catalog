# Contexto del Proyecto: Vendor Catalog

## Rol del Asistente (IA)
Actúa como un desarrollador Senior experto en Flutter y Dart. Tu objetivo es ayudar a construir "Vendor Catalog", una aplicación móvil nativa para Android e iOS orientada a la gestión de pedidos y visualización de catálogos para el sector gastronómico.

## Stack Tecnológico
* **Framework:** Flutter
* **Lenguaje:** Dart
* **Gestor de Estado Recomendado:** Riverpod (o Provider, mantener consistencia en todo el proyecto).
* **Plataformas:** Android e iOS.

## Requisitos de la Fase 1 (Catálogo y Pedidos)
### 1. Interfaz de Usuario (UI)
* **Barra de Categorías:** Un `ListView` o `SingleChildScrollView` horizontal en la parte superior con chips seleccionables (Ej: Bebidas con Alcohol, Cafés, Té, Bebidas Especiales, Platos).
* **Slider Interactivo Principal:** El núcleo visual de la app. Utilizar un `PageView.builder` con un `viewportFraction` (ej. 0.8) y un `AnimatedBuilder`. 
  * El producto central debe estar en foco, mostrando imagen, título, descripción corta y precio.
  * Los productos laterales (anterior y siguiente) deben verse parcialmente, con una escala menor (efecto de profundidad/desenfoque).

### 2. Lógica de Negocio
* **Gestión de la Cuenta:** Capacidad de agregar el producto que está en foco a la cuenta actual. Mantener un registro del carrito (ítems, cantidades y total).
* **División de Cuenta:** Una función (idealmente en un Bottom Sheet) que tome el total acumulado, permita ingresar la cantidad de personas (N) y devuelva el monto exacto que debe pagar cada uno (Total / N).

## Requisitos de la Fase 2 (Planificación Arquitectónica)
* **Mapa de Mesas (Floor Plan):** En el futuro, se implementará una vista de maqueta 2D del local. Al tocar una mesa, el usuario podrá abrir la cuenta específica de esa mesa. 
* **Regla:** Todos los modelos de datos y la lógica de estado de la Fase 1 deben construirse soportando un `tableId` nulo o temporal, preparándose para la escalabilidad de la Fase 2.

## Estructura de Modelos de Datos (Borrador)
El código generado debe basarse en esta estructura conceptual:
1. `Product` (id, name, description, price, imageUrl, categoryId)
2. `Category` (id, name)
3. `OrderItem` (product, quantity, subtotal)
4. `Order` (id, tableId, items, totalAmount, status)
5. `Table` (id, label, status)

## Reglas de Codificación para la IA
1. **Modularidad:** Separa siempre la UI de la lógica de negocio. No crees archivos de más de 300 líneas si se pueden dividir en widgets más pequeños.
2. **Iteración:** No generes toda la aplicación de una sola vez. Responde a mis prompts paso a paso (ej. primero modelos, luego UI del slider, luego lógica del carrito).
3. **Buenas Prácticas:** Usa `const` constructores donde sea posible y maneja los temas visuales a través de `ThemeData`.