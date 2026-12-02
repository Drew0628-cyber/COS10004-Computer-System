//-----------------------------------------------MAIN--------------------------------------------
Game:
      BL keepGameInfo   //This will branch to the keep Game Info
      BL showGameInfo   //This will brach to the show Game Info
      HALT
//----------------------------------------------FUNCTION-----------------------------------------------
keepGameInfo:
      PUSH {LR}
      BL keepUserInfo
      BL keepMatchstickInfo
      POP {LR}
      RET
// In this function, It will prompt user to input user's name and temporarily instead of 
// directly change the data from the register
keepUserInfo: 
      PUSH {LR, R0}
      MOV R0, #ask_name
      BL printInfo 
      MOV R6, #name
      STR R6, .ReadString
      STR R6, .WriteString
      POP {LR, R0}
      RET 
enterAgain:
      MOV R0, #invalid_input
      BL printInfo
// This will prompt user to input how many matchsticks to start
keepMatchstickInfo:
      PUSH {LR, R0}
      MOV R0, #ask_matches
      BL printInfo
      LDR R7, .InputNum
      STR R7, .WriteSignedNum
      CMP R7, #5
      BLT enterAgain
      CMP R7, #100
      BGT enterAgain
      POP {LR, R0}
      RET
// This is to display the data that are store in R0
printInfo:
      MOV R1, R0
      STR R1, .WriteString
      RET
//This is to show User and matchsticks
showGameInfo:
      PUSH {LR}
      BL showUserInfo
      BL showMatchstickInfo
      RET
showUserInfo:
      PUSH {LR, R0, R6}
      MOV R0, #user_label
      BL printInfo
      STR R6, .WriteString
      POP {LR, R0, R6}
      RET
showMatchstickInfo:
      PUSH {LR, R0, R7}
      MOV R0, #matchstick_label
      BL printInfo
      STR R7, .WriteSignedNum
      POP {LR, R0, R7}
      RET
//------------------------------------------TEXT-------------------------------------------------
ask_name: .ASCIZ "Please enter your name: "
ask_matches: .ASCIZ "\nHow many matchsticks (5-100)? "
invalid_input: .ASCIZ "\nInvalid input. Please try other value.\n "
user_label: .ASCIZ "\nPlayer 1 is "
matchstick_label: .ASCIZ "\nMatchsticks: "
newline: .ASCIZ "\n"
name: .WriteString
