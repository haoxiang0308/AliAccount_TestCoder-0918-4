program leer_guardar_random
    implicit none
    character(len=100) :: input_file = 'datos_entrada.txt'
    character(len=100) :: output_file
    character(len=10) :: random_suffix
    integer :: input_unit = 10
    integer :: output_unit = 20
    character(len=200) :: line
    integer :: iostat
    real :: rand_val
    
    ! Abrir archivo de entrada
    open(unit=input_unit, file=input_file, status='old', iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: No se pudo abrir el archivo de entrada: ', trim(input_file)
        stop
    end if
    
    ! Generar un sufijo aleatorio para el nombre del archivo
    call random_number(rand_val)
    write(random_suffix, '(I10.10)') int(rand_val * 1000000000)
    ! Limpiar espacios en blanco del número
    random_suffix = adjustl(random_suffix)
    
    ! Crear nombre de archivo de salida con sufijo aleatorio
    output_file = 'salida_' // trim(adjustl(random_suffix)) // '.txt'
    
    ! Abrir archivo de salida
    open(unit=output_unit, file=output_file, status='replace', iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: No se pudo crear el archivo de salida: ', trim(output_file)
        close(input_unit)
        stop
    end if
    
    ! Leer línea por línea del archivo de entrada y escribir en el archivo de salida
    do
        read(input_unit, '(A)', iostat=iostat) line
        if (iostat /= 0) exit  ! Fin del archivo o error
        write(output_unit, '(A)') trim(line)
    end do
    
    ! Cerrar archivos
    close(input_unit)
    close(output_unit)
    
    ! Mostrar mensaje de confirmación
    write(*,*) 'Datos leídos de: ', trim(input_file)
    write(*,*) 'Datos guardados en: ', trim(output_file)

end program leer_guardar_random