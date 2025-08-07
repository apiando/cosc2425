TITLE Final Project | "Detention Escape"

INCLUDE Irvine32.inc

.data

; progression variables
sentBack DWORD 0
choice DWORD 0
ready DWORD 0
clueFound DWORD 0
secretKnown DWORD 0
hasBobbyPin DWORD 0
hallPass DWORD 0
busted DWORD 0
evidenceFound DWORD 0
secondAttempt DWORD 0

; introduction
welcomeMessage BYTE "Welcome to Detention Escape!",0dh,0ah,0
introMessage1 BYTE "In this game, you're a high school student stuck in detention for something you didn't do... spray painting the principal's car!",0dh,0ah,0
introMessage2 BYTE "Your mission? Navigate through a series of choices to successfully earn back your freedom!",0dh,0ah,0
introMessage3 BYTE "You have three tasks: sneak out of detention, gather evidence using clues, and prove your innocence to the school principal!",0dh,0ah,0
readyPrompt BYTE "Ready to begin the game? (1) YES or (2) NO: ",0
restartMessage BYTE "Restart the assembly program when you are ready to begin.",0dh,0ah,0

; game over
gameOverMessage BYTE "Thanks for playing! This game was created by Aaron Piando using assembly language.",0dh,0ah,0

; scene one
sceneIntro1_0 BYTE "After begrudgingly staying after school for detention, you've decided that you want stand for this injustice any longer. You're innocent, and you can prove it!",0dh,0ah,0
sceneIntro1_1 BYTE "You find yourself back at your desk in detention.",0dh,0ah,0
scenePrompt1 BYTE "What do you do? (1) SEARCH DESK, (2) CHECK WINDOW, or (3) ASK NEARBY STUDENT TO DISTRACT TEACHER: ",0

; scene two
sceneIntro2 BYTE "Inside the desk, you find a piece of paper which reads, 'I KNOW YOU WERE FRAMED. CHECK THE JANITOR'S CLOSET.'",0dh,0ah,0
scenePrompt2 BYTE "You found a clue!",0dh,0ah,0

; scene three
sceneIntro3 BYTE "You sneak to the window while the teacher is distracted and try to pull up the window.",0dh,0ah,0
scenePrompt3 BYTE "However, it doesn't budge... it must be stuck! It was worth a try.",0dh,0ah,0

; scene four
sceneIntro4_0 BYTE "You quietly sneak into the hallway.",0dh,0ah,0
sceneIntro4_1 BYTE "After your exchange with the librarian, you discover a concealed door you hadn't noticed before.",0dh,0ah,0
scenePrompt4_0 BYTE "Where do you decide to go next? (1) JANITOR'S CLOSET, (2) CAFETERIA, (3) NURSE'S OFFICE, (4) PRINCIPAL'S OFFICE, or (5) LIBRARY: ",0
scenePrompt4_1 BYTE "Where do you decide to go next? (1) JANITOR'S CLOSET, (2) CAFETERIA, (3) NURSE'S OFFICE, (4) PRINCIPAL'S OFFICE, (5) LIBRARY, or (6) CONCEALED DOOR: ",0

; scene five
sceneIntro5 BYTE "You pull on the door knob, but it's stuck. The janitor's closet must be locked!",0dh,0ah,0
scenePrompt5_0 BYTE "A hall monitor sees you attempt to break into the closet and sends you back to detention. You got busted!",0dh,0ah,0
scenePrompt5_1 BYTE "You manage to use the bobby pin you picked up in the cafeteria to pick the lock and break into the closet before anyone spots you.",0dh,0ah,0

; scene six
sceneIntro6 BYTE "You reach the cafeteria, but it's dark and empty inside.",0dh,0ah,0
scenePrompt6 BYTE "You spot a bobby pin on the floor, so you pick it up on your way out.",0dh,0ah,0

; scene seven
sceneIntro7 BYTE "The nurse asks you if you feel sick, but you're not here because you feel unwell. Instead, you explain your mission to the nurse.",0dh,0ah,0
scenePrompt7_0 BYTE "Without any clues or evidence to support your cause, the nurse doesn't believe you and sends you back to detention. You got busted!",0dh,0ah,0
scenePrompt7_1 BYTE "Using the clue and evidence you have, you convince the nurse to help you, and she gives you a hall pass to aid you in your search.",0dh,0ah,0

; scene eight
sceneIntro8 BYTE "You arrive at the principal's office, but the principal is nowhere to be found... he must be somewhere else in the school!",0dh,0ah,0
scenePrompt8_0 BYTE "Without a hall pass, the principal's receptionist catches you skipping detention and sends you back. You got busted!",0dh,0ah,0
scenePrompt8_1 BYTE "After showing her the hall pass the nurse gave you, the principal's receptionist allows you to continue searching the school for the principal",0dh,0ah,0

; scene nine
sceneIntro9 BYTE "As you enter the janitor's closet, you hear a mop bucket rolling down the hallway... the janitor is coming!",0dh,0ah,0
scenePrompt9 BYTE "Quick! Where do you look for evidence? (1) SHELF, (2) TOOLBOX, or (3) CABINET: ",0

; scene ten
sceneIntro10 BYTE "You find a crumpled piece of paper taped to the bottom of one of the shelves. You open it to find that it's a confession note signed by the notorious class prankster. This could clear your name!",0dh,0ah,0
scenePrompt10 BYTE "The janitor suddenly enters the closet and catches you looking through his stuff. However, using the evidence you found, you convince him to let you go without any trouble.",0dh,0ah,0

