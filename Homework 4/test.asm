TITLE Piando, Aaron - Homework 4

INCLUDE Irvine32.inc

.data
welcomeMessage BYTE "Calculate the Value of (A + B) - (C - D)",0dh,0ah,0
messageA BYTE "Enter a value for A:",0dh,0ah,0
messageB BYTE "Enter a value for B:",0dh,0ah,0
messageC BYTE "Enter a value for C:",0dh,0ah,0
messageD BYTE "Enter a value for D:",0dh,0ah,0
finalMessage BYTE "The value of (A + B) - (C - D) is ",0

.code
main PROC
	call clrscr

	; display the welcome message explaining the purpose of the program
	mov	edx, OFFSET welcomeMessage
	call WriteString

	; ask the user for a value for A
	mov	edx, OFFSET messageA
	call WriteString

	; retrieve the value for A
	call ReadInt
	mov ebx, eax ; store A in ebx
	call Crlf

	; ask the user for a value for B
	mov	edx, OFFSET messageB
	call WriteString

	; retrieve the value for B
	call ReadInt
	add ebx, eax ; add A and B
	call Crlf

	; ask the user for a value for C
	mov	edx, OFFSET messageC
	call WriteString

	; retrieve the value for C
	call ReadInt
	sub ebx, eax ; subtract C from (A + B)
	call Crlf

	; ask the user for a value for D
	mov	edx, OFFSET messageD
	call WriteString

	; retrieve the value for D
	call ReadInt
	add ebx, eax ; add D to (A + B) - C
	call Crlf

	; display the resulting value
	; note: A + B - C + D = (A + B) - (C - D)
	mov	edx, OFFSET finalMessage
	mov eax, ebx
	call WriteString
	call WriteInt
	call Crlf

	exit
main ENDP

END main