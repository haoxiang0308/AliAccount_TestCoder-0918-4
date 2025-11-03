program random_file_copy
    implicit none
    character(len=100) :: input_filename, output_filename
    character(len=100) :: line
    integer :: input_unit, output_unit, iostat
    integer :: seed_size, i
    integer, allocatable :: seed(:)

    ! Ask user for input filename
    write(*,*) 'Enter input filename:'
    read(*,'(A)') input_filename

    ! Open input file
    open(newunit=input_unit, file=trim(input_filename), status='old', iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: Cannot open input file ', trim(input_filename)
        stop
    end if

    ! Generate random seed
    call random_seed(size=seed_size)
    allocate(seed(seed_size))
    call system_clock(count=i)
    seed = i
    call random_seed(put=seed)
    deallocate(seed)

    ! Generate random output filename
    call random_number_generator(output_filename)

    ! Open output file
    open(newunit=output_unit, file=trim(output_filename), iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: Cannot create output file ', trim(output_filename)
        close(input_unit)
        stop
    end if

    ! Copy content from input to output file
    do
        read(input_unit, '(A)', iostat=iostat) line
        if (iostat /= 0) exit
        write(output_unit, '(A)') trim(line)
    end do

    ! Close files
    close(input_unit)
    close(output_unit)

    write(*,*) 'File copied successfully to ', trim(output_filename)

contains

    subroutine random_number_generator(filename)
        character(len=*), intent(out) :: filename
        real :: r
        integer :: num
        integer :: j

        filename = 'output_'
        do j = 1, 8
            call random_number(r)
            num = int(r * 10)
            write(filename(len_trim(filename)+1:len_trim(filename)+1), '(I1)') num
        end do
        filename(len_trim(filename)+1:) = '.txt'
    end subroutine random_number_generator

end program random_file_copy