; scene eleven
sceneIntro11 BYTE "You open the toolbox to discover... tools.",0dh,0ah,0
scenePrompt11 BYTE "The janitor yells at you for breaking into his closet and sends you back to detention. You got busted!",0dh,0ah,0

; scene twelve
sceneIntro12 BYTE "You open the cabinet to discover... cleaning supplies.",0dh,0ah,0
scenePrompt12 BYTE "The janitor yells at you for breaking into his closet and sends you back to detention. You got busted!",0dh,0ah,0

; scene thirteen
sceneIntro13 BYTE "As you enter the library, you and the librarian immediately make eye contact. He looks a bit rattled... he probably doesn't get visited by many students.",0dh,0ah,0
scenePrompt13_0 BYTE "Without a hall pass, the librarian catches you skipping detention and sends you back. You got busted!",0dh,0ah,0
scenePrompt13_1 BYTE "After showing him your hall pass, you ask the librarian for help finding the principal. He informs you that the principal is in the hidden staff lounge. Do you... (1) ASK FOR DIRECTIONS or (2) RETURN TO THE HALLWAY: ",0

; scene fourteen
sceneIntro14 BYTE "The librarian scoffs at you, saying 'Why would I tell a student where the HIDDEN staff lounge is? I'm not telling you.'",0dh,0ah,0
scenePrompt14 BYTE "Do you... (1) CONTINUE PLEADING, (2) GLARE AT HIM, or (3) RETURN TO THE HALLWAY: ",0

; scene fifteen
sceneIntro15 BYTE "You can tell your excessive pleading annoys the librarian, so you decide to get louder, and louder, and louder, until...",0dh,0ah,0
scenePrompt15 BYTE "He decides to send you back to detention for violating the library noise policy. You got busted!",0dh,0ah,0

; scene sixteen
sceneIntro16 BYTE "You can tell your fierce glare makes the librarian uncomfortable, so you keep glaring, and glearing, and glaring, until...",0dh,0ah,0
scenePrompt16 BYTE "He finally blurts out, 'OKAY FINE! The staff lounge is in Room 475. The keypad code is 2536. Now LEAVE ME ALONE!'",0dh,0ah,0

; scene seventeen
sceneIntro17 BYTE "You pull on the door knob, but it's stuck. The concealed door must be locked!",0dh,0ah,0
scenePrompt17_0 BYTE "A hall monitor sees you attempt to break into the staff-only area and sends you back to detention. You got busted!",0dh,0ah,0
scenePrompt17_1 BYTE "You manage to use the bobby pin you picked up in the cafeteria to pick the lock and break into the staff-only area before anyone spots you",0dh,0ah,0

; scene eighteen
sceneIntro18 BYTE "You open the door and enter a shady corridor. In front of you, there are three doors.",0dh,0ah,0
scenePrompt18 BYTE "Which one do you approach? (1) ROOM 375, (2) ROOM 425, or (3) ROOM 475: ",0

; scene nineteen
sceneIntro19 BYTE "You turn the doorknob to discover... a printer and a fax machine.",0dh,0ah,0
scenePrompt19 BYTE "Standing at the printer is the detention monitor! She looks up and recognizes you. Uh oh...",0dh,0ah,0
endingOne BYTE "The detention monitor drags you back to detention. You were assigned another detention for breaking into a staff-only area of the school. GAME OVER.",0dh,0ah,0

; scene twenty
sceneIntro20 BYTE "You turn the doorknob to discover... a storage supply closet.",0dh,0ah,0
scenePrompt20 BYTE "Nothing in here but toilet paper rolls, extra desks, and boxes of whiteboard markers. You return to the corridor.",0dh,0ah,0

; scene twenty one
sceneIntro21 BYTE "You pull on the door knob, but it's stuck. The staff lounge must be locked!",0dh,0ah,0
scenePrompt21 BYTE "You must enter a code on the keypad to unlock it, but what code do you enter? (1) 2635, (2) 2365, (3) 2536, or (4) 2356: ",0

; scene twenty two
sceneIntro22 BYTE "The combination code you entered was incorrect.",0dh,0ah,0
scenePrompt22_0 BYTE "You only have one more attempt to enter the correct code before an alarm bell sounds.",0dh,0ah,0
scenePrompt22_1 BYTE "The principal opens the door to find you attempting to break into the staff lounge!",0dh,0ah,0

; scene twenty three
sceneIntro23 BYTE "The door suddenly opens, and you look up to see an angry principal.",0dh,0ah,0 
scenePrompt23 BYTE "Before you get the chance to explain yourself, he yells, 'YOU! You are supposed to be in detention for putting graffiti on my car!",0dh,0ah,0
endingTwo BYTE "The principal drags you back to detention, where you spend the afternoon. You were assigned another detention for breaking into a staff-only area of the school. GAME OVER.",0dh,0ah,0

; scene twenty four
sceneIntro24 BYTE "You turn the unlocked doorknob. Seated at a table in the corner of the lounge is the principal, who is still chewing on his PB & J sandwich.",0dh,0ah,0
scenePrompt24 BYTE "What do you say? (1) 'Umm... good afternoon, sir.' or (2) 'Yo, what's good Mr. Principal?': ",0

