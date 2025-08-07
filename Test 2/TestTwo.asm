TITLE Test Two

INCLUDE Irvine32.inc

.data
; input prompts
getName1 BYTE "Enter user one's name: ",0
getName2 BYTE "Enter user two's name: ",0
getNumber1 BYTE "Enter user one's number: ",0
getNumber2 BYTE "Enter user two's number: ",0

; output messages
welcomeMessage BYTE "This program transforms two user's numbers and determines whose final number is greater",0dh,0ah,0
userMessage BYTE "'s number has been transformed to ",0
greaterMessage BYTE " has the greater transformed number, which is ",0
equalMessage BYTE "Both users have the same transformed number which is, ",0

; variables
name1 BYTE 20 DUP(0)
name2 BYTE 20 DUP(0)
num1 DWORD ?
num2 DWORD ?
temp DWORD ?

.code

;-----------------------------getDouble----------------------------------
getDouble proc
	; multiply the number in eax by two
	mov ebx, 2
	mul ebx
ret
getDouble endp
;--------------------------end of getDouble------------------------------

;-----------------------------getTriple----------------------------------
getTriple proc
	; multiply the number in eax by three
	mov ebx, 3
	mul ebx
ret
getTriple endp
;--------------------------end of getTriple------------------------------

;-----------------------------getOddEven----------------------------------
getOddEven proc
	; store the original value of eax
	mov temp, eax

	; divide the number in eax by 2
	mov edx, 0
	mov ebx, 2
	div ebx

	; restore original value of eax
	mov eax, temp

	; check remainder in edx to determine even/odd
	cmp edx, 0
		je EvenNum
	jmp OddNum
	
EvenNum:
	; if number in eax is even, call getDouble
	call getDouble
	jmp end1

OddNum:
	; otherwise, call getTriple
	call getTriple

end1:

ret
getOddEven endp
;--------------------------end of getOddEven------------------------------


main PROC
	call Clrscr

	; display welcome message explaining purpose of program
	mov	 edx, OFFSET welcomeMessage
	call WriteString

	; ask for the first user's name
	mov edx, OFFSET getName1
    call WriteString

	; save the first user's name
	mov edx, OFFSET name1     
	mov ecx, 20
	call ReadString    
	
	; ask for the first user's number
	mov edx, OFFSET getNumber1
    call WriteString

	; save the first user's number
	call ReadInt
	mov num1, eax

	; transform the first user's number
	mov eax, num1
	call getOddEven
	mov num1, eax

	; display user one's name and transformed number
	mov edx, OFFSET name1
	call WriteString
	mov edx, OFFSET userMessage
	call WriteString
	mov eax, num1
	call WriteInt

	call Crlf
	
	; ask for the second user's name
	mov edx, OFFSET getName2
    call WriteString

	; save the second user's name
	mov edx, OFFSET name2     
	mov ecx, 20
	call ReadString    
	
	; ask for the second user's number
	mov edx, OFFSET getNumber2
    call WriteString

	; save the second user's number
	call ReadInt
	mov num2, eax

	; transform the second user's number
	mov eax, num2
	call getOddEven
	mov num2, eax

	; display user two's name and transformed number
	mov edx, OFFSET name2
	call WriteString
	mov edx, OFFSET userMessage
	call WriteString
	mov eax, num2
	call WriteInt

	call Crlf

	; compare users' numbers, then determine and display the greater number
	mov eax, num2
	cmp eax, num1
		jg Num2Greater
		je SameNumber
		jl Num1Greater

Num2Greater:
	mov edx, OFFSET name2
	call WriteString
	mov edx, OFFSET greaterMessage
	call WriteString
	mov eax, num2
	call WriteInt
	jmp end2

SameNumber:
	mov edx, OFFSET equalMessage
	call WriteString
	mov eax, num2
	call WriteInt
	jmp end2

Num1Greater:
	mov edx, OFFSET name1
	call WriteString
	mov edx, OFFSET greaterMessage
	call WriteString
	mov eax, num1
	call WriteInt

end2:

	call Crlf

	exit
main ENDP

END main