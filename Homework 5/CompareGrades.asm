TITLE Compare Grades					

INCLUDE Irvine32.inc

.data
; input prompts
namePrompt BYTE "Please enter your name: ", 0
gradePrompt BYTE "Please enter your grade: ", 0

; output messages
welcomeMessage BYTE "Compare two students' grades in the course",0dh,0ah,0
outputMessage1 BYTE ", you got a ", 0
outputMessage2 BYTE " in the class",0dh,0ah,0
higherGrade BYTE " has a higher grade",0dh,0ah,0
sameGrade BYTE "Both have the same grade",0dh,0ah,0

; variables
name1 BYTE 20 DUP(0)
name2 BYTE 20 DUP(0)
grade1 DWORD ?
grade2 DWORD ?
letter1 BYTE ?
letter2 BYTE ?

.code
main PROC
	call Clrscr

	; display the welcome message explaining the purpose of the program
	mov	edx, OFFSET welcomeMessage
	call WriteString

	; ask for the first student's name
	mov edx, OFFSET namePrompt
    call WriteString

	; save the first student's name
	mov edx, OFFSET name1     
	mov ecx, 20
	call ReadString    
	
	; ask for the first student's grade
	mov edx, OFFSET gradePrompt
    call WriteString

	; save the first student's grade
	call ReadInt
	mov grade1, eax

	; determine first student's letter grade
	cmp grade1, 89
		jg letterA1
    cmp grade1, 79
		jg letterB1
    cmp grade1, 69
		jg letterC1
    cmp grade1, 59
		jg letterD1
	jmp letterF1

	letterA1:
		mov letter1, 'A'
		jmp end1
	letterB1:
		mov letter1, 'B'
		jmp end1
	letterC1:
		mov letter1, 'C'
		jmp end1
	letterD1:
		mov letter1, 'D'
		jmp end1
	letterF1:
		mov letter1, 'F'
	end1:

	; return first student's name and letter grade
	mov	edx, OFFSET name1
	call WriteString
	mov	edx, OFFSET outputMessage1
	call WriteString
	mov	edx, OFFSET letter1
	call WriteString
	mov	edx, OFFSET outputMessage2
	call WriteString

	; ask for the second student's name
	mov edx, OFFSET namePrompt
    call WriteString

	; save the second student's name
	mov edx, OFFSET name2  
	mov ecx, 20
	call ReadString    
	
	; ask for the second student's grade
	mov edx, OFFSET gradePrompt
    call WriteString

	; save the second student's grade
	call ReadInt
	mov grade2, eax

	; determine second student's letter grade
	cmp grade2, 89
		jg letterA2
    cmp grade2, 79
		jg letterB2
    cmp grade2, 69
		jg letterC2
    cmp grade2, 59
		jg letterD2
	jmp letterF2

	letterA2:
		mov letter2, 'A'
		jmp end2
	letterB2:
		mov letter2, 'B'
		jmp end2
	letterC2:
		mov letter2, 'C'
		jmp end2
	letterD2:
		mov letter2, 'D'
		jmp end2
	letterF2:
		mov letter2, 'F'
	end2:

	; return second student's name and letter grade
	mov	edx, OFFSET name2
	call WriteString
	mov	edx, OFFSET outputMessage1
	call WriteString
	mov	edx, OFFSET letter2
	call WriteString
	mov	edx, OFFSET outputMessage2
	call WriteString

	; compare students' grades and output appropriate message
	mov eax, grade2
	cmp eax, grade1
		jl grade1Higher
		je equalGrades
		jg grade2Higher

	grade1Higher:
		mov	edx, OFFSET name1
		call WriteString
		mov	edx, OFFSET higherGrade
		call WriteString
		jmp end3
	equalGrades:
		mov edx, OFFSET sameGrade
		call WriteString
		jmp end3
	grade2Higher:
		mov	edx, OFFSET name2
		call WriteString
		mov	edx, OFFSET higherGrade
		call WriteString
	end3:

	exit
main ENDP

END main