; scene twenty five
sceneIntro25 BYTE "The principal calmly looks up, saying 'What are you doing here? Who let you in here?'",0dh,0ah,0
scenePrompt25 BYTE "You respond by saying... (1) 'Well, I'd like to prove my innocence to you' or (2) 'Well, the thing is... I'M INNOCENT! YOU CAN'T KEEP ME HERE!': ",0dh,0ah,0

; scene twenty six
sceneIntro26 BYTE "Because you approached the principal respectfully, he decides to hear what you have to say.",0dh,0ah,0
scenePrompt26_0 BYTE "After presenting him with the evidence you found, the principal realizes you were framed.",0dh,0ah,0
scenePrompt26_1 BYTE "Without any evidence to support your claims and reports from staff that you were busted for skipping, the principal doesn't believe you.",0dh,0ah,0
scenePrompt26_2 BYTE "Without any evidence to support your claims, the principal doesn't believe you but lets you off with a warning.",0dh,0ah,0

; scene twenty seven
sceneIntro27 BYTE "The principal releases you from detention and calls your parents to apologize for the misunderstanding.",0dh,0ah,0
scenePrompt27 BYTE "To make up for the mistake, the principal offers you a packet of cookies and a juice box... not much, but you'll take it!",0dh,0ah,0
endingThree BYTE "After all the chaos, the class prankster confesses to the vandalism, and he is assigned two detentions. Justice has been served! GAME OVER.",0dh,0ah,0

; scene twenty eight
sceneIntro28 BYTE "The principal sends you back to detention, where you spend the afternoon. He calls your parents to inform them you were caught skipping detention.",0dh,0ah,0
scenePrompt28 BYTE "You are so not looking forward to going home and seeing your parents after this...",0dh,0ah,0
endingFour BYTE "Despite your efforts, you had no evidence to prove your innocence, and you were given another detention for getting caught skipping! GAME OVER.",0dh,0ah,0

; scene twenty nine
sceneIntro29 BYTE "The principal is offended by your disrespectful language. He gets up from his chair and begins swiftly walking toward you. Don't let him catch you!",0dh,0ah,0
scenePrompt29 BYTE "You turn around and begin running through the hallways, searching for an exit. As you approach a fork in the hallway, you decide to turn... (1) RIGHT or (2) LEFT: ",0

; scene thirty
sceneIntro30 BYTE "You turn and... you encounter a dead end! You turn around and find the principal quickly approaching and angrily staring you down.",0dh,0ah,0
scenePrompt30 BYTE "Sorry but... this isn't looking good for you!",0dh,0ah,0
endingFive BYTE "In the end, you are sent back to detention and are assigned two additional detentions for your disrespectful language and for making the principal chase after you. GAME OVER.",0dh,0ah,0

; scene thirty one
sceneIntro31 BYTE "You turn and keep running a few more feet until you encounter another fork in the hallway.",0dh,0ah,0
scenePrompt31 BYTE "You decide to turn... (1) RIGHT or (2) LEFT: ",0

; scene thirty two
sceneIntro32 BYTE "You turn and encounter one final fork in the hallway, but which direction leads to the exit?!",0dh,0ah,0
scenePrompt32 BYTE "With the principal on your tail, you decide to go... (1) RIGHT or (2) LEFT: ",0

; scene thirty three
sceneIntro33 BYTE "You turn and... you find the exit! You run through the doors and immediately feel the heat of the afternoon sun hit. It feels so nice after being stuck inside all day!",0dh,0ah,0
scenePrompt33 BYTE "You look back to see the principal by the door, out of breath. You did it, you're free!",0dh,0ah,0
endingSix BYTE "You run all the way back home, where your mom has just finished preparing dinner. She doesn't suspect a thing! Let's hope the principal is too out of breath to call her and explain everything! GAME OVER.",0dh,0ah,0

.code

;-----------------------------sceneOne----------------------------------
; this procedure starts the game with the opening scene, where the user is stuck in detention and tries to sneak out

sceneOne proc

	call Crlf

	; if user was sent back to this scene from another scene, do not repeat the opening dialogue
	mov eax, sentBack
	cmp eax, 0
		je BeginDialogue
		jg SkipDialogue

BeginDialogue:
	; display beginning dialogue explaining situation the user is currently in
	mov	 edx, OFFSET sceneIntro1_0
	call WriteString
	jmp nextLine1

skipDialogue:
	; display message introducing prompt
	mov	 edx, OFFSET sceneIntro1_1
	call WriteString
	jmp nextLine1

nextLine1:
	; display prompt with user's choices
	mov	 edx, OFFSET scenePrompt1
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 2
		jl Desk
		je Window
		jg Distract

Desk:
	call sceneTwo
	jmp endSceneOne

Window:
	call sceneThree
	jmp endSceneOne

Distract:
	call sceneFour
	jmp endSceneOne

endSceneOne:

ret
sceneOne endp
;--------------------------end of sceneOne------------------------------

;-----------------------------sceneTwo----------------------------------
; this procedure allows the user to discover a clue inside of their desk

sceneTwo proc

	call Crlf

	; display message announcing contents of desk
	mov	 edx, OFFSET sceneIntro2
	call WriteString

	; display message announcing discovery of clue
	mov clueFound, 1
	mov	 edx, OFFSET scenePrompt2
	call WriteString

	; return to sceneOne
	mov sentBack, 1
	call sceneOne

