//-----------------------------------------------MAIN--------------------------------------------
Game:
      BL keepGameInfo   //This will branch to the keep Game Info
      BL showGameInfo   //This will brach to the show Game Info
      BL gameLoop
      BL playerRemoveMatches
      HALT
//----------------------------------------------FUNCTION-----------------------------------------------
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
      POP {LR ,R0, R8}
playerRemoveMatches:
      PUSH {LR, R0, R5}
      MOV R0, #call_name
      BL printInfo
      MOV R5, #name
      STR R5, .WriteString
      MOV R0, #matchesInfo3
      BL printInfo
      LDR R3, .InputNum // User input for num
      STR R3, .WriteSignedNum 
      CMP R3, #3
      BGT invalidInput1
      CMP R3, #1
      BLT invalidInput1
      CMP R3, R7
      BGT invalidInput1
      SUB R7, R7, R3
      CMP R7, #0
      BEQ gameOver
      BNE gameLoop
      BNE playerRemoveMatches
gameOver:
      MOV R0, #game_over
      BL printInfo
      RET
// Direct to keep user info and matchstick info
keepGameInfo:
      PUSH {LR}
      BL keepUserInfo
      BL keepMatchstickInfo
      POP {LR}
      RET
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
      MOV R0, #ask_matches
      BL printInfo
      LDR R7, .InputNum
      STR R7, .WriteSignedNum
      CMP R7, #5
      BLT invalidInput1
      CMP R7, #100
      BGT invalidInput1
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
      MOV R8, #invalid_input1
      BL printInfo
// This is to display the data that are store in R0
printInfo:
      MOV R1, R0
      STR R1, .WriteString
      RET
//------------------------------------------TEXT-------------------------------------------------
ask_name: .ASCIZ "Please enter your name: "
ask_matches: .ASCIZ "\nHow many matchsticks (5-100)? "
invalid_input1: .ASCIZ "\nInvalid input. Please try other value.\n "
user_label: .ASCIZ "\nPlayer 1 is "
matchstick_label: .ASCIZ "\nMatchsticks: "
name: .BLOCK 123
//
//
call_name: .ASCIZ "\nPlayer "
matchesInfo1: .ASCIZ ", there are "
matchesInfo2: .ASCIZ "matchsticks remaining."
matchesInfo3: .ASCIZ ", how many do you want to remove (1-3)?"
game_over: .ASCIZ "\nGame Over"
