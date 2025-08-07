TITLE Geometry Functions

INCLUDE Irvine32.inc

.data
; input prompts
valuePrompt BYTE "Would you like to find the (1) AREA or (2) PERIMETER? Enter the number: ",0
shapePrompt BYTE "Is the shape a (1) RECTANGLE, (2) TRIANGLE, or (3) CIRCLE? Enter the number: ",0
rectLengthPrompt BYTE "What is the length of the rectangle? Enter the number: ",0
rectWidthPrompt BYTE "What is the width of the rectagle? Enter the number: ",0
triBasePrompt BYTE "What is the base of the triangle? Enter the number: ",0
triHeightPrompt BYTE "What is the height of the triangle? Enter the number: ",0
triSide1Prompt BYTE "What is the first side length of the triangle? Enter the number: ",0
triSide2Prompt BYTE "What is the second side length of the triangle? Enter the number: ",0
triSide3Prompt BYTE "What is the third side length of the triangle? Enter the number: ",0
circRadiusPrompt BYTE "What is the radius of the circle? Enter the number: ",0

; output messages
welcomeMessage BYTE "Calculate the area or perimeter of a rectangle, triangle, or circle",0dh,0ah,0
areaRectMessage BYTE "The area of the rectangle is ",0
perimeterRectMessage BYTE "The perimeter of the rectangle is ",0
areaTriMessage BYTE "The area of the triangle is ",0
perimeterTriMessage BYTE "The perimeter of the triangle is ",0
areaCircMessage BYTE "The area of the circle is ",0
perimeterCircMessage BYTE "The perimeter of the circle is ",0
invalidValueMessage BYTE "You did not enter a valid preference for value",0dh,0ah,0
invalidShapeMessage BYTE "You did not enter a valid preference for shape",0dh,0ah,0

; variables
value DWORD ?
shape DWORD ?
area DWORD ?
perimeter DWORD ?
rectLength DWORD ?
rectWidth DWORD ?
triBase DWORD ?
triHeight DWORD ?
triSide1 DWORD ?
triSide2 DWORD ?
triSide3 DWORD ?
circRadius DWORD ?

.code

;--------------------------getAreaRectangle------------------------------
getAreaRectangle proc
	; ask user for the rectangle length
	mov edx, OFFSET rectLengthPrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov rectLength, eax

	; ask user for the rectangle width
	mov edx, OFFSET rectWidthPrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov rectWidth, eax

	; calculate the area of the rectangle (length * width)
	mov eax, rectLength     
	mul rectWidth           
	mov area, eax           

	; display the result
	mov edx, OFFSET areaRectMessage
    call WriteString
	mov eax, area
	call WriteInt

ret
getAreaRectangle endp
;-----------------------end of getAreaRectangle--------------------------

;--------------------------getAreaTriangle------------------------------
getAreaTriangle proc
	; ask user for the triangle base
	mov edx, OFFSET triBasePrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov triBase, eax

	; ask user for the triangle height
	mov edx, OFFSET triHeightPrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov triHeight, eax

	; calculate the area of the triangle (base * height / 2)
	mov eax, triBase      
	mul triHeight         
	mov ebx, 2
	div ebx              
	mov area, eax      

	; display the result
	mov edx, OFFSET areaTriMessage
    call WriteString
	mov eax, area
	call WriteInt

ret
getAreaTriangle endp
;-----------------------end of getAreaTriangle--------------------------

;--------------------------getAreaCircle------------------------------
getAreaCircle proc
	; ask user for the circle radius
	mov edx, OFFSET circRadiusPrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov circRadius, eax

	; calculate the area of the circle (pi * radius * radius)
	mov eax, circRadius
	mul eax  
	mov ebx, 3
	mul ebx
	mov area, eax     

	; display the result
	mov edx, OFFSET areaCircMessage
    call WriteString
	mov eax, area
	call WriteInt

ret
getAreaCircle endp
;-----------------------end of getAreaCircle--------------------------