ret
sceneTwo endp
;--------------------------end of sceneTwo------------------------------

;-----------------------------sceneThree----------------------------------
; this procedure allows the user to attempt to open a locked window in the detention classroom

sceneThree proc

	call Crlf

	; display message announcing user's attempt to open window
	mov	 edx, OFFSET sceneIntro3
	call WriteString

	; display message announcing that the window is locked
	mov	 edx, OFFSET scenePrompt3
	call WriteString

	; return to sceneOne
	mov sentBack, 1
	call sceneOne

ret
sceneThree endp
;--------------------------end of sceneThree------------------------------

;-----------------------------sceneFour----------------------------------
; this allows user to enter the hallway and presents them with options on where to go next in the school

sceneFour proc

	call Crlf

	; display message announcing that the user has snuck into the hallway
	mov	edx, OFFSET sceneIntro4_0
	call WriteString

	; if user has discovered the secret staff-only area of the school, reveal the concealed door
	mov eax, secretKnown
	cmp eax, 0
		je NoSecret
		jg YesSecret

NoSecret:
	; display message announcing options for places for user to go
	mov	 edx, OFFSET scenePrompt4_0
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je JanitorNo
	cmp choice, 2
		je CafeteriaNo
	cmp choice, 3
		je NurseNo
	cmp choice, 4
		je PrincipalNo
		jmp LibraryNo

JanitorNo:
	call sceneFive
	jmp endSceneFour

CafeteriaNo:
	call sceneSix
	jmp endSceneFour

NurseNo:
	call sceneSeven
	jmp endSceneFour

PrincipalNo:
	call sceneEight
	jmp endSceneFour

LibraryNo:
	call sceneThirteen
	jmp endSceneFour

YesSecret:
	; display message announcing options for places for user to go, including newly discovered concealed door
	mov	edx, OFFSET sceneIntro4_1
	call WriteString
	mov	edx, OFFSET scenePrompt4_1
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je JanitorYes
	cmp choice, 2
		je CafeteriaYes
	cmp choice, 3
		je NurseYes
	cmp choice, 4
		je PrincipalYes
	cmp choice, 5
		je LibraryYes
		jmp Concealed

JanitorYes:
	call sceneFive
	jmp endSceneFour

CafeteriaYes:
	call sceneSix
	jmp endSceneFour

NurseYes:
	call sceneSeven
	jmp endSceneFour

PrincipalYes:
	call sceneEight
	jmp endSceneFour

LibraryYes:
	call sceneThirteen
	jmp endSceneFour

Concealed:
	call sceneSeventeen
	jmp endSceneFour

endSceneFour:

ret
sceneFour endp
;--------------------------end of sceneFour------------------------------

;-----------------------------sceneFive----------------------------------
; this procedure allows the user to attempt to enter the janitor's closet

sceneFive proc

	call Crlf

	; display message announcing user's attempt to open door to the janitor's closet
	mov	 edx, OFFSET sceneIntro5
	call WriteString

	; outcome of scene will depend on whether or not the user has obtained a bobby pin from the cafeteria floor
	mov eax, hasBobbyPin
	cmp eax, 0
		je JanitorBusted
		jg JanitorEnter

JanitorBusted:
	; display message announcing that the user was busted for trying to break in
	mov busted, 1
	mov	 edx, OFFSET scenePrompt5_0
	call WriteString

	; send user back to detention (sceneOne)
	mov sentBack, 1
	call sceneOne
	jmp endSceneFive

JanitorEnter:
	; display message announcing that user picked the lock and entered the closet
	mov	 edx, OFFSET scenePrompt5_1
	call WriteString

	; send user to sceneNine
	call sceneNine
	jmp endSceneFive

endSceneFive:

ret
sceneFive endp
;--------------------------end of sceneFive------------------------------

;-----------------------------sceneSix----------------------------------
; this procedure allows the user to attempt to explore the cafeteria, only to find a bobby pin on the floor

sceneSix proc

	call Crlf

	; display message announcing user's attempt to explore cafeteria
	mov	 edx, OFFSET sceneIntro6
	call WriteString

	; display message announcing that the user has acquired a bobby pin
	mov hasBobbyPin, 1
	mov	 edx, OFFSET scenePrompt6
	call WriteString

	; send user back to hallway (sceneFour)
	call sceneFour

ret
sceneSix endp
;--------------------------end of sceneSix------------------------------

;-----------------------------sceneSeven----------------------------------
; this procedure allows the user to attempt to interact with the nurse

sceneSeven proc

	call Crlf

	; display message announcing user's arrival at the nurse's office
	mov	 edx, OFFSET sceneIntro7
	call WriteString

	; outcome of scene will depend on whether or not the user has a clue or evidence
	mov eax, clueFound
	add eax, evidenceFound
	cmp eax, 0
		je NurseBusted
		jg NursePass

NurseBusted:
	; display message announcing that the user was busted for skipping detention
	mov busted, 1
	mov	edx, OFFSET scenePrompt7_0
	call WriteString

	; send user back to detention (sceneOne)
	mov sentBack, 1
	call sceneOne
	jmp endSceneSeven

