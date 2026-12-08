//MENU BANCO
SubProceso menu_banco (usuario, saldo_usuario, cuentas, saldo_cuenta)
	Definir selec_menu Como Entero
	Limpiar Pantalla
	Escribir "--------------------MENÚ--------------------"
	Escribir "1. Consultar saldo"
	Escribir "2. Depositar dinero"
	Escribir "3. Retirar dinero"
	Escribir "4. Hacer una transferencia"
	Escribir "5. Finalizar aplicación"
	Escribir "Escriba el número de la transacción que desea realizar."
	Leer selec_menu
	Mientras selec_menu <0 O selec_menu >5
		Escribir "Tiene que ingresar un número entre 1 y 5, inténtelo nuevamente."
		Leer selec_menu
	FinMientras
	Segun selec_menu
		1:
			ConsultaSaldo(usuario, saldo_usuario, cuentas, saldo_cuenta)
		2:
			Deposito(usuario, saldo_usuario, cuentas, saldo_cuenta)
		3:
			Retiro(usuario, saldo_usuario, cuentas, saldo_cuenta)
		4:
			Transferencia(usuario, saldo_usuario, cuentas, saldo_cuenta)		
		5:
			Escribir "Gracias por su visita."
	FinSegun
FinSubProceso

//CONSULTA DE SALDO
SubProceso ConsultaSaldo (usuario, saldo_usuario, cuentas, saldo_cuenta)
	//Este subproceso necesita 3 argumentos. El usuario, el arreglo que queremos consultar y la longitud del arreglo.
	//El usuario lo definimos en la función principal.
	//El usuario es un número del 1 al 5 indicando el slot del arreglo en el que se guarda la información del usuario que estamos consultando.
	Definir continuar Como Entero
	Limpiar Pantalla
	Escribir "----------Consulta de Saldo----------"
	Si saldo_usuario = 0 Entonces //Le estamos pidiendo que revise el arreglo saldo_cuenta en el slot del usuario consultado
		Escribir "Estimado cliente, no cuenta con saldo en su cuenta."
	SiNo
		Escribir "Su saldo es de: ", saldo_usuario, " pesos."
	FinSi
	Escribir "Escriba 0 para regresar al menú y 1 para salir del programa."
	Leer continuar
	Si continuar = 0
		menu_banco(usuario, saldo_usuario, cuentas, saldo_cuenta)
	SiNo
		Escribir "Gracias por su visita."
	FinSi
FinSubProceso

//DEPÓSITOS
SubProceso Deposito(usuario, saldo_usuario, cuentas, saldo_cuenta)
	Definir cant_deposito Como Real
	Definir continuar Como Entero
	Limpiar Pantalla
	Escribir "Por favor, ingrese la cantidad que desea depositar a su cuenta."
	Leer cant_deposito
	Mientras cant_deposito <0
		Escribir "Tiene que ingresar una cantidad mayor a 0, inténtelo nuevamente."
		Leer cant_deposito
	FinMientras
	saldo_usuario <- saldo_usuario + cant_deposito
	Escribir "Su nuevo saldo es de $",saldo_usuario," pesos."
	Escribir "Escriba 0 para regresar al menú y 1 para salir del programa."
	Leer continuar
	Si continuar = 0
		menu_banco(usuario, saldo_usuario, cuentas, saldo_cuenta)
	SiNo
		Escribir "Gracias por su visita."
	FinSi
FinSubProceso

//RETIROS
SubProceso Retiro(usuario, saldo_usuario, cuentas, saldo_cuenta)
	Definir cant_retiro Como Real
	Definir continuar, cancelar_retiro Como Entero
	Limpiar Pantalla
	Escribir "Por favor, ingrese la cantidad que desea retirar de su cuenta:"
	Leer cant_retiro
	Mientras cant_retiro <0
		Escribir "Tiene que ingresar una cantidad mayor a 0, inténtelo nuevamente."
		Leer cant_retiro
	FinMientras
	Mientras saldo_usuario = 0 O saldo_usuario < cant_retiro
		Escribir "Saldo insuficiente. ¿Qué desea hacer?"
		Escribir "Para ingresar una catidad diferente ingrese 1."
		Escribir "Para volver al menú de operaciones ingrese 0."
		Leer cancelar_retiro
		Segun cancelar_retiro Hacer
			1:
				Escribir "Ingrese la cantidad que desea retirar de su cuenta:"
				Leer cant_retiro
			0:
				menu_banco(usuario, saldo_usuario, cuentas, saldo_cuenta)
		FinSegun
	FinMientras
	saldo_usuario <- saldo_usuario-cant_retiro
	Escribir "La cantidad retirada es de $", cant_retiro
	Escribir "Su nuevo saldo es de: ", saldo_usuario, " pesos."
	Escribir "Escriba 0 para regresar al menú y 1 para salir del programa."
	Leer continuar
	Si continuar = 0
		menu_banco(usuario, saldo_usuario, cuentas, saldo_cuenta)
	SiNo
		Escribir "Gracias por su visita."
	FinSi
