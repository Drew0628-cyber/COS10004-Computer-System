//-----------------------------------------------MAIN--------------------------------------------
game:
      BL keepGameInfo   // This will branch to the keep Game Info
      BL showGameInfo   // This will branch to the show Game Info
      BL drawMatchsticks // Draw initial matchsticks
      BL gameLoop
      HALT
//----------------------------------------------FUNCTION-----------------------------------------------
drawMatchsticks:
      PUSH {LR, R4}
      MOV R4, #0
      BL cleanScreen    // Clear the screen before drawing
continueDraw:
      BL drawonematchsticks // Draw each matchstick
      ADD R4, R4, #1
      CMP R4, R7
      BLT continueDraw
      POP {LR, R4}
      RET
drawonematchsticks:
      PUSH {LR, R0 ,R1 ,R2 ,R3 ,R4 ,R5 ,R6 ,R8}
      MOV R0, #.PixelScreen
      MOV R5, #0xfd0e35
      MOV R6, #0xfee59a
      MOV R1, #0
      MOV R8, #0
      CMP R4, #32
      BGT addline1
      BLT compare
addline1:
      ADD R1,R1, #1280
      ADD R8,R8, #32
      CMP R4, #64
      BGT addline2
      BLT compare
addline2:
      ADD R1,R1, #1280
      ADD R8,R8, #32
      CMP R4, #96
      BGT addline3
      BLT compare
addline3:
      ADD R1,R1, #1280
      ADD R8,R8, #32
      B compare
compare:
      CMP R8,R4
      BEQ startdraw
      B continueaddeight
continueaddeight:
      ADD R1,R1, #8
      ADD R8,R8, #1
      B compare
startdraw:
      ADD R2,R1, #256
      ADD R3,R2, #256
      ADD R4,R3, #256
      STR R5, [R0 + R1]
      STR R6, [R0 + R2]
      STR R6, [R0 + R3]
      STR R6, [R0 + R4]
      POP {LR, R0 ,R1 ,R2 ,R3 ,R4 ,R5 ,R6 ,R8}
      RET
// Clean the screen before drawing the pixel and clean the screen after user input "y" or "n"
cleanScreen:
      PUSH {LR, R0 ,R1 ,R5}
      MOV R0, #.PixelScreen
      MOV R5, #0xffffff
      MOV R1, #0
cleanblock:
      STR R5, [R0 , R1]
      ADD R1,R1, #8
      CMP R1, #7680
      BLT cleanblock
      POP {LR, R0, R1, R5}
      RET
gameLoop:
      PUSH {LR, R0, R8}
      MOV R0, #call_name
      BL printInfo
      MOV R8, #name
      STR R8, .WriteString
      MOV R0, #matchesInfo1
      BL printInfo
      STR R7, .WriteSignedNum
      MOV R0, #matchesInfo2
      BL printInfo
      BL drawMatchsticks // Update graphical representation
      BL userTurn
      POP {LR, R0, R8}
      B gameLoop        // Repeat the loop
userTurn:
      PUSH {LR, R0, R8}
      MOV R0, #user_turn1
      STR R0, .WriteString
      MOV R8, #name
      STR R8, .WriteString
      MOV R0, #user_turn2
      STR R0, .WriteString
      BL playerRemoveMatches
      CMP R7, #0
      BEQ draw
      CMP R7, #1
      BEQ win
      POP {LR, R0, R8}
      BL computerTurn
      CMP R7, #0
      BEQ draw
      CMP R7, #1
      BEQ lose
      B gameLoop
computerTurn:
      PUSH {LR, R8, R9}
      MOV R8, #computer_turn
      STR R8, .WriteString
computerTurnLoop:
      LDR R9, .Random
      AND R9, R9, #3
      CMP R9, #0
      BEQ computerTurnLoop
      CMP R9, R7
      BGT computerTurnLoop
      STR R9, .WriteSignedNum
      SUB R7, R7, R9
      CMP R7, #0
      BEQ draw
      POP {LR, R8, R9}
      B drawMatchsticks
      RET
playerRemoveMatches:
      PUSH {LR, R0, R5}
      MOV R0, #call_name
      BL printInfo
      MOV R5, #name
      STR R5, .WriteString
      MOV R0, #matchesInfo3
      BL printInfo
      BL getUserInputForMatches
      POP {LR, R0, R5}
      RET
getUserInputForMatches:
      LDR R3, .InputNum // User input for num
      STR R3, .WriteSignedNum 
      CMP R3, #3
      BGT invalidInputRemoveMatches
      CMP R3, #1
      BLT invalidInputRemoveMatches
      CMP R3, R7
      BGT invalidInputRemoveMatches
      SUB R7, R7, R3
      CMP R7, #0
      BEQ draw
      POP {LR, R0, R5}
      B drawMatchsticks
      RET
gameOver:
      MOV R0, #game_over
      BL printInfo
      B playAgain
      RET