NursePass:
	; display message announcing that user convinced the nurse to give them a hall pass
	mov hallPass, 1
	mov	 edx, OFFSET scenePrompt7_1
	call WriteString

	; send user to back to hallway (sceneFour)
	call sceneFour
	jmp endSceneSeven

endSceneSeven:

ret
sceneSeven endp
;--------------------------end of sceneSeven------------------------------

;-----------------------------sceneEight----------------------------------
; this procedure allows the user to attempt to find the principal in his office

sceneEight proc

	call Crlf

	; display message announcing user's attempt to find principal in his office
	mov	 edx, OFFSET sceneIntro8
	call WriteString

	; outcome of scene will depend on whether or not the user has obtained a hall pass from the nurse's office
	mov eax, hallPass
	cmp eax, 0
		je ReceptionistBusted
		jg ReceptionistAllowed

ReceptionistBusted:
	; display message announcing that the user was busted for skipping detention
	mov busted, 1
	mov	 edx, OFFSET scenePrompt8_0
	call WriteString

	; send user back to detention (sceneOne)
	mov sentBack, 1
	call sceneOne
	jmp endSceneEight

ReceptionistAllowed:
	; display message announcing that receptionist allowed the user to continue finding the principal
	mov	 edx, OFFSET scenePrompt8_1
	call WriteString

	; send user to hallway (sceneFour)
	call sceneFour
	jmp endSceneEight

endSceneEight:

ret
sceneEight endp
;--------------------------end of sceneEight------------------------------

;-----------------------------sceneNine----------------------------------
; this procedure allows the user to look for evidence in the janitor's closet

sceneNine proc

	call Crlf

	; display message announcing that the janitor is nearby
	mov	 edx, OFFSET sceneIntro9
	call WriteString

	; display prompt with places for the user to search for evidence
	mov	 edx, OFFSET scenePrompt9
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 2
		jl Shelf
		je Toolbox
		jg Cabinet

Shelf:
	call sceneTen
	jmp endSceneNine

Toolbox:
	call sceneEleven
	jmp endSceneNine

Cabinet:
	call sceneTwelve
	jmp endSceneNine

endSceneNine:

ret
sceneNine endp
;--------------------------end of sceneNine------------------------------

;-----------------------------sceneTen----------------------------------
; this procedure allows the user to find the evidence they need and be let go by the janitor

sceneTen proc

	call Crlf

	; display message announcing user's discovery of evidence
	mov evidenceFound, 1
	mov	 edx, OFFSET sceneIntro10
	call WriteString

	; display message announcing that the janitor has let them go
	mov	 edx, OFFSET scenePrompt10
	call WriteString

	; send user back to hallway (sceneFour)
	call sceneFour

ret
sceneTen endp
;--------------------------end of sceneTen------------------------------

;-----------------------------sceneEleven----------------------------------
; this procedure allows the user to inspect the toolbox

sceneEleven proc

	call Crlf

	; display message announcing failure to find evidence
	mov	 edx, OFFSET sceneIntro11
	call WriteString

	; display message announcing that the janitor has busted them
	mov busted, 1
	mov	 edx, OFFSET scenePrompt11
	call WriteString

	; send user back to detention (sceneOne)
	mov sentBack, 1
	call sceneOne

ret
sceneEleven endp
;--------------------------end of sceneEleven------------------------------

;-----------------------------sceneTwelve----------------------------------
; this procedure allows the user to inspect the cabinet

sceneTwelve proc

	call Crlf

	; display message announcing failure to find evidence
	mov	 edx, OFFSET sceneIntro12
	call WriteString

	; display message announcing that the janitor has busted them
	mov busted, 1
	mov	 edx, OFFSET scenePrompt12
	call WriteString

	; send user back to detention (sceneOne)
	mov sentBack, 1
	call sceneOne

ret
sceneTwelve endp
;--------------------------end of sceneTwelve------------------------------

;-----------------------------sceneThirteen----------------------------------
; this procedure allows the user to attempt to explore the library and interact with the librarian

sceneThirteen proc

	call Crlf

	; display message announcing user's arrival at the library
	mov	 edx, OFFSET sceneIntro13
	call WriteString

	; outcome of scene will depend on whether or not the user has obtained a hall pass from the nurse's office
	mov eax, hallPass
	cmp eax, 0
		je LibrarianBusted
		jg LibrarianConvo

LibrarianBusted:
	; display message announcing that the user was busted for skipping detention
	mov busted, 1
	mov	 edx, OFFSET scenePrompt13_0
	call WriteString

	; send user back to detention (sceneOne)
	mov sentBack, 1
	call sceneOne
	jmp endSceneThirteen

LibrarianConvo:
	; display message displaying dialogue choices for conversation with librarian
	mov secretKnown, 1
	mov	 edx, OFFSET scenePrompt13_1
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je Ask
		jg Hallway13

Ask:
	call sceneFourteen
	jmp endSceneThirteen

Hallway13:
	call sceneFour
	jmp endSceneThirteen

endSceneThirteen:

ret
sceneThirteen endp
;--------------------------end of sceneThirteen------------------------------

;-----------------------------sceneFourteen----------------------------------
; this procedure allows the user to continue a conversation with the librarian

sceneFourteen proc

	call Crlf

	; display message displaying the librarian's response to the user asking for directions to staff-only lounge
	mov	 edx, OFFSET sceneIntro14
	call WriteString

	; display prompt with different responses to the librarian
	mov	 edx, OFFSET scenePrompt14
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 2
		jl Plead
		je Glare
		jg Hallway14

