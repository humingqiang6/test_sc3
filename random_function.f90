! Função para calcular a raiz quadrada em Fortran
module math_functions
    implicit none
contains

    ! Função que calcula a raiz quadrada de um número real
    function square_root(x) result(root)
        real(8), intent(in) :: x
        real(8) :: root
        
        if (x < 0.0d0) then
            print *, "Erro: Não é possível calcular a raiz quadrada de um número negativo"
            stop
        end if
        
        root = sqrt(x)
    end function square_root

end module math_functions

! Programa principal para testar a função
program test_sqrt
    use math_functions
    implicit none
    
    real(8) :: number, result
    
    print *, "Digite um número para calcular a raiz quadrada:"
    read (*,*) number
    
    result = square_root(number)
    
    print *, "A raiz quadrada de ", number, " é: ", result
    
end program test_sqrt