win:
      PUSH {LR, R0, R8}
      MOV R0, #call_name
      BL printInfo
      MOV R8, #name
      STR R8, .WriteString
      MOV R0, #winInfo
      BL printInfo
      POP {LR, R0, R8}
      BL gameOver
      B playAgain
      RET
lose:
      PUSH {LR, R0, R8}
      MOV R0, #call_name
      BL printInfo
      MOV R8, #name
      STR R8, .WriteString
      MOV R0, #loseInfo
      BL printInfo
      POP {LR, R0, R8}
      BL gameOver
      B playAgain
      RET
draw:
      MOV R0, #drawInfo
      BL printInfo
      POP {LR, R0, R8}
      BL gameOver
      B playAgain
      RET
//Ask user wheter they want to play again
playAgain:
      PUSH {LR, R0, R1}
      MOV R0, #play_again
      BL printInfo
      MOV R0, #forString
      STR R0, .ReadString
      BL printInfo
      LDRB R0, [R1]
      CMP R0, #121      // ASCII code for "y"
      BEQ backGame
      CMP R0, #110      // ASCII code for "n"
      BNE wrongInput
      BL cleanScreen
      POP {LR, R0, R1}
      HALT
backGame:
      PUSH {LR, R0, R1}
      BL cleanScreen
      B game
wrongInput:
      PUSH {LR,R0}
      MOV R0, #wrongInput
      BL printInfo
      B playAgain
// Direct to keep user info and matchstick info
keepGameInfo:
      PUSH {LR}
      BL keepUserInfo
keepMatchstickInfoLoop:
      BL keepMatchstickInfo
      CMP R7, #5
      BLT invalidInputKeepMatches
      CMP R7, #100
      BGT invalidInputKeepMatches
      POP {LR}
      RET
invalidInputKeepMatches:
      MOV R0, #invalid_input1
      BL printInfo
      B keepMatchstickInfoLoop
// This will prompt user to input user's name 
keepUserInfo: 
      PUSH {LR, R0}
      MOV R0, #ask_name
      BL printInfo 
      MOV R6, #name
      STR R6, .ReadString
      STR R6, .WriteString
      POP {LR, R0}
      RET 
// This will prompt user to input how many matchsticks to start
keepMatchstickInfo:
      PUSH {LR, R0}
loopMatches:
      MOV R0, #ask_matches
      BL printInfo
      LDR R7, .InputNum
      STR R7, .WriteSignedNum
      POP {LR, R0}
      RET
// This is to show User and matchsticks
showGameInfo:
      PUSH {LR}
      BL showUserInfo
      BL showMatchstickInfo
      POP {LR}
      RET
// Print User info
showUserInfo:
      PUSH {LR, R0, R6}
      MOV R0, #user_label
      BL printInfo
      STR R6, .WriteString
      POP {LR, R0, R6}
      RET
// Print Matchsticks Info
showMatchstickInfo:
      PUSH {LR, R0, R7}
      MOV R0, #matchstick_label
      BL printInfo
      STR R7, .WriteSignedNum
      POP {LR, R0, R7}
      RET
// Display invalid input when <5 and >100
invalidInput1:
      MOV R0, #invalid_input1
      BL printInfo
      B keepMatchstickInfoLoop
// Display invalid input when removing matchsticks (1-3)
invalidInputRemoveMatches:
      MOV R0, #invalid_input2
      BL printInfo
      B getUserInputForMatches
// This is to display the data that are stored in R0
printInfo:
      MOV R1, R0
      STR R1, .WriteString
      RET
//------------------------------------------TEXT-------------------------------------------------
ask_name: .ASCIZ "\nPlease enter your name: "
ask_matches: .ASCIZ "\nHow many matchsticks (5-100)? "
invalid_input1: .ASCIZ "\nInvalid input. Please try another value.\n"
user_label: .ASCIZ "\nPlayer 1 is "
matchstick_label: .ASCIZ "\nMatchsticks: "
name: .BLOCK 128
//
//
call_name: .ASCIZ "\nPlayer "
matchesInfo1: .ASCIZ ", there are "
matchesInfo2: .ASCIZ " matchsticks remaining."
matchesInfo3: .ASCIZ ", how many do you want to remove (1-3)?"
game_over: .ASCIZ "\nGame Over"
user_turn1: .ASCIZ "\nIt's "
user_turn2: .ASCIZ "'s turn!!"
computer_turn: .ASCIZ "\nComputer Player's turn"
winInfo: .ASCIZ ", YOU WIN!"
loseInfo: .ASCIZ ", YOU LOSE!"
drawInfo: .ASCIZ "\nIt's a draw!"
forString: .BLOCK 128
play_again: .ASCIZ "\nPlay again (y/n) ? "
invalid_input2: .ASCIZ "\nInvalid input. Please enter a number between 1 and 3.\n"