FinSubProceso

//TRANSFERENCIAS 
SubProceso Transferencia(usuario, saldo_usuario, cuentas, saldo_cuenta)
	Definir cant_transfer Como Real
	Definir cancelar_trans, cuenta_destino, continuar Como Entero
	Definir encontrado Como Logico
	encontrado <- Falso
	Escribir "Por favor, ingrese la cuenta destino a la que desea transferir."
	Leer cuenta_destino
	//Buscar si cuenta_destino está en el array cuentas.
	Mientras encontrado = Falso Hacer
		Para i<-1 Hasta 5 Hacer
			Si cuentas[i] = cuenta_destino Entonces
				usuario_destino <- i
				encontrado <- Verdadero
			Fin Si
		FinPara
		Si encontrado = Falso Entonces
			Escribir "La cuenta destino no se encuentra registrada"
			Escribir "Por favor, ingrese una cuenta válida"
			Leer cuenta_destino
		FinSi
	FinMientras
	Escribir "Por favor, ingrese la cantidad a transferir."
	Leer cant_transfer
	Mientras cant_transfer <0
		Escribir "Tiene que ingresar una cantidad mayor a 0, inténtelo nuevamente."
		Leer cant_transfer
	FinMientras
	//Verificar que el usuario tenga el saldo suficiente para la transferencia.
	Mientras saldo_usuario = 0 O saldo_usuario < cant_transfer
		Escribir "Saldo insuficiente. ¿Qué desea hacer?"
		Escribir "Para ingresar una catidad diferente ingrese 1."
		Escribir "Para volver al menú de operaciones ingrese 0."
		Leer cancelar_trans
		Segun cancelar_trans Hacer
			1:
				Escribir "Por favor, ingrese la cantidad a transferir."
				Leer cant_transfer
			0:
				menu_banco(usuario, saldo_usuario, cuentas, saldo_cuenta)
		FinSegun
	FinMientras
	//Actualizar saldo del destinatario
	saldo_cuenta[usuario_destino] <- saldo_cuenta[usuario_destino] + cant_transfer
	//Actualizar saldo emisor
	saldo_usuario <- saldo_usuario - cant_transfer
	Escribir "Se realizó una transferencia a la cuenta ", cuenta_destino, " por la cantidad de ", cant_transfer, " pesos."
	//Regresar al menú
	Escribir "Escriba 0 para regresar al menú y 1 para salir del programa."
	Leer continuar
	Si continuar = 0
		menu_banco(usuario, saldo_usuario, cuentas, saldo_cuenta)
	SiNo
		Escribir "Gracias por su visita."
	FinSi
FinSubProceso

//APP BANCARIA
SubProceso banco
	Escribir "-------------------- APP BANCARIA --------------------"
	//Definir varibables
	Definir num_cuenta, nip_ingresado, usuario, destino Como Entero
	Definir saldo_usuario Como Real
	Definir encontrado Como Logico
	Dimension cuentas[5], nip[5],saldo_cuenta[5]
	
	//Asignación directa de números de cuentas y NIP
	cuentas[1] <- 1111111111
	cuentas[2] <- 2222222222
	cuentas[3] <- 3333333333
	cuentas[4] <- 4444444444
	cuentas[5] <- 5555555555
	
	nip[1] <- 1111
	nip[2] <- 2222
	nip[3] <- 3333
	nip[4] <- 4444
	nip[5] <- 5555
	
	saldo_cuenta[1]<-10000
	saldo_cuenta[2]<-20000
	saldo_cuenta[3]<-30000
	saldo_cuenta[4]<-40000
	saldo_cuenta[5]<-50000
	
	Escribir "Bienvenido, por favor, ingrese su número de cuenta"
	//Buscar número de cuenta dentro del array de cuentas
	Leer num_cuenta
	//Imprimir num_cuenta
	//En el siguiente para le estoy pidiendo que busque qué slot del arreglo cuentas coincide con la cuenta ingresada.
	Para i<-1 Hasta 5 Hacer
		Si cuentas[i] = num_cuenta Entonces
			usuario<-i
			//Cuando encuentra el slot, asigna a usuario el número de slot.
			//Por ejemplo, si num_cuenta coincidió con la cuenta registrada en el slot 2 del array cuentas, el usuario sería 2
			//Como en todos los arrays la información de ese usuario está en el slot 2, podemos reutilizar "usuario" para recobrar esa información en los diferentes arreglos.
			encontrado <- verdadero
		FinSi
	FinPara
	//Imprimir encontrado
	Si encontrado = verdadero Entonces
		Escribir "Cuenta válida, por favor ingrese su NIP"
		Leer nip_ingresado
		Mientras nip_ingresado <> nip[usuario]
			Escribir "NIP incorrecto, vuelva a intentarlo"
			Leer nip_ingresado
		FinMientras
		saldo_usuario <- saldo_cuenta[usuario]
		Escribir usuario
		Escribir saldo_usuario
		//Limpiar Pantalla
		Escribir "Bienvenido a su cuenta. ¿En qué podemos ayudarle?"
		//Limpiar Pantalla
		menu_banco(usuario, saldo_usuario, cuentas, saldo_cuenta)
	SiNo
		Escribir "Esta cuenta no está registrada, favor de pasar a atención al cliente."
	FinSi
FinSubProceso

//MENU MAQUINA EXPENDEDORA
	SubProceso Mostrar_Menu(nombres, precios)
		Definir i Como Entero
		Escribir "===== MAQUINA EXPENDEDORA ====="
		Escribir 'Bienvenido(a), tenemos disponibles las siguientes refrescantes opciones:'
		Para i <- 1 Hasta 5 Hacer
			Escribir i, ". ", nombres[i], " - $", precios[i]
		FinPara
		Escribir '6. Finalizar y mostrar reporte'
		Escribir 'Por favor, seleccione el numero del producto que desea comprar:'	
	FinSubProceso

SubProceso Declarar_arreglos(nombres, precios, monedas)	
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
FinSubProceso

SubProceso Registrar_moneda(Moneda, cantidadMonedas)
    Segun Moneda Hacer
        1:
            cantidadMonedas[1] <- cantidadMonedas[1] + 1
        2:
            cantidadMonedas[2] <- cantidadMonedas[2] + 1
        5:
            cantidadMonedas[3] <- cantidadMonedas[3] + 1
        10:
            cantidadMonedas[4] <- cantidadMonedas[4] + 1
    FinSegun
FinSubProceso

	//REALIZACION DE COMPRA 
SubProceso Realizar_compra(nombres, precios, ventas, cantidadMonedas, Opcion)
    Definir Precio, Moneda, MontoIngresado, Cambio Como Entero
	
    Precio <- precios[Opcion]
    MontoIngresado <- 0
	
    Escribir "Seleccionaste ", nombres[Opcion]
    Escribir "Precio del producto: $", Precio
    Escribir "Por favor, ingrese el monto total de la compra."
    Escribir "La maquina acepta monedas de $1, $2, $5 y $10."
    Escribir "La maquina SI da cambio."
	
    Mientras MontoIngresado < Precio Hacer
        Escribir "Escriba el monto de la moneda ingresada:"
        Leer Moneda
		Limpiar Pantalla
        Si validarMoneda(Moneda) Entonces
            MontoIngresado <- MontoIngresado + Moneda
            Registrar_moneda(Moneda, cantidadMonedas)
        SiNo
            Escribir "Moneda no valida"
        FinSi
		
        Escribir "Dinero ingresado: $", MontoIngresado
		
        Si MontoIngresado < Precio Entonces
            Escribir "Dinero faltante: $", Precio - MontoIngresado
        FinSi
    FinMientras
	Limpiar Pantalla
	// CALCULO DEL CAMBIO
    Cambio <- CalcularCambio(MontoIngresado, Precio)
	
    Escribir "Pago completado."
    Escribir "Su cambio es: $", Cambio
    Escribir "Retire su producto: ", nombres[Opcion]
	
	// REGISTRO DE LA VENTA
    ventas[Opcion] <- ventas[Opcion] + 1
	
    Escribir "Gracias por su compra."
    Escribir "Presione enter para regresar al menu."
    Esperar Tecla
    Limpiar Pantalla
FinSubProceso


SubProceso MostrarReporte(nombres, ventas, monedas, cantidadMonedas)
    Definir i, max_cant, min_cant Como Entero
	
	// DETERMINACION DEL PRODUCTO MAS Y MENOS VENDIDO
    max_cant <- ventas[1]
    min_cant <- ventas[1]
	
    Para i <- 2 Hasta 5 Hacer
        Si ventas[i] > max_cant Entonces
            max_cant <- ventas[i]
        FinSi
		
        Si ventas[i] < min_cant Entonces
            min_cant <- ventas[i]
        FinSi
    FinPara
	
	// REPORTE DE SERVICIO
    Escribir "========================================"
    Escribir "        INFORMACION DE SERVICIO"
    Escribir "========================================"
    Escribir "Productos comprados y cantidades:"
	
    Para i <- 1 Hasta 5 Hacer
        Escribir "- ", nombres[i], ": ", ventas[i], " unidad(es)"
    FinPara
Si max_cant = 0 Entonces
        Escribir "No se realizaron ventas."
SiNo
		Escribir "----------------------------------------"
		Escribir "Producto(s) MAS comprado(s) con ", max_cant, " unidad(es):"
	
    Para i <- 1 Hasta 5 Hacer
        Si ventas[i] = max_cant Entonces
            Escribir " * ", nombres[i]
        FinSi
    FinPara
	
    Escribir "----------------------------------------"
    Escribir "Producto(s) MENOS comprado(s) con ", min_cant, " unidad(es):"
	
    Para i <- 1 Hasta 5 Hacer
        Si ventas[i] = min_cant Entonces
            Escribir " * ", nombres[i]
        FinSi
    FinPara
FinSi

    Escribir "----------------------------------------"
    Escribir "Monedas introducidas en la maquina:"
	
    Para i <- 1 Hasta 4 Hacer
        Escribir "$", monedas[i], ": ", cantidadMonedas[i], " moneda(s)"
    FinPara
	
    Escribir "========================================"
FinSubProceso

SubProceso Maquina_expendedora
    // DEFINICION DE VARIABLES
    Definir nombres Como Cadena
    Definir ventas, precios, monedas, cantidadMonedas Como Entero
    Definir N, i Como Entero
	
    Dimension nombres[5]
    Dimension ventas[5]
    Dimension precios[5]
    Dimension monedas[4]
    Dimension cantidadMonedas[4]
	
    // INICIALIZACION DE ARREGLOS
    Declarar_arreglos(nombres, precios, monedas)
	
    Para i <- 1 Hasta 5 Hacer
        ventas[i] <- 0
    FinPara
	
    Para i <- 1 Hasta 4 Hacer
        cantidadMonedas[i] <- 0
    FinPara
	N<-0 
    // CICLO PRINCIPAL
    Mientras N <> 6 Hacer
		
        Mostrar_Menu(nombres, precios)
        Leer N
        Limpiar Pantalla
		
        Si N >= 1 Y N <= 5 Entonces
            Realizar_compra(nombres, precios, ventas, cantidadMonedas, N)
        SiNo
            Si N <> 6 Entonces
                Escribir "Opcion no valida. Intente de nuevo."
            FinSi
        FinSi
		
    FinMientras
	
    // REPORTE FINAL
    MostrarReporte(nombres, ventas, monedas, cantidadMonedas)
	
FinSubProceso
// FUNCION PARA CALCULAR EL CAMBIO
Funcion cambio <- CalcularCambio(MontoIngresado, precio)
    cambio <- MontoIngresado - precio
FinFuncion

// FUNCION PARA VALIDAR LAS MONEDAS
Funcion validar <- validarMoneda(Moneda)
    Si Moneda = 1 O Moneda = 2 O Moneda = 5 O Moneda = 10 Entonces
        validar <- Verdadero
    SiNo
        validar <- Falso
    FinSi
FinFuncion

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
