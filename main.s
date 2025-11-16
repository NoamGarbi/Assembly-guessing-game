.extern printf
.extern scanf
.extern rand
.extern srand

.section .data
    attempts_number: .int 5
    upper_limit: .int 10
    wins: .int 0

.section .bss
    gameOn: .skip 2
    seed: .skip 4
    secretNumber: .skip 4
    easyMode: .skip 2
    userGuess: .skip 4

.section .rodata
    enter_configuration_fmt:
        .string "Enter configuration seed: "
    scanf_int_fmt:
        .string "%d"
    scanf_char_fmt:
        .string " %c"
    easy_mode_question_fmt:
        .string "Would you like to play in easy mode? (y/n) "
    guessing_question_fmt:
        .string "What is you guess? "
    
    
.section .text
    .globl main
    .type main , @function
    main:
        #Enter:
        pushq %rbp
        movq %rsp, %rbp

        #Greeting the user:
        movq $enter_configuration_fmt, %rdi
        xorq %rax, %rax
        call printf

        #Scan the seed:
        movq $scanf_int_fmt, %rdi
        movq $seed, %rsi
        xorq %rax, %rax
        call scanf

    gameStart:
        #Randomize and create a secret number  
        movq seed(%rip), %rdi
        call srand
        call rand
        movq upper_limit(%rip), %rdi
        xorq %rdx, %rdx
        divq %rdi
        incq %rdx

        #Asking the user about easy mode
        movq $easy_mode_question_fmt, %rdi
        xorq %rax, %rax
        call printf

        #Scanning the user's answer
        movq $scanf_char_fmt, %rdi
        movq $easyMode, %rsi
        xorq %rax, %rax
        call scanf

    guessing:
        #Asking the user to guess a number
        movq $guessing_question_fmt, %rdi
        xorq %rax, %rax
        call printf

        #Scanning the user's guess
        movq $scanf_int_fmt, %rdi
        movq $userGuess, %rsi
        xorq, %rax, %rax
        call scanf

    #End
    .end:
        xorq %rax, %rax
        movq %rbp, %rsp
        popq %rbp
        ret
