

; ------------------------------------------------------------
; Author: Parash Thapa
; Partner: None
; 
; Description:
;   This program simulates a lottery generator. It asks the user
;   for: 
;       - starting value
;       - ending value
;       - number of iterations
;   Then it generates random numbers between the range and
;   displays each lottery number.  
;   The screen color is changed using Irvine32 functions.
; ------------------------------------------------------------

INCLUDE Irvine32.inc

.data
; ---- Prompts ----
msgStart      BYTE "Enter the STARTING value: ", 0
msgEnd        BYTE "Enter the ENDING value: ", 0
msgCount      BYTE "How many lottery numbers to generate? ", 0
msgResult     BYTE "Lottery Number: ", 0

; ---- Storage ----
startValue    DWORD ?
endValue      DWORD ?
loopCount     DWORD ?
currentNum    DWORD ?

.code
main PROC

    ; ------------------------------------------------------------
    ; CHANGE SCREEN COLOR
    ; ------------------------------------------------------------
    ; Example: Blue background (1), bright white text (15)
    mov eax, (1 * 16) + 15      ; background * 16 + textColor
    call SetTextColor

    ; ------------------------------------------------------------
    ; GET USER INPUTS
    ; ------------------------------------------------------------

    ; Starting value
    mov edx, OFFSET msgStart
    call WriteString
    call ReadInt
    mov startValue, eax

    ; Ending value
    mov edx, OFFSET msgEnd
    call WriteString
    call ReadInt
    mov endValue, eax

    ; Loop count
    mov edx, OFFSET msgCount
    call WriteString
    call ReadInt
    mov loopCount, eax

    call Crlf


    ; ------------------------------------------------------------
    ; RANDOM GENERATION LOOP
    ; ------------------------------------------------------------

    mov ecx, loopCount       ; ECX = counter

generateLoop:
    
    ; randomRange(end - start + 1)
    mov eax, endValue
    sub eax, startValue
    add eax, 1
    call RandomRange   ; result in EAX (0 → range-1)

    ; shift to actual range → + startValue
    add eax, startValue
    mov currentNum, eax

    ; print result
    mov edx, OFFSET msgResult
    call WriteString

    mov eax, currentNum
    call WriteInt
    call Crlf

    loop generateLoop

    exit
main ENDP
END main
