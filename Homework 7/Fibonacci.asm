TITLE Fibonacci Counter

INCLUDE Irvine32.inc

.data
; prompts and messages
welcomeMessage BYTE "This program outputs a Fibonacci sequence of a length determined by the user",0dh,0ah,0
getNumber BYTE "Enter a number between 5 and 20: ",0
commaDivider BYTE ", ",0

; number variables
counter DWORD ?
fibo1 DWORD 0
fibo2 DWORD 1
temp DWORD ?

.code
main PROC
	call Clrscr

	; display welcome message explaining purpose of program
	mov	 edx, OFFSET welcomeMessage
	call WriteString

	; prompt user to enter number for length of Fibonacci sequence
	mov edx, OFFSET getNumber
    call WriteString

	; save the user's input
	call ReadInt
	mov counter, eax

	; display first two numbers of Fibonacci sequence, separated by comma
	mov eax, fibo1
	call WriteInt
	mov edx, OFFSET commaDivider
	call WriteString
	mov eax, fibo2
	call WriteInt

	; subtract 2 from counter to account for fibo1 = 0, fibo2 = 1
	sub counter, 2     

	; run loop to output remainder of Fibonacci sequence of appropriate length
	mov ecx, counter
	start:
		; insert comma divider
		call WriteString
		; store original fibo2
		mov eax, fibo2
		mov temp, eax     
		; calculate new fibo2
		mov eax, fibo1
		add fibo2, eax
		; replace fibo1 with original fibo2
		mov eax, temp
		mov fibo1, eax    
		; output new fibo2
		mov eax, fibo2     
		call WriteInt
	loop start

	call Crlf

	exit
main ENDP

END main