Plead:
	call sceneFifteen
	jmp endSceneFourteen

Glare:
	call sceneSixteen
	jmp endSceneFourteen

Hallway14:
	call sceneFour
	jmp endSceneFourteen

endSceneFourteen:

ret
sceneFourteen endp
;--------------------------end of sceneFourteen------------------------------

;-----------------------------sceneFifteen----------------------------------
; this procedure informs the user that the librarian has busted them for violating the noise level policy

sceneFifteen proc

	call Crlf

	; display message announcing librarian's annoyance at pleading
	mov	 edx, OFFSET sceneIntro15
	call WriteString

	; display message announcing that the librarian has busted them
	mov busted, 1
	mov	 edx, OFFSET scenePrompt15
	call WriteString

	; send user back to detention (sceneOne)
	mov sentBack, 1
	call sceneOne

ret
sceneFifteen endp
;--------------------------end of sceneFifteen------------------------------

;-----------------------------sceneSixteen----------------------------------
; this procedure informs the user that their glaring made the librarian uncomfortable enough to reveal the secret

sceneSixteen proc

	call Crlf

	; display message announcing librarian's discomfort at glaring
	mov	 edx, OFFSET sceneIntro16
	call WriteString

	; display message containing room number and keypad combination for staff-only lounge
	mov busted, 1
	mov	 edx, OFFSET scenePrompt16
	call WriteString

	; send user back to hallway (sceneFour)
	call sceneFour

ret
sceneSixteen endp
;--------------------------end of sceneSixteen------------------------------

;-----------------------------sceneSeventeen----------------------------------
; this procedure allows the user to attempt to enter the concealed door in the hallway

sceneSeventeen proc

	call Crlf

	; display message announcing user's attempt to open concealed door
	mov	 edx, OFFSET sceneIntro17
	call WriteString

	; outcome of scene will depend on whether or not the user has obtained a bobby pin from the cafeteria floor
	mov eax, hasBobbyPin
	cmp eax, 0
		je ConcealedBusted
		jg ConcealedEnter

ConcealedBusted:
	; display message announcing that the user was busted for trying to break in
	mov busted, 1
	mov	 edx, OFFSET scenePrompt17_0
	call WriteString

	; send user back to detention (sceneOne)
	mov sentBack, 1
	call sceneOne
	jmp endSceneSeventeen

ConcealedEnter:
	; display message announcing that user picked the lock and entered the closet
	mov	 edx, OFFSET scenePrompt17_1
	call WriteString

	; send user to sceneEighteen
	call sceneEighteen
	jmp endSceneSeventeen

endSceneSeventeen:

ret
sceneSeventeen endp
;--------------------------end of sceneSeventeen------------------------------

;-----------------------------sceneEighteen----------------------------------
; this procedure allows the user to choose a door to enter in the shady corridor

sceneEighteen proc

	call Crlf

	; display message displaying the layout of the shady corridor
	mov	 edx, OFFSET sceneIntro18
	call WriteString

	; display prompt with different doors for the user to choose from
	mov	 edx, OFFSET scenePrompt18
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 2
		jl Rm375
		je Rm425
		jg Rm475

Rm375:
	call sceneNineteen
	jmp endSceneEighteen

Rm425:
	call sceneTwenty
	jmp endSceneEighteen

Rm475:
	call sceneTwentyOne
	jmp endSceneEighteen

endSceneEighteen:

ret
sceneEighteen endp
;--------------------------end of sceneEighteen------------------------------

;-----------------------------sceneNineteen----------------------------------
; this procedure informs the user that they have reached ENDING ONE

sceneNineteen proc

	call Crlf

	; display message announcing the room the user has discovered
	mov	 edx, OFFSET sceneIntro19
	call WriteString

	; display message announcing the detention monitor has spotted the user
	mov	 edx, OFFSET scenePrompt16
	call WriteString

	; display message explaining ENDING ONE
	mov	 edx, OFFSET endingOne
	call WriteString
	call endGame

ret
sceneNineteen endp
;--------------------------end of sceneNineteen------------------------------

;-----------------------------sceneTwenty----------------------------------
; this procedure informs the user that their glaring made the librarian uncomfortable enough to reveal the secret

sceneTwenty proc

	call Crlf

	; display message announcing the room the user has discovered
	mov	 edx, OFFSET sceneIntro20
	call WriteString

	; display message explaining contents of supply closet
	mov	 edx, OFFSET scenePrompt20
	call WriteString

	; send user back to shady corridor
	call sceneEighteen

ret
sceneTwenty endp
;--------------------------end of sceneTwenty------------------------------

;-----------------------------sceneTwentyOne----------------------------------
; this procedure allows the user to enter a code into the keypad of the staff lounge

sceneTwentyOne proc

	call Crlf

	; display message explaining that the door to the lounge is locked
	mov	 edx, OFFSET sceneIntro21
	call WriteString

	; display prompt with different keypad combinations for the user to choose from
	mov	 edx, OFFSET scenePrompt21
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je Code2635
	cmp choice, 2
		je Code2365
	cmp choice, 3
		je Code2536
		jmp Code2356

Code2635:
	call sceneTwentyTwo
	jmp endSceneTwentyOne

