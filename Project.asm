.model small

.data
    msg db 13,10,'Enter Your Choice [1] Stone [2] Paper [3] Scissors: $',13,10
    
    msgUserStone db 13,10,'Player Choice: Stone $',13,10
    msgUserPaper db 13,10,'Player Choice: Paper $',13,10
    msgUserScissors db 13,10,'Player Choice: Scissors $',13,10
    
    msgSystemStone db 13,10,'System Choice: Stone $',13,10
    msgSystemPaper db 13,10,'System Choice: Paper $',13,10
    msgSystemScissors db 13,10,'System Choice: Scissors $',13,10
    
    msgDraw db 13,10,'Draw $',13,10
    msgUserWin db 13,10,'You Win $',13,10
    msgSystemWin db 13,10,'You Lose$',13,10
    
    msgPlayAgain db 13,10,'Play Again ?(Y/N) $',13,10
    
    userChoice db ?
    systemChoice db ?
.code
main proc far
    mov ax, @data
    mov ds, ax
    
ReadInput:
    mov ah, 09h
    lea dx, msg
    int 21h
    
    ;GET USER INPUT
    mov ah, 01h
    int 21h
    sub al, '0'
    mov bl, al
    
    ;CHECK VALID INPUT
    cmp bl, 1
    jl ReadInput
    cmp bl, 3
    jg ReadInput
    
    mov userChoice, bl
    
    mov al, userChoice
    cmp al, 1
    je UserStone
    
    cmp al, 2
    je UserPaper
    
    cmp al, 3
    je UserScissors
    
UserStone:
    lea dx, msgUserStone
    jmp PrintUserChoice
    
UserPaper:
    lea dx, msgUserPaper
    jmp PrintUserChoice
    
UserScissors:
    lea dx, msgUserScissors
    
PrintUserChoice:
    mov ah, 09h
    int 21h
    
    ;SYSTEM RANDOM CHOICE
    mov ah, 2Ch 
    int 21h   
    mov al, dl 
 
    xor ah, ah
    mov bl, 3
    div bl 
    
    inc ah 

Valid:    
    mov systemChoice, ah
    
    mov al, systemChoice
    cmp al, 1
    je SystemStone
    
    cmp al, 2
    je SystemPaper
    
    cmp al, 3
    je SystemScissors
    
SystemStone:
    lea dx, msgSystemStone
    jmp PrintSystemChoice
    
SystemPaper:
    lea dx, msgSystemPaper
    jmp PrintSystemChoice
    
SystemScissors:
    lea dx, msgSystemScissors
    
PrintSystemChoice:
    mov ah, 09h
    int 21h
    
    ;DETERMINE THE WINNER
    mov al, userChoice
    mov bl, systemChoice
    
    cmp al, bl
    je DrawResult
    
    cmp al, 1 
    je CheckStone
    
    cmp al, 2 
    je CheckPaper
    
    cmp al, 3 
    je CheckScissors
    
CheckStone:
    cmp bl, 3 
    je ShowUserWin
    jmp ShowSystemWin
    
CheckPaper:
    cmp bl, 1
    je ShowUserWin
    jmp ShowSystemWin
   
CheckScissors:
    cmp bl, 2 
    je ShowUserWin
    jmp ShowSystemWin
    
DrawResult:
    lea dx, msgDraw
    jmp PrintResult

ShowUserWin:
    lea dx, msgUserWin
    jmp PrintResult
    
ShowSystemWin:
    lea dx, msgSystemWin
    jmp PrintResult
    
PrintResult:
    mov ah, 09h
    int 21h

AskPlayAgain:
    mov ah, 09h
    lea dx, msgPlayAgain
    int 21h
    
    ;READ USER INPUT
    mov ah, 01h
    int 21h

    cmp al, 'Y'
    je RestartGame
    
    cmp al, 'y'
    je RestartGame
    
    cmp al, 'N'
    je Exit
    
    cmp al, 'n'
    je Exit
    jne AskPlayAgain
    
RestartGame:
    jmp ReadInput
    
Exit:
    mov ah, 4Ch
    int 21h
    
    main endp
end main
