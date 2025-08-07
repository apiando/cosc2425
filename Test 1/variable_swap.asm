TITLE Piando, Aaron - Test 1

INCLUDE Irvine32.inc

.data
number1 DWORD 5
number2 DWORD 10
displayVal1 BYTE "the value of number 1 is: ", 0
displayVal2 BYTE "the value of number 2 is: ", 0
displayReg1 BYTE "number1 is stored in register: EAX", 0
displayReg2 BYTE "number2 is stored in register: EBX", 0

.code
main PROC
	call clrscr

	; load numbers into registers EAX and EBX
	mov eax, number1
	mov ebx, number2

	; swap the values
	mov ecx, eax
	mov eax, ebx
	mov ebx, ecx

	; store swapped values into variables
	mov number1, eax
	mov number2, ebx

	; display the swapped values 
	mov edx, offset displayVal1
	call WriteString
	mov eax, number1
	call WriteInt
	call Crlf

	mov edx, offset displayVal2
	call WriteString
	mov eax, number2
	call WriteInt
	call Crlf

	; display the registers of number1 and number2
	mov edx, offset displayReg1
	call WriteString
	call Crlf

	mov edx, offset displayReg2
	call WriteString
	call Crlf

	exit
main ENDP

END main