Code2365:
	call sceneTwentyTwo
	jmp endSceneTwentyOne

Code2536:
	call sceneTwentyFour
	jmp endSceneTwentyOne

Code2356:
	call sceneTwentyTwo
	jmp endSceneTwentyOne

endSceneTwentyOne:

ret
sceneTwentyOne endp
;--------------------------end of sceneTwentyOne------------------------------

;-----------------------------sceneTwentyTwo----------------------------------
; this procedure informs the user they selected the wrong keypad combination and that they only have two attempts

sceneTwentyTwo proc

	call Crlf

	; display message announcing the keypad combination the user entered was incorrect
	mov	 edx, OFFSET sceneIntro22
	call WriteString

	; outcome of scene will depend on whether or not the user has already attempted an incorrect combination once before
	mov eax, secondAttempt
	cmp eax, 0
		je FirstAttempt
		jg AlreadyAttempted

FirstAttempt:
	; display message announcing that the user has one more attempt before an alarm goes off
	mov secondAttempt, 1
	mov	edx, OFFSET scenePrompt22_0
	call WriteString

	; send user back to previous scene (sceneTwentyOne)
	call sceneTwentyOne
	jmp endSceneTwentyTwo

AlreadyAttempted:
	; display message announcing that the alarm has gone off and the principal caught them
	mov	edx, OFFSET scenePrompt22_1
	call WriteString

	; send user to scene with ENDING TWO (sceneTwentyThree)
	call sceneTwentyThree
	jmp endSceneTwentyTwo

endSceneTwentyTwo:

ret
sceneTwentyTwo endp
;--------------------------end of sceneTwentyTwo------------------------------

;-----------------------------sceneTwentyThree----------------------------------
; this procedure informs the user that they have reached ENDING TWO

sceneTwentyThree proc

	call Crlf

	; display message announcing that the principal caught them trying to break into the staff lounge
	mov	 edx, OFFSET sceneIntro23
	call WriteString

	; display message announcing that the principal stills believes the user vandalized his car
	mov	 edx, OFFSET scenePrompt23
	call WriteString

	; display message explaining ENDING TWO
	mov	 edx, OFFSET endingTwo
	call WriteString
	call endGame

ret
sceneTwentyThree endp
;--------------------------end of sceneTwentyThree------------------------------

;-----------------------------sceneTwentyFour----------------------------------
; this procedure allows the user to make a first impression on the principal after entering the staff lounge

sceneTwentyFour proc

	call Crlf

	; display message displaying the location of the principal
	mov	 edx, OFFSET sceneIntro24
	call WriteString

	; display prompt with different things to say to the principal
	mov	 edx, OFFSET scenePrompt24
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je Respectful24
		jg Disrespectful24

Respectful24:
	call sceneTwentyFive
	jmp endSceneTwentyFour

Disrespectful24:
	call sceneTwentyNine
	jmp endSceneTwentyFour

endSceneTwentyFour:

ret
sceneTwentyFour endp
;--------------------------end of sceneTwentyFour------------------------------

;-----------------------------sceneTwentyFive----------------------------------
; this procedure allows the user to respond to the principal after approaching him respectfully

sceneTwentyFive proc

	call Crlf

	; display message displaying the principal's response to the user's initial statement
	mov	 edx, OFFSET sceneIntro25
	call WriteString

	; display prompt with different things to say to the principal
	mov	 edx, OFFSET scenePrompt25
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je Respectful25
		jg Disrespectful25

Respectful25:
	call sceneTwentySix
	jmp endSceneTwentyFive

Disrespectful25:
	call sceneTwentyNine
	jmp endSceneTwentyFive

endSceneTwentyFive:

ret
sceneTwentyFive endp
;--------------------------end of sceneTwentyFive------------------------------

;-----------------------------sceneTwentySix----------------------------------
; this procedure determines how the principal responds to the user's claims of innocence after being approached respectfully

sceneTwentySix proc

	call Crlf

	; display message informing the user that their respectful approach convinced the principal to hear them out
	mov	 edx, OFFSET sceneIntro26
	call WriteString

	; outcome depends on whether or not the user has found evidence or has been busted
	mov eax, evidenceFound
	mov ebx, busted
	cmp eax, 1
		je GetEndingThree
	cmp ebx, 1
		je GetEndingFour
		jmp startOver

GetEndingThree:
	; display prompt with explanation of principal's decision
	mov	 edx, OFFSET scenePrompt26_0
	call WriteString

	call sceneTwentySeven
	jmp endSceneTwentySix

GetEndingFour:
	; display prompt with explanation of principal's decision
	mov	 edx, OFFSET scenePrompt26_1
	call WriteString

	call sceneTwentyEight
	jmp endSceneTwentySix

startOver:
	; display prompt with explanation of principal's decision
	mov	 edx, OFFSET scenePrompt26_2
	call WriteString

	mov sentBack, 1
	call sceneOne
	jmp endSceneTwentySix

endSceneTwentySix:

ret
sceneTwentySix endp
;--------------------------end of sceneTwentySix------------------------------

;-----------------------------sceneTwentySeven----------------------------------
; this procedure informs the user that they have reached ENDING THREE

sceneTwentySeven proc

	call Crlf

	; display message announcing that the principal has released you from detention
	mov	 edx, OFFSET sceneIntro27
	call WriteString

	; display message announcing that the principal gave you snacks in return
	mov	 edx, OFFSET scenePrompt27
	call WriteString

	; display message explaining ENDING THREE
	mov	 edx, OFFSET endingThree
	call WriteString
	call endGame

