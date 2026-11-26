SubProceso banco
	Escribir "-------------------- APP BANCARIA --------------------"
	
FinSubProceso

SubProceso Maquina_expendedora
	Escribir "-------------------- APP MÁQUINA EXPENDEDORA --------------------"
	// DEFINICION DE VARIABLES
	Definir nombres Como Cadena
	Definir ventas, precios Como Entero
	Definir Opcion, Precio, Moneda, MontoIngresado, Cambio, monedas, cantidadMonedas Como Entero
	Definir i, max_cant, min_cant Como Entero
	Dimensionar nombres(5), ventas(5), precios(5)
	Dimensionar monedas(4), cantidadMonedas(4)
	// NOMBRES DE LOS PRODUCTOS
	nombres[1] <- 'Coca-Cola'
	nombres[2] <- 'Squirt'
	nombres[3] <- 'Fanta'
	nombres[4] <- 'Manzanita'
	nombres[5] <- 'Agua Bonafont'
	// PRECIOS DE LOS PRODUCTOS
	precios[1] <- 22
	precios[2] <- 18
	precios[3] <- 15
	precios[4] <- 12
	precios[5] <- 10
	// MONEDAS Y CANTIDAD TOTAL DE MONEDAS
	monedas[1] <- 1
	monedas[2] <- 2
	monedas[3] <- 5
	monedas[4] <- 10
	// INICIALIZACION DE CONTADORES
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		ventas[i] <- 0
	FinPara
	Para i<-1 Hasta 4 Con Paso 1 Hacer
		cantidadMonedas[i] <- 0
	FinPara
	// CICLO PRINCIPAL DE LA MAQUINA EXPENDEDORA
	Mientras Opcion<>6 Hacer
		// SELECCION DEL PRODUCTO
		Escribir '===== MAQUINA EXPENDEDORA ====='
		Escribir 'Bienvenido(a), tenemos disponibles las siguientes refrescantes opciones:'
		Para i<-1 Hasta 5 Con Paso 1 Hacer
			Escribir i, '. ', nombres[i], ' - $', precios[i]
		FinPara
		Escribir '6. Finalizar y mostrar reporte'
		Escribir 'Por favor, seleccione el numero del producto que desea comprar:'
		Leer Opcion
		Limpiar Pantalla
		Si Opcion>=1 Y Opcion<=5 Entonces
			Precio <- precios[Opcion]
			MontoIngresado <- 0
			Escribir 'Seleccionaste ', nombres[Opcion]
			Escribir 'Precio del producto: $', Precio
			// COBRO DEL PRODUCTO
			Escribir 'Por favor, ingrese el monto total de la compra.'
			Escribir 'La maquina acepta monedas de $1, $2, $5 y $10.'
			Escribir 'La maquina SI da cambio.'
			Mientras MontoIngresado<Precio Hacer
				Escribir 'Escriba el monto de la moneda ingresada:'
				Leer Moneda
				Si Moneda=1 O Moneda=2 O Moneda=5 O Moneda=10 Entonces
					MontoIngresado <- MontoIngresado+Moneda
				SiNo
					Escribir 'Moneda no valida'
				FinSi
				Si Moneda=1 Entonces
					cantidadMonedas[1] <- cantidadMonedas[1]+1
				FinSi
				Si Moneda=2 Entonces
					cantidadMonedas[2] <- cantidadMonedas[2]+1
				FinSi
				Si Moneda=5 Entonces
					cantidadMonedas[3] <- cantidadMonedas[3]+1
				FinSi
				Si Moneda=10 Entonces
					cantidadMonedas[4] <- cantidadMonedas[4]+1
				FinSi
				Escribir 'Dinero ingresado: $', MontoIngresado
				Si MontoIngresado<Precio Entonces
					Escribir 'Dinero faltante: $', Precio-MontoIngresado
				FinSi
			FinMientras
			// CALCULO DEL CAMBIO
			Cambio <- MontoIngresado-Precio
			Escribir 'Pago completado.'
			Escribir 'Su cambio es: $', Cambio
			Escribir 'Retire su producto: ', nombres[Opcion]
			// REGISTRO DE LA VENTA
			ventas[Opcion] <- ventas[Opcion]+1
			Escribir 'Gracias por su compra.'
			Escribir 'Presione enter para regresar al menú de opciones.'
			Esperar Tecla
			Limpiar Pantalla
		SiNo
			Si Opcion<>6 Entonces
				Escribir 'Opcion no valida. Intente de nuevo.'
			FinSi
		FinSi
	FinMientras
	// DETERMINACION DEL PRODUCTO MAS Y MENOS VENDIDO
	max_cant <- ventas[1]
	min_cant <- ventas[1]
	Para i<-2 Hasta 5 Con Paso 1 Hacer
		Si ventas[i]>max_cant Entonces
			max_cant <- ventas[i]
		FinSi
		Si ventas[i]<min_cant Entonces
			min_cant <- ventas[i]
		FinSi
	FinPara
	// REPORTE DE SERVICIO
	Escribir '========================================'
	Escribir '        INFORMACION DE SERVICIO'
	Escribir '========================================'
	Escribir 'Productos comprados y cantidades:'
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		Escribir '- ', nombres[i], ': ', ventas[i], ' unidad(es)'
	FinPara
	Escribir '----------------------------------------'
	Escribir 'Producto(s) MAS comprado(s) con ', max_cant, ' unidad(es):'
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		Si ventas[i]=max_cant Entonces
			Escribir ' * ', nombres[i]
		FinSi
	FinPara
	Escribir '----------------------------------------'
	Escribir 'Producto(s) MENOS comprado(s) con ', min_cant, ' unidad(es):'
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		Si ventas[i]=min_cant Entonces
			Escribir ' * ', nombres[i]
		FinSi
	FinPara
	Escribir '----------------------------------------'
	Escribir 'Monedas introducidas en la maquina:'
	Para i<-1 Hasta 4 Hacer
		Escribir '$', monedas[i], ': ', cantidadMonedas[i], ' moneda(s)'
	FinPara
	Escribir '========================================'
FinSubProceso

Algoritmo proyecto_integrador
	Definir programa Como Entero
	Escribir "Bienvenido(a) a nuestro Proyecto Integrador. Contamos con los siguientes programas:"
	Escribir "1. Aplicación bancaria."
	Escribir "2. Máquina expendedora de refrescos."
	Escribir "Por favor, introduzca el número del programa que desea ejecutar o presione 0 para finalizar el programa."
	Leer programa
	Segun programa
		1:
			Limpiar Pantalla
			banco;
			
		2:
			Limpiar Pantalla
			Maquina_expendedora;
		0: 
			Escribir "Finalizando el programa."
	FinSegun
FinAlgoritmo