;--------------------------getPerimeterRectangle------------------------------
getPerimeterRectangle proc
	; ask user for the rectangle length
	mov edx, OFFSET rectLengthPrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov rectLength, eax

	; ask user for the rectangle width
	mov edx, OFFSET rectWidthPrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov rectWidth, eax

	; calculate the perimeter of the rectangle (2 * (length + width))
	mov eax, rectLength
	add eax, rectWidth
	mov ebx, eax
	add eax, ebx
	mov perimeter, eax
	
	; display the result
	mov edx, OFFSET perimeterRectMessage
    call WriteString
	mov eax, perimeter
	call WriteInt

ret
getPerimeterRectangle endp
;-----------------------getPerimeterRectangle--------------------------

;--------------------------getPerimeterTriangle------------------------------
getPerimeterTriangle proc
	; ask user for the triangle side 1
	mov edx, OFFSET triSide1Prompt
    call WriteString

	; save the user's input
	call ReadInt
	mov triSide1, eax

	; ask user for the triangle side 2
	mov edx, OFFSET triSide2Prompt
    call WriteString

	; save the user's input
	call ReadInt
	mov triSide2, eax

	; ask user for the triangle side 3
	mov edx, OFFSET triSide3Prompt
    call WriteString

	; save the user's input
	call ReadInt
	mov triSide3, eax

	; calculate the perimeter of the triangle (side1 + side2 + side 3)
	mov eax, triSide1
	add eax, triSide2
	add eax, triSide3
	mov perimeter, eax
	
	; display the result
	mov edx, OFFSET perimeterTriMessage
    call WriteString
	mov eax, perimeter
	call WriteInt

ret
getPerimeterTriangle endp
;-----------------------getPerimeterTriangle--------------------------

;--------------------------getPerimeterCircle------------------------------
getPerimeterCircle proc
	; ask user for the circle radius
	mov edx, OFFSET circRadiusPrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov circRadius, eax

	; calculate the perimeter of the circle (2 * pi * radius)
	mov eax, circRadius
	mov ebx, 2
	mul ebx
	mov ebx, 3
	mul ebx
	mov perimeter, eax     

	; display the result
	mov edx, OFFSET perimeterCircMessage
    call WriteString
	mov eax, perimeter
	call WriteInt

ret
getPerimeterCircle endp
;-----------------------end of getPerimeterCircle--------------------------



main PROC
	call Clrscr

	; display the welcome message explaining the purpose of the program
	mov	edx, OFFSET welcomeMessage
	call WriteString

	; ask user for the desired value (1 = area or 2 = perimeter)
	mov edx, OFFSET valuePrompt
    call WriteString

	; save the user's input
	call ReadInt
	mov value, eax

	; ask user for the desired shape (1 = rectangle, 2 = triangle, or 3 = circle)
	mov edx, OFFSET shapePrompt
    call WriteString

	; save the first student's name
	call ReadInt
	mov shape, eax

	; determine if desired value is area or perimeter
	cmp value, 1
		je FindArea
	cmp value, 2
		je FindPerimeter
	jmp InvalidValue

	FindArea:
		; determine if desired shape is rectangle, triangle, or circle
		cmp shape, 1
			je AreaRectangle
		cmp shape, 2
			je AreaTriangle
		cmp shape, 3
			je AreaCircle
		jmp InvalidArea

	AreaRectangle:
		call getAreaRectangle
		jmp end1
	AreaTriangle:
		call getAreaTriangle
		jmp end1
	AreaCircle:
		call getAreaCircle
		jmp end1
	InvalidArea:
		; display error message for invalid shape
		mov	edx, OFFSET invalidShapeMessage
		call WriteString

	end1:
	jmp end3

	FindPerimeter:
		; determine if desired shape is rectangle, triangle, or circle
		cmp shape, 1
			je PerimeterRectangle
		cmp shape, 2
			je PerimeterTriangle
		cmp shape, 3
			je PerimeterCircle
		jmp InvalidPerimeter

	PerimeterRectangle:
		call getPerimeterRectangle
		jmp end2
	PerimeterTriangle:
		call getPerimeterTriangle
		jmp end2
	PerimeterCircle:
		call getPerimeterCircle
		jmp end2
	InvalidPerimeter:
		; display error message for invalid shape
		mov	edx, OFFSET invalidShapeMessage
		call WriteString

	end2:
	jmp end3

	InvalidValue:
		; display error message for invalid value
		mov	edx, OFFSET invalidValueMessage
		call WriteString

	end3:

	exit
main ENDP

END main