ret
sceneTwentySeven endp
;--------------------------end of sceneTwentySeven------------------------------

;-----------------------------sceneTwentyEight----------------------------------
; this procedure informs the user that they have reached ENDING FOUR

sceneTwentyEight proc

	call Crlf

	; display message announcing that the principal has sent you back to detention
	mov	 edx, OFFSET sceneIntro28
	call WriteString

	; display message announcing that the principal called your parents
	mov	 edx, OFFSET scenePrompt28
	call WriteString

	; display message explaining ENDING FOUR
	mov	 edx, OFFSET endingFour
	call WriteString
	call endGame

ret
sceneTwentyEight endp
;--------------------------end of sceneTwentyEight------------------------------

;-----------------------------sceneTwentyNine----------------------------------
; this procedure allows the user to begin navigating the first fork in the hallway while being chased

sceneTwentyNine proc

	call Crlf

	; display message displaying the principal's response to the user's disprespectful language
	mov	 edx, OFFSET sceneIntro29
	call WriteString

	; display prompt with two different directions the user can take
	mov	 edx, OFFSET scenePrompt29
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je Right29
		jg Left29

Right29:
	call sceneThirty
	jmp endSceneTwentyNine

Left29:
	call sceneThirtyOne
	jmp endSceneTwentyNine

endSceneTwentyNine:

ret
sceneTwentyNine endp
;--------------------------end of sceneTwentyNine------------------------------

;-----------------------------sceneThirty----------------------------------
; this procedure informs the user that they have reached ENDING FIVE

sceneThirty proc

	call Crlf

	; display message announcing that the user has encountered a dead end
	mov	 edx, OFFSET sceneIntro30
	call WriteString

	; display message announcing that the principal caught them
	mov	 edx, OFFSET scenePrompt30
	call WriteString

	; display message explaining ENDING FIVE 
	mov	 edx, OFFSET endingFive
	call WriteString
	call endGame

ret
sceneThirty endp
;--------------------------end of sceneThirty------------------------------

;-----------------------------sceneThirtyOne----------------------------------
; this procedure allows the user to navigate the second fork in the hallway while being chased

sceneThirtyOne proc

	call Crlf

	; display message announcing the second fork in the road
	mov	 edx, OFFSET sceneIntro31
	call WriteString

	; display prompt with two different directions the user can take
	mov	 edx, OFFSET scenePrompt31
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je Right31
		jg Left31

Right31:
	call sceneThirtyTwo
	jmp endSceneThirtyOne

Left31:
	call sceneThirty
	jmp endSceneThirtyOne

endSceneThirtyOne:

ret
sceneThirtyOne endp
;--------------------------end of sceneThirtyOne------------------------------

;-----------------------------sceneThirtyTwo----------------------------------
; this procedure allows the user to navigate the last fork in the hallway while being chased

sceneThirtyTwo proc

	call Crlf

	; display message announcing the third fork in the road
	mov	 edx, OFFSET sceneIntro32
	call WriteString

	; display prompt with two different directions the user can take
	mov	 edx, OFFSET scenePrompt32
	call WriteString

	; process user's choice and send them to the appropriate scene
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je Right32
		jg Left32

Right32:
	call sceneThirty
	jmp endSceneThirtyTwo

Left32:
	call sceneThirtyThree
	jmp endSceneThirtyTwo

endSceneThirtyTwo:

ret
sceneThirtyTwo endp
;--------------------------end of sceneThirtyTwo------------------------------

;-----------------------------sceneThirtyThree----------------------------------
; this procedure informs the user that they have reached ENDING SIX

sceneThirtyThree proc

	call Crlf

	; display message announcing that the user has escaped from school
	mov	 edx, OFFSET sceneIntro33
	call WriteString

	; display message announcing that the principal lost his breath
	mov	 edx, OFFSET scenePrompt33
	call WriteString

	; display message explaining ENDING SIX 
	mov	 edx, OFFSET endingSix
	call WriteString
	call endGame

ret
sceneThirtyThree endp
;--------------------------end of sceneThirtyThree------------------------------

;-----------------------------endGame----------------------------------
; this procedure informs the user that they have finished the game

endGame proc

	call Crlf

	; display message announcing that the user has finished the game
	mov	 edx, OFFSET gameOverMessage
	call WriteString

ret
endGame endp
;--------------------------end of endGame------------------------------


main PROC
	call Clrscr

	; display welcome message introducing the game
	mov	edx, OFFSET welcomeMessage
	call WriteString

	; display welcome message explaining the game
	mov	edx, OFFSET introMessage1
	call WriteString
	mov	edx, OFFSET introMessage2
	call WriteString
	mov	edx, OFFSET introMessage3
	call WriteString

	; ask user if they are ready to begin the game
	mov	edx, OFFSET readyPrompt
	call WriteString

	; collect and respond to user input
	call ReadInt
	mov choice, eax
	cmp choice, 1
		je StartGame
		jmp ComeBack

StartGame:
	call sceneOne
	jmp endMain

ComeBack:
	mov	edx, OFFSET restartMessage
	call WriteString
	jmp endMain

endMain:

	call Crlf

exit
main ENDP

END main