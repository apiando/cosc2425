TITLE Arrays

INCLUDE Irvine32.inc

.data
; prompts and messages
welcomeMessage BYTE "This program finds the max, min, and average of an array of 10 numbers",0dh,0ah,0
introMessage BYTE "You will be asked to enter 10 numbers ranging from 1 to 100.",0dh,0ah,0
getNumber BYTE "Enter a number between 1 and 100: ",0
commaDivider BYTE ", ",0
displayArray BYTE "The array you entered is ",0
maxMessage BYTE "The max of this array is ",0
minMessage BYTE "The min of this array is ",0
avgMessage BYTE "The average of this array is is ",0

; number variables
numArray DWORD 10 DUP (?)
maxElem DWORD ?
minElem DWORD ?
sumElem DWORD 0
avgElem DWORD ?

.code

;-----------------------------findMaxElem----------------------------------
findMaxElem proc
	; set array address
	lea esi, numArray

	; set first max value
	mov eax, [esi]
	mov maxElem, eax

	; loop through remaining elements to find max
	mov ecx, 10

forMax:
	; get current element
	mov eax, [esi]

	; compare current max to current element
	cmp eax, maxElem
		jg newMax
		jmp notMax

newMax:
	; set new maxElem value
	mov maxElem, eax
	jmp notMax

notMax:
	; continue to next element, if any
	add esi, 4
	loop forMax

	; display max element
	mov edx, OFFSET maxMessage
    call WriteString
	mov eax, maxElem
	call WriteInt
	call Crlf

ret
findMaxElem endp
;--------------------------end of findMaxElem------------------------------

;-----------------------------findMinElem----------------------------------
findMinElem proc
	; set array address
	lea esi, numArray

	; set first min value
	mov eax, [esi]
	mov minElem, eax

	; loop through remaining elements to find min
	mov ecx, 10

forMin:
	; get current element
	mov eax, [esi]

	; compare current min to current element
	cmp minElem, eax
		jg newMin
		jmp notMin

newMin:
	; set new minElem value
	mov minElem, eax
	jmp notMin

notMin:
	; continue to next element, if any
	add esi, 4
	loop forMin

	; display min element
	mov edx, OFFSET minMessage
    call WriteString
	mov eax, minElem
	call WriteInt
	call Crlf

ret
findMinElem endp
;--------------------------end of findMinElem------------------------------

;-----------------------------findAvgElem----------------------------------
findAvg proc
	; loop through elements to find sum
	mov ecx, 10
	lea esi, numArray

forSum:
	; get current element
	mov eax, [esi]

	; add current element to cumulative sum
	add sumElem, eax

	; move on to next element, if any
	add esi, 4
	loop forSum

	; divide sum by 10 to find average
	mov eax, sumElem
	mov ebx, 10
	mov edx, 0
	div ebx

	; save average to avgElem
	mov avgElem, eax

	; display avg
	mov edx, OFFSET avgMessage
    call WriteString
	mov eax, avgElem
	call WriteInt
	call Crlf

ret
findAvg endp
;--------------------------end of findAvg------------------------------

main PROC
	call Clrscr

	; display welcome message explaining purpose of program
	mov	 edx, OFFSET welcomeMessage
	call WriteString

	; explain what the user is expected to do
	mov edx, OFFSET introMessage
    call WriteString

	; ask the user for the 10 numbers
	mov ecx, 10
	lea esi, numArray

forArray:
	; ask the user for a number
	mov edx, OFFSET getNumber
    call WriteString

	; save the user's input
	call ReadInt
	mov [esi], eax

	; move to the next array element
	add esi, 4
	loop forArray

	; begin displaying the array
	mov edx, OFFSET displayArray
    call WriteString

	; display the first element of the array
	lea esi, numArray
	mov eax, [esi]
	call WriteInt
	add esi, 4

	; display the rest of the array
	mov ecx, 9

forDisplay:
	; insert a comma divider
	mov edx, OFFSET commaDivider
    call WriteString

	; get the current element
	mov eax, [esi]

	; display the element
	call WriteInt

	; move to the next element, if any
	add esi, 4
	loop forDisplay

	call Crlf

	; find and display the max
	call findMaxElem

	; find and display the min
	call findMinElem

	; find and display the avg of the max and min
	call findAvg

	call Crlf

	exit
main ENDP

END main