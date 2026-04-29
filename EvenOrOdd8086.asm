.model small

.stack 100h

.data
    a db "Enter a number= $"
    b db 10,13, "Even $"
    c db 10,13, "Odd $"

.code
    main proc
        
        mov ax, @data
        mov ds,ax
        
        mov ah,09h
        lea dx, a
        int 21h
        
        mov ah,01h
        int 21h
        
        mov bl,al
        
        and bl, 01h
        
        
        cmp bl, 0h
        jz even
        
        odd:
        mov ah, 09h
        lea dx, c
        int 21h
        
        jmp exit
        
        even:
        mov ah, 09h
        lea dx, b
        int 21h
        
        
        exit:
        
        mov ah, 4ch
        int 21h
        
        main endp
    end main