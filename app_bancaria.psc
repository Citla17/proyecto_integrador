SubProceso ConsultaSaldo (usuario, Icantidad_Dcuenta, 5)
	//Este subproceso necesita 3 argumentos. El usuario, el arreglo que queremos consultar y la longitud del arreglo.
	//El usuario lo definimos en la función principal.
	//El usuario es un número del 1 al 5 indicando el slot del arreglo en el que se guarda la información del usuario que estamos consultando.
	Escribir "----------Consulta de Saldo----------"
	Si Icantidad_Dcuenta[usuario] =0 Entonces //Le estamos pidiendo que revise el arreglo Icantidad_Dcuenta en el slot del usuario consultado
		Escribir "Estimado cliente, no cuenta con saldo en su cuenta."
	SiNo
		Escribir "Su saldo es de: ", Icantidad_Dcuenta[usuario], " pesos."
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
	Icantidad_Dcuenta[2]<-0
	Icantidad_Dcuenta[3]<-433232
	Icantidad_Dcuenta[4]<-232323
	Icantidad_Dcuenta[5]<-123232
	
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
	Imprimir usuario //Les dejo impreso el usuario para que revisen como funciona esta parte, en el código final no debería imprimirse
	Si encontrado = verdadero Entonces
		Escribir "Cuenta válida, por favor ingrese su NIP"
		Leer nip_ingresado
		Mientras nip_ingresado <> nip[usuario]
			Escribir "NIP incorrecto, vuelva a intentarlo"
			Leer nip_ingresado
		FinMientras
		Limpiar Pantalla
		Escribir "Bienvenido a su cuenta. ¿En qué podemos ayudarle?"
		Escribir "--------------------MENÚ--------------------"
		Escribir "1. Consultar saldo"
		Escribir "2. Depositar dinero"
		Escribir "3. Retirar dinero"
		Escribir "4. Hacer una transferencia"
		Escribir "5. Finalizar aplicación"
		Escribir "Escriba el número de la transacción que desea realizar."
		Leer menu_banco
		Limpiar Pantalla
		Segun menu_banco
			1:
				ConsultaSaldo(usuario, Icantidad_Dcuenta, 5)
				//Al momento de llamar al subproceso, debemos indicar qué parámetros debe de utilizar.
				//Deben ser los mismos que cuando determinamos los parámetros del subproceso en la parte de arriba.
			2:
		FinSegun
		//Escribir menu_banco
	SiNo
		Escribir "Esta cuenta no está registrada, favor de pasar a atención al cliente."
	FinSi
FinAlgoritmo
