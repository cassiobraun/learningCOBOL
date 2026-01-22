       identification division.
       program-id.     exercicio.

       environment division.
       configuration section.
       special-names.
       decimal-point is comma.

       data division.
       working-storage section.
       01 funcionario.
           02 codigo pic X(10).
           02 nome pic X(20).
           02 salario pic 9(06)V99.
           02 percentual pic 9(3).
       01 contador pic 9 value 0.
       01 salario_resultante pic ZZZ.ZZ9,99.

       procedure division.
       display "------bom dia funcionario, realize seu cadastro------".
       perform until contador > 5

              display "qual seu codigo de funcionario:"
              accept codigo
              display "qual seu nome:"
              accept nome
              display "qual seu salário:"
              accept salario
              display "qual percentual de imposto:"
              accept percentual
       
              compute salario_resultante =
               salario * (100 - percentual ) / 100
              display "salario resultante:" salario_resultante
       
              add 1 to contador
       end-perform

       stop run.
