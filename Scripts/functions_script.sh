my_function(){
	echo "Hola Gepeto querido, te hablo desde la funcion"
}

my_function

my_function_with_params(){
	echo "Hola $1"
}

my_function_with_params Metre

name=Lucas

my_function_2(){
	local msj=" mundo,"
	echo "Hola$msj $name"
}

echo "Hola desde fuera $msj"

my_function_2

my_function_with_return(){
	return 1
}

my_function_with_return
echo $?
