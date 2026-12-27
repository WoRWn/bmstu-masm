StkSeg SEGMENT PARA STACK 'STACK'
       DB      200h DUP (?)
StkSeg ENDS
;
DataS SEGMENT WORD 'DATA'
HelloMessage  DB 13 
	      DB 10 
	      DB 'Hello, world !' 
	      DB '$' 
DataS ENDS
;
Code SEGMENT WORD 'CODE'
DispMsg:
	mov AX,DataS 
	mov DS,AX 
	mov DX,OFFSET HelloMessage
	mov AH,9
	mov CX, 3
	print_loop:
		int 21h 
		loop print_loop
	mov AH,7 
	INT 21h 
	mov AH,4Ch 
	int 21h 
Code ENDS
     END DispMsg
