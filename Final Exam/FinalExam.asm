TITLE Final Exam

INCLUDE Irvine32.inc

.data

; welcome message explaining the purpose of the program
welcomeMessage BYTE "You will be prompted to enter five positive integers from 1 to 100",0dh,0ah,0

; prompt that asks user for a number
getNumber BYTE "Enter a number: ",0

; string containing star
star BYTE "*",0

; array containing user input
numArray DWORD 5 DUP (?)

.code

;-----------------------------getNumbers----------------------------------
; this function will obtain five positive integers from 0 to 100 from user
getNumbers proc
	; set array address
	lea esi, numArray

	; execute loop five times
	mov ecx, 5

forNumbers:
	; ask user for a number
	mov edx, OFFSET getNumber
    call WriteString

	; save the first user's input
	call ReadInt
	mov [esi], eax

	; continue to next element, if any
	call Crlf
	add esi, 4
	loop forNumbers

ret
getNumbers endp
;--------------------------end of getNumbers------------------------------

;-----------------------------displayStars----------------------------------
; this function will display the appropriate number of stars based on input
displayStars proc
	; set array address
	lea esi, numArray

	; execute loop five times
	mov ecx, 5

forDivide:
	; save outer loop counter
	push ecx

	; divide current value in array by 10
	mov eax, [esi]
	mov ebx, 10
	mov edx, 0
	div ebx

	; set new counter for inner loop
	mov ecx, eax

forStars:
	; display star
	mov edx, OFFSET star
    call WriteString

	; display next star, if necessary
	loop forStars

	; restore outer loop counter
	pop ecx

	; continue to next element in numArray, if any
	call Crlf
	add esi, 4
	loop forDivide

ret
displayStars endp
;--------------------------end of displayStars------------------------------

main PROC
	call Clrscr

	; display welcome message explaining purpose of program
	mov	 edx, OFFSET welcomeMessage
	call WriteString

	; call getNumbers procedure
    call getNumbers

	; call displayStars procedure
	call displayStars    

exit
main ENDP

END main