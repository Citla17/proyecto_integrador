SubProceso ConsultaSaldo
	escribir "Consulta de Saldo"
	escribir"Numero de cuenta: ", num_cuentas
	escribir "Saldo disponible: $", Icantidad_Dcuenta
	
	si saldo =0 Entonces
		escribir"Sin saldo"
		
	FinSi
FinSubProceso

Algoritmo acceso_cuenta
	//Definir varibables
	Definir num_cuenta, nip_ingresado, usuario, menu_banco Como Entero
	Definir encontrado Como Logico
	Dimension cuentas[5], nip[5],Icantidad_Dcuenta[5]
	
	//Asignación directa de números de cuentas y NIP
	cuentas[1] <- 309191051
	cuentas[2] <- 309191052
	cuentas[3] <- 309191053
	cuentas[4] <- 309191054
	cuentas[5] <- 309191055
	
	nip[1] <- 1111
	nip[2] <- 2222
	nip[3] <- 3333
	nip[4] <- 4444
	nip[5] <- 5555
	
	Icantidad_Dcuenta[1]<-123232
	Icantidad_Dcuenta[2]<-532253
	Icantidad_Dcuenta[3]<-433232
	Icantidad_Dcuenta[4]<-232323
	Icantidad_Dcuenta[5]<-123232
	
	Escribir "Bienvenido, por favor, ingrese su número de cuenta"
	//Buscar número de cuenta dentro del array de cuentas
	Leer num_cuenta
	Imprimir num_cuenta
	Para i<-1 Hasta 5 Hacer
		Si cuentas[i] = num_cuenta Entonces
			usuario<-i
			encontrado <- verdadero
		FinSi
	FinPara
	Imprimir encontrado
	Imprimir usuario
	Si encontrado = verdadero Entonces
		Escribir "Bienvenido a su cuenta."
		Escribir "Por favor, ingrese su NIP"
		Leer nip_ingresado
		Mientras nip_ingresado <> nip[usuario]
			Escribir "NIP incorrecto, vuelva a intentarlo"
			Leer nip_ingresado
		FinMientras
		Escribir "--------------------MENÚ--------------------"
		Escribir "1. Consultar saldo"
		Escribir "2. Depositar dinero"
		Escribir "3. Retirar dinero"
		Escribir "4. Hacer una transferencia"
		Escribir "5. Finalizar aplicación"
		Escribir "Escriba el número de la transacción que desea realizar."
		Leer menu_banco
		Segun menu_banco
			1:
				ConsultaSaldo;
		FinSegun
		Escribir menu_banco
	SiNo
		Escribir "Esta cuenta no está registrada, favor de pasar a atención al cliente."
	FinSi
FinAlgoritmo

