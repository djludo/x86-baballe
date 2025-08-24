.386

; ----------------------------------------------------

STACKSEG SEGMENT PARA STACK 'STACK' USE16 

         DW 512 DUP (?)            

STACKSEG ENDS                      

; ----------------------------------------------------

DATA SEGMENT PARA 'DATA' USE16 

Int8_ofs DW ?
Int8_seg DW ?

Int9_ofs DW ?
Int9_seg DW ?

Keypressed DB 0

Touches               DB 0           ; 0
        Touche_Echap  DB 0           ; 1
                      DB 12 DUP (0)  ; 2-13
        Touche_Back   DB 0           ; 14
                      DB 0           ; 15
        Touche_A      DB 0           ; 16
        Touche_Z      DB 0           ; 17
        Touche_E      DB 0           ; 18
        Touche_R      DB 0           ; 19
        Touche_T      DB 0           ; 20
        Touche_Y      DB 0           ; 21
        Touche_U      DB 0           ; 22
        Touche_I      DB 0           ; 23
        Touche_O      DB 0           ; 24
        Touche_P      DB 0           ; 25
                      DB 2 DUP (0)   ; 26-27
        Touche_Entree DB 0           ; 28
                      DB 0           ; 29
        Touche_Q      DB 0           ; 30
        Touche_S      DB 0           ; 31
        Touche_D      DB 0           ; 32
        Touche_F      DB 0           ; 33
        Touche_G      DB 0           ; 34
        Touche_H      DB 0           ; 35
        Touche_J      DB 0           ; 36
        Touche_K      DB 0           ; 37
        Touche_L      DB 0           ; 38
        Touche_M      DB 0           ; 39
                      DB 4 DUP (0)   ; 40-43
        Touche_W      DB 0           ; 44
        Touche_X      DB 0           ; 45
        Touche_C      DB 0           ; 46
        Touche_V      DB 0           ; 47
        Touche_B      DB 0           ; 48
        Touche_N      DB 0           ; 49
                      DB 7 DUP (0)   ; 50-56
        Touche_Espace DB 0           ; 57
                      DB 0           ; 58
        Touche_F1     DB 0           ; 59
        Touche_F2     DB 0           ; 60
        Touche_F3     DB 0           ; 61
        Touche_F4     DB 0           ; 62
        Touche_F5     DB 0           ; 63
        Touche_F6     DB 0           ; 64
        Touche_F7     DB 0           ; 65
        Touche_F8     DB 0           ; 66
        Touche_F9     DB 0           ; 67
        Touche_F10    DB 0           ; 68
                      DB 3 DUP (0)   ;
        Touche_Haut   DB 0           ; 72
                      DB 0           ; 73
        Touche_Moins  DB 0           ;74
        Touche_Gauche DB 0           ;75
                      DB 0           ;76
        Touche_Droite DB 0           ;77
        Touche_Plus   DB 0           ;78
                      DB 0           ;79
        Touche_Bas    DB 0           ;80
                      DB 175 DUP (0) ;81-255

Coul DB ?
Rouge DB ?
Vert DB ?
Bleu DB ?

X1 DW ?
X2 DW ?
Y1 DW ?
Y2 DW ?

X3 DW ?
Y3 DW ?
X4 DW ?
Y4 DW ?

CircleX DW ?
CircleY DW ?
CircleR DW ?

CircuitLength DW ?

Currz DW ?
Mappz DW ?
Matr DB ?
Larg DW ?
NbMap DW 0
XX1 DW ?
XX2 DW ?

BalleX DW 320
BalleY DW 0
BalleZ DD 0
Jump DB 0
PosJmp DB 0

Timing DW 0
Anim DB 0

Lost DB 0
Perdu DB 0
Gagne DB 0

OfsSound DW 0
LengthSound DW 0
StateSound DB 0
WaveFileName DW ?

NumberStage DB 0
Fichier_Circuit DB "LEVEL1.CMP" , 0
Fichier_Mapping DB "MAP1.PCX" , 0

Fichier_Start DB "OPTIONS.PCX" , 0
Fichier_Gagne DB "WON.PCX" , 0
Fichier_Perdu DB "GAMEOVER.PCX" , 0
Fichier_Best DB "FINALWON.PCX" , 0
FileName DW ?
SegFichier DW ?
LengthFile DW ?

Crzcl: DW 11120 , 5520 , 3653 , 2720 , 2160 , 1786 , 1520 , 1320 , 1164 , 1040
       DW   938 ,  853 ,  781 ,  720 ,  666 ,  620 ,  578 ,  542 ,  509 ,  480
       DW   453 ,  429 ,  406 ,  386 ,  368 ,  350 ,  334 ,  320 ,  306 ,  293
       DW   281 ,  270 ,  259 ,  249 ,  240 ,  231 ,  222 ,  214 ,  207 ,  200
       DW   193 ,  186 ,  180 ,  174 ,  168 ,  163 ,  158 ,  153 ,  148 ,  144
       DW   139 ,  135 ,  131 ,  127 ,  123 ,  120 ,  116 ,  113 ,  109 ,  106
       DW   103 ,  100 ,   97 ,   95 ,   92 ,   89 ,   87 ,   84 ,   82 ,   80
       DW    77 ,   75 ,   73 ,   71 ,   69 ,   67 ,   65 ,   63 ,   61 ,   60
       DW    58 ,   56 ,   54 ,   53 ,   51 ,   50 ,   48 ,   47 ,   45 ,   44
       DW    43 ,   41 ,   40 ,   39 ,   37 ,   36 ,   35 ,   34 ,   33 ,   32
       DW    30 ,   29 ,   28 ,   27 ,   26 ,   25 ,   24 ,   23 ,   22 ,   21
       DW    20 ,   20 ,   19 ,   18 ,   17 ,   16 ,   15 ,   14 ,   14 ,   13
       DW    12 ,   11 ,   11 ,   10 ,    9 ,    8 ,    8 ,    7 ,    6 ,    6
       DW     5 ,    4 ,    4 ,    3 ,    2 ,    2 ,    1 ,    1 ,    0

Lgcl:   DW    4 ,   9 ,  13 ,  18 ,  22 ,  27 ,  32 ,  36 ,  41 ,  45
        DW   50 ,  54 ,  59 ,  64 ,  68 ,  73 ,  77 ,  82 ,  86 ,  91
        DW   95 , 100 , 105 , 109 , 114 , 118 , 123 , 128 , 132 , 137
        DW  141 , 146 , 150 , 155 , 160 , 164 , 169 , 173 , 178 , 182
        DW  187 , 191 , 196 , 201 , 205 , 210 , 214 , 219 , 224 , 228
        DW  233 , 237 , 242 , 246 , 251 , 256 , 260 , 265 , 269 , 274
        DW  278 , 283 , 287 , 292 , 297 , 301 , 306 , 310 , 315 , 320
        DW  324 , 329 , 333 , 338 , 342 , 347 , 352 , 356 , 361 , 365
        DW  370 , 374 , 379 , 384 , 388 , 393 , 397 , 402 , 406 , 411
        DW  415 , 420 , 425 , 429 , 434 , 438 , 443 , 448 , 452 , 457
        DW  461 , 466 , 470 , 475 , 480 , 484 , 489 , 493 , 498 , 502
        DW  507 , 512 , 516 , 521 , 525 , 530 , 534 , 539 , 543 , 548
        DW  553 , 557 , 562 , 566 , 571 , 575 , 580 , 585 , 589 , 594
        DW  598 , 603 , 607 , 612 , 617 , 621 , 626 , 630 , 635

DATA ENDS

; ----------------------------------------------------

DATA2 SEGMENT PARA 'DATA' USE16

DB 64000 DUP (?)

DATA2 ENDS

; ----------------------------------------------------

IMAGE SEGMENT PARA 'DATA' USE16

DB 64000 DUP (?)

IMAGE ENDS

; ----------------------------------------------------

MAPPING SEGMENT PARA 'DATA' USE16

DB 64000 DUP (?)

MAPPING ENDS

; ----------------------------------------------------

CIRCUIT SEGMENT PARA 'DATA' USE16

DB 5120 DUP (?)

CIRCUIT ENDS

; ----------------------------------------------------

DIGIT SEGMENT PARA 'DATA' USE16

DB 22000 DUP (?)

DIGIT ENDS

; ----------------------------------------------------

CODE SEGMENT PARA 'CODE' USE16 
     ASSUME CS:CODE, GS:DATA

; ----------------------------------------------------

Recv_DSP PROC NEAR

MOV DX, 022EH
HJKFHJKHJK:
IN AL, DX
OR AL, 128
JZ HJKFHJKHJK
MOV DX, 022AH
IN AL, DX

RET
Recv_DSP ENDP

; ----------------------------------------------------

Send_DSP PROC NEAR

PUSH AX
MOV DX, 22CH
BCWAITDSP:
IN AL, DX
AND AL, 128
JNZ BCWAITDSP
POP AX
OUT DX, AL

RET
Send_DSP ENDP

; ----------------------------------------------------

Gere_Digit PROC NEAR

CMP StateSound, 1
JNE GHJFDKHJFGDHJKDFGKJ

INC OfsSound
MOV AX, OfsSound
CMP AX, LengthSound
JB FTYHJGBHJ
MOV StateSound, 0
FTYHJGBHJ:

MOV SI, AX
MOV AX, DIGIT
MOV DS, AX
LODSB

PUSH AX
MOV AL, 010h
CALL Send_DSP
POP AX
CALL Send_DSP

GHJFDKHJFGDHJKDFGKJ:

RET
Gere_Digit ENDP

; ----------------------------------------------------

Init_Interupt1 proc near

CLI

MOV AX , 03508H
INT 021H
MOV [ Int8_ofs ] , BX
MOV [ Int8_seg ] , ES
MOV AX , CODE
MOV DS , AX
MOV DX , OFFSET Gere_Inter
MOV AX , 02508h
INT 021H

MOV AL , 00110110b ; RŠgle une
MOV DX , 043H      ;
OUT DX , AL        ; fr‚quence
MOV DX , 040H      ;
MOV AL , 108       ; de 11KHz
OUT DX , AL        ;
XOR AL , AL        ;
OUT DX , AL        ;

STI

RET
Init_Interupt1 endp

; -----------------------------------------------------------------

Restore_Interupt1 proc near

CLI

MOV DX , [ Int8_ofs ]
MOV DS , [ Int8_seg ]
MOV AX , 02508H
INT 021H 

STI

RET
Restore_Interupt1 endp

; -----------------------------------------------------------------

Init_Interupt2 proc near

CLI
MOV AX , 03509H
INT 021H
MOV [ Int9_ofs ] , BX
MOV [ Int9_seg ] , ES
MOV AX , CODE
MOV DS , AX
MOV DX , OFFSET Gere_Touches
MOV AX , 02509h
INT 021H
STI

RET
Init_Interupt2 endp

; -----------------------------------------------------------------

Restore_Interupt2 proc near

CLI
MOV DX , [ Int9_ofs ]
MOV DS , [ Int9_seg ]
MOV AX , 02509H
INT 021H 
STI

RET
Restore_Interupt2 endp

; -----------------------------------------------------------------

Gere_Inter PROC FAR

CLI

PUSHA
PUSH EAX EBX ECX EDX DS

INC Timing
MOV AX, Timing
CMP AX, 256
JB Not60e
MOV Timing, 0
CALL Gere_Deplacements
Not60e:

POP DS EDX ECX EBX EAX
POPA

PUSH AX DX
MOV DX , 020H
MOV AX , DX
OUT DX , AX
POP DX AX

STI

IRET
Gere_Inter ENDP

; -----------------------------------------------------------------

Gere_Touches PROC FAR

CLI

PUSHA
PUSH EAX EBX ECX EDX

MOV AX , DATA
MOV GS , AX

IN AL , 60H
CMP AL , 0
JE PASTOUCHE

CMP AL , 80H
JA CODE_RELEASE

; CODES MAKE

 MOV KeyPressed, 1

 MOV SI , OFFSET Touches
 XOR AH , AH
 ADD SI , AX
 MOV BYTE PTR GS:[SI] , 1
 JMP SHORT PASTOUCHE

; CODES RELEASE 

 CODE_RELEASE:
 SUB AL , 80H
 MOV SI , OFFSET Touches
 XOR AH , AH
 ADD SI , AX
 MOV BYTE PTR GS:[SI] , 0

PASTOUCHE:

POP EDX ECX EBX EAX
POPA

PUSH AX DX
MOV AX , 020H
MOV DX , AX
OUT DX , AX
POP DX AX

STI

IRET
Gere_Touches ENDP

; -----------------------------------------------------------------

Charge_Fichier PROC NEAR

MOV AX , DATA
MOV DS , AX
MOV DX , FileName
MOV AH , 03DH            ; Ouvre le fichier
MOV AL , 144
INT 021H
MOV BX , AX             ; Met le handle dans bx
PUSH BX                 ; Sauve HANDLE
MOV AX , Segfichier     ; DS:DX = Zone m‚moire
MOV DS , AX             ; de l'image
XOR DX , DX             ; 
MOV CX , 64000          ; Nombre d'octet … lire = 64000 au maximum
MOV AH , 03FH           ; Fonction
INT 021H                ;  lecture
MOV LengthFile, AX      ;
POP BX                  ; R‚cupŠre HANDLE
MOV AH , 03EH           ; Ferme le
INT 021H                ; fichier

RET
Charge_Fichier ENDP

; ----------------------------------------------------

Init320200 PROC NEAR

MOV AX , 13H
INT 10H

RET
Init320200 ENDP

; ----------------------------------------------------

UnpackData2Scr PROC NEAR

MOV AX , DATA2
MOV FS , AX
XOR DI , DI        ; ES : DI = ECRAN ( VIRTUELLE ? )
MOV SI , 128       ; FS : SI = DONNEES COMPACTES

XOR CH , CH        ; CX = NOMBRE 8 BITS
MOV CL , CH

ENCORE2:
MOV AX , FS:[SI]
CMP AL , 0C0H
JA PUTPIXS2

STOSB
INC SI

MOV AL , AH
CMP AL , 0C0H
JA PUTPIXS22

STOSB
INC SI

MOV AX , FS:[SI]
CMP AL , 0C0H
JA PUTPIXS2

STOSB
INC SI

MOV AL , AH
CMP AL , 0C0H
JA PUTPIXS22

STOSB
INC SI
JMP SHORT ENCORE2

PUTPIXS2:
SUB AL , 0C0H
MOV CL , AL
INC SI
MOV AL , AH
REP STOSB
INC SI
CMP DI , 64000
JB ENCORE2
JMP SHORT FINUNP2

PUTPIXS22:
SUB AL , 0C0H
MOV CL , AL
INC SI
MOV AL , FS:[SI]
REP STOSB
INC SI
CMP DI , 64000
JB ENCORE2

FINUNP2:

RET
UnpackData2Scr ENDP

; ----------------------------------------------------

GetPalData2 PROC NEAR

MOV AX , DATA2
MOV DS , AX
MOV SI , 128
XOR DX , DX
MOV AH , DH
ENCOPAL:
LODSB
CMP AL , 0C0H
JA PPIXS
INC DX
CMP DX , 64000
JB ENCOPAL
PPIXS:
SUB AL , 0C0H
ADD DX , AX
INC SI
CMP DX , 64000
JB ENCOPAL
INC SI
MOV CL , 0
BCINPAL:
MOV DX , 03C8h
MOV AL , CL
OUT DX , AL
MOV DX , 03C9h
LODSB
SHR AL , 2
OUT DX , AL
LODSB
SHR AL , 2
OUT DX , AL
LODSB
SHR AL , 2
OUT DX , AL
INC CL
JNZ BCINPAL

RET
GetPalData2 ENDP

; ---------------------------------------------------------------------

Charge_Pcx proc near

MOV AX, SegFichier
PUSH AX

MOV AX , DATA2          
MOV SegFichier , AX
CALL Charge_Fichier
CALL GetPalData2

POP AX
MOV ES, AX
CALL UnpackData2Scr

RET
Charge_Pcx endp

; ---------------------------------------------------------------------

Circle PROC NEAR

MOV AX , CircleY
MOV Y1 , AX
MOV BX , AX
SHL AX , 2
ADD AX , BX
SHL AX , 6
MOV BX , CircleX
SUB BX , CircleR
INC BX
MOV X1 , BX
ADD AX , BX
MOV DI , AX

CMP CircleR , 1
JA BonRayon

MOV AL , Coul
STOSB
RET

BonRayon:

MOV CX , CircleR
DEC CX
BCCERCLE:
PUSH CX
MOV CX , CircleX
SUB CX , X1
SHL CX , 1
INC CX
MOV AL , Coul
PUSH DI
REP STOSB
POP DI

PUSH DI
MOV AX , CircleY
SUB AX , Y1
SHL AX , 1
MOV BX , 320
MUL BX
ADD DI , AX
MOV CX , CircleX
SUB CX , X1
SHL CX , 1
INC CX
MOV AL , Coul
REP STOSB
POP DI

SUB DI , 320
DEC Y1
ChgLCirc:
MOV AX , CircleX
SUB AX , X1
INC AX
MUL AX
MOV BX , AX
MOV AX , CircleY
SUB AX , Y1
INC AX
MUL AX
ADD BX , AX
MOV AX , CircleR
MUL AX
CMP BX , AX
JBE KLJJKLLJKLK
INC X1
INC DI
JMP ChgLCirc
KLJJKLLJKLK:
POP CX      
LOOP BCCERCLE

RET
Circle ENDP

; ---------------------------------------------------------------------

Line_horizontal PROC NEAR ; Apelle Line_Horizontal dans ES

MOV AX , X1
CMP AX , X2
JNL LRET

OR AX , AX
JNS X1G
XOR AX , AX
X1G:
CMP AX , 319
JA LRET

MOV BX , X2
OR BX , BX
JS LRET
CMP BX , 320
JB X2G
MOV BX , 319
X2G:

CMP AX , BX
JE LRET

CMP Y1 , 199
JA LRET

MOV X1 , AX
MOV X2 , BX
JMP SHORT Line_Horizontalv

LRET:

RET
Line_Horizontal ENDP

; ---------------------------------------------------------------------

Line_Horizontalv PROC NEAR      ; Ligne dans le Segment ES

MOV BX , Y1
MOV AX , BX
SHL AX , 6
ADD AH , BL
ADD AX , X1
MOV DI , AX
MOV CX , X2
SUB CX , X1
INC CX
MOV AL , Coul
PUSH CX
SHR CX , 2
JZ GFGF
MOV AH , AL
MOV BX , AX
SHL EAX , 16
MOV AX , BX
REP STOSD
GFGF:
POP CX
AND CX , 3
JZ FDFF
REP STOSB
FDFF:

RET
Line_Horizontalv ENDP

; ---------------------------------------------------------------------

Sprite PROC NEAR ; de X2,Y2,X3,Y3 => X1,Y1
                 ; DS -> ES

MOV AX , Y1
MOV BH , AL
XOR BL , BL
SHL AX , 6
ADD AX , BX
ADD AX , X1
MOV DI , AX

MOV AX , Y2
MOV BH , AL
XOR BL , BL
SHL AX , 6
ADD AX , BX
ADD AX , X2
MOV SI , AX

MOV CX, Y3
SUB CX, Y2
INC CX
BCSpr:
PUSH CX
MOV CX, X3
SUB CX, X2
INC CX
PUSH DI SI
BC1AE:
LODSB
CMP AL, 255
JE HKJKHJ
MOV ES:[DI], AL
HKJKHJ:
INC DI
LOOP BC1AE
POP SI DI
ADD DI, 320
ADD SI, 320
POP CX
LOOP BCSpr

RET
Sprite ENDP

; ---------------------------------------------------------------------

MappingHDecor PROC NEAR ; de X3->X4,Y2 ==> X1->X2,Y1
                        ; DS -> ES
MOV AX , Y1
CMP AX , 200
JB NATRET

ATRET:
RET
NATRET:

; Correction de X2
MOV AX , X2
CMP AX , 32768
JA ATRET
CMP AX , 320
JB X2GDAT
SUB AX , 319
MOV BX , X4
SUB BX , X3
INC BX
MUL BX
MOV BX , X2
SUB BX , X1
INC BX
DIV BX
SUB X4 , AX
MOV X2 , 319
X2GDAT:

; Correction de X1
MOV AX , X1
CMP AX , 32768
JB X1NONEG
NEG AX
MOV BX , X4
SUB BX , X3
INC BX
MUL BX
MOV BX , X2
SUB BX , X1
INC BX
DIV BX
ADD X3 , AX
MOV X1 , 0
JMP SHORT MappingHNT

X1NONEG:
CMP AX , 319
JA ATRET

MappinghNT:

MOV AX , X4
SUB AX , X3
INC AX
MOV BX , X2
SUB BX , X1
INC BX
CMP AX , BX
JA MappingHD

JMP MappingHU

MappingHD:

XOR DX , DX
DIV BX
DEC AX
JZ TailleMaphM
MOV BP , AX
XOR AX , AX
DIV BX
MOV DX , AX

MOV AX , Y1
MOV BH , AL
XOR BL , BL
SHL AX , 6
ADD AX , BX
ADD AX , X1
MOV DI , AX

MOV AX , Y2
MOV BH , AL
XOR BL , BL
SHL AX , 6
ADD AX , BX
ADD AX , X3
MOV SI , AX

MOV CX , X2
SUB CX , X1
INC CX

XOR BX , BX

LabMapH:
MOVSB
DEC CX
JZ ENDMAPH
ADD SI , BP
ADD BX , DX
JNC LabMapH
INC SI
JMP SHORT LabMapH
ENDMAPH:

RET

TailleMaphM:

XOR AX , AX
DIV BX
MOV DX , AX

MOV CX , BX

MOV AX , Y1
MOV BH , AL
XOR BL , BL
SHL AX , 6
ADD AX , BX
ADD AX , X1
MOV DI , AX

MOV AX , Y2
MOV BH , AL
XOR BL , BL
SHL AX , 6
ADD AX , BX
ADD AX , X3
MOV SI , AX

XOR BX , BX

LabMapH2:
MOVSB
DEC CX
JZ ENDMAPH2
ADD BX , DX
JNC LabMapH2
INC SI
JMP SHORT LabMapH2
ENDMAPH2:

RET

MappingHU:

MOV DX , BX ; DX = X2 - X1
MOV CX , AX ; CX = X4 - X3
MOV BP , AX ; BP = X4 - X3
MOV BX , DX ; BX = - (X2 - X1)
NEG BX

PUSH BX

MOV AX , Y1
MOV BH , AL
XOR BL , BL
SHL AX , 6
ADD AX , BX
ADD AX , X1
MOV DI , AX

MOV AX , Y2
MOV BH , AL
XOR BL , BL
SHL AX , 6
ADD AX , BX
ADD AX , X3
MOV SI , AX

POP BX

LabMapH1U:
LODSB
LabMapH2U:
STOSB
ADD BX , BP
JNC LabMapH2U
SUB BX , DX
LOOP LabMapH1U

RET
MappingHDecor endp

; ----------------------------------------------------

Palette PROC NEAR       ; Coul, Rouge, Vert, Bleu ont les valeurs

MOV DX , 03C8h
MOV AL , Coul
OUT DX , AL
MOV DX , 03C9h
MOV AL , Rouge
OUT DX , AL
MOV AL , Vert
OUT DX , AL
MOV AL , Bleu
OUT DX , AL

RET
Palette ENDP

; ----------------------------------------------------

Affiche_Balle PROC NEAR

CMP Lost, 39
JBE RSEYHGJK
RET
RSEYHGJK:

MOV AL, Anim
SHR AL, 2
XOR AH, AH
MOV BX, 42
MUL BX
INC AX
MOV X2, AX
ADD AX, 40
MOV X3, AX
MOV Y2, 82
MOV Y3, 180

MOV X1, 140
MOV AX, 101
SUB AX, BalleY
MOV Y1, AX

MOV AL, Lost
XOR AH, AH
MUL AX
SHR AX, 4
ADD Y1, AX
SUB Y3, AX
CALL Sprite

RET
Affiche_Balle ENDP

; ----------------------------------------------------

Affiche PROC NEAR

MOV AX, CIRCUIT
MOV FS, AX

MOV AX, MAPPING
MOV DS, AX

MOV AX , IMAGE
MOV ES , AX

CMP Perdu, 1
JNE YJoue1
CALL Affiche_Balle
YJoue1:

MOV Y1, 199
BoucleYscreen:

MOV AX, Y1
SUB AX, 61
SHL AX, 1
MOV BX, AX
ADD AX, OFFSET CrzCl
ADD BX, OFFSET LgCl
MOV SI, BX
MOV DX, GS:[SI]
MOV Larg, DX
MOV SI, AX
MOV AX, GS:[SI]
MOV Currz, AX
 
AND EAX, 65535
ADD EAX, DWORD PTR BalleZ
XOR EDX, EDX
MOV EBX, 80
DIV EBX
MOV Mappz, DX
MOV BX, AX
ADD AX, 2
MOV DI, AX
MOV AL, FS:[DI]
MOV Matr, AL
MOV AX, BX
XOR DX, DX
MOV BX, 40
DIV BX
AND AX, 3
MOV BX, 80
MUL BX
MOV NbMap, AX

MOV AX, BalleX
NEG AX
MOV BX, LARG
IMUL BX
MOV BX, 640
IDIV BX
ADD AX, 160
MOV XX1, AX
ADD AX, Larg
MOV XX2, AX

CALL AffLigne

DEC Y1
CMP Y1, 62
JA BoucleYScreen

CMP Perdu, 1
JE YJoue2
CALL Affiche_Balle
YJoue2:

RET
Affiche ENDP

; ----------------------------------------------------

AffLigne PROC NEAR

MOV CX, 8
BcAfLg:
PUSH CX

MOV AL, 1
DEC CL
SHL AL, CL
AND AL, Matr
JZ ItsNot

MOV AX, Larg
MOV BX, CX
MUL BX
SHR AX, 3
ADD AX, XX1
MOV X1, AX
MOV BX, Larg
SHR BX, 3
ADD AX, BX
MOV X2, AX

MOV AX, NbMap
MOV X3, AX
ADD AX, 79
MOV X4, AX
MOV AX, Mappz
MOV Y2, AX
CALL MappingHDecor

ItsNot:

POP CX
LOOP BcAfLg

RET
AffLigne ENDP

; ----------------------------------------------------

Cls_Jeu PROC NEAR

MOV AX, IMAGE
MOV ES, AX
XOR DI, DI

MOV AL, 160
MOV DX, 32
BCClsP:
MOV AH, AL
MOV BX, AX
SHL EAX, 16
MOV AX, BX
MOV CX, 480
REP STOSD
INC AL
DEC DX
JNZ BCClsP

DEC AL
MOV BX, AX
SHL EAX, 16
MOV AX, BX
MOV CX, 640
REP STOSD

RET
Cls_Jeu ENDP

; ----------------------------------------------------

Voir_Image PROC NEAR

PUSH DS ES

MOV AX, IMAGE
MOV DS, AX
MOV AX, 0A000H
MOV ES, AX
XOR DI, DI
MOV SI, DI
MOV CX, 16000
REP MOVSD

POP ES DS

RET
Voir_Image ENDP

; ----------------------------------------------------

Gere_Deplacements PROC NEAR

CMP Perdu, 1
JE PerduDep
CMP Gagne, 1
JE PerduDep

ADD DWORD PTR BalleZ, 10

CMP Touche_haut, 1
JNE NoJump
CMP Jump, 1
JE NoJump
MOV Jump, 1
MOV PosJmp, 0
CALL Play_Wave
NoJump:

CMP Jump, 1
JNE A_Terre
INC PosJmp
CMP PosJmp, 20
JB DansLeSaut
MOV Jump, 0
MOV BalleY, 0
JMP A_Terre
DansLeSaut:
MOV AL, PosJmp
XOR AH, AH
SUB AX, 10
IMUL AX
SHR AX, 1
NEG AX
ADD AX, 50
MOV BalleY, AX
A_Terre:

CMP Touche_droite, 1
JNE NoDr
ADD BalleX, 3
NoDr:

CMP Touche_gauche, 1
JNE NoGr
SUB BalleX, 3
NoGr:

MOV EAX, DWORD PTR BalleZ
XOR EDX, EDX
MOV EBX, 80
DIV EBX
ADD AX, 2
MOV DI, AX
MOV AL, FS:[DI]
PUSH AX
MOV AX, BalleX
XOR DX, DX
MOV BX, 80
DIV BX
MOV CL, AL
MOV AL, 1
SHL AL, CL
POP BX
AND AL, BL
JNZ PasMort
CMP Jump, 1
JE PasMort
MOV Perdu, 1
MOV Lost, 0
PasMort:

INC Anim
CMP Anim, 23
JB Enanimation
MOV Anim, 0
Enanimation:

MOV AX, WORD PTR BalleZ
MOV DX, WORD PTR BalleZ+2
MOV BX, 80
DIV BX
ADD AX, 20
CMP AX, CircuitLength
JB GHUJGHKGHJ
MOV Gagne, 1
GHUJGHKGHJ:

RET

PerduDep:
INC Lost

RET
Gere_Deplacements ENDP

; ----------------------------------------------------

Init PROC NEAR

MOV AX, OFFSET Fichier_Circuit
MOV FileName, AX
MOV AX, CIRCUIT
MOV SegFichier, AX
CALL Charge_Fichier

MOV AX, OFFSET Fichier_Mapping
MOV FileName, AX
MOV AX, MAPPING
MOV SegFichier, AX
CALL Charge_Pcx

PUSH DS
MOV AX, CIRCUIT
MOV DS, AX
XOR SI, SI
LODSW
MOV CircuitLength, AX
POP DS

MOV BalleX, 320
MOV BalleY, 0
MOV BalleZ, 0
MOV Jump, 0
MOV PosJmp, 0
MOV Timing, 0
MOV Anim, 0
MOV Lost, 0
MOV Perdu, 0
MOV Gagne, 0
MOV StateSound, 0

RET
Init ENDP

; ----------------------------------------------------

Charge_Wave PROC NEAR

MOV AX, WaveFileName
MOV FileName, AX
MOV AX, DIGIT
MOV SegFichier, AX
CALL Charge_Fichier
MOV AX, LengthFile
MOV LengthSound, AX

RET
Charge_Wave ENDP

; ----------------------------------------------------

Play_Wave PROC NEAR

MOV OfsSound, 0
MOV StateSound, 1

RET
Play_Wave ENDP

; ----------------------------------------------------

Jeu PROC NEAR

CALL Init320200
CALL Init

CALL Init_Interupt1   ; INITIALISE L'INTERUPTION DU TIMER

Boucle_Jeu:
MOV AX , 0A000H
MOV ES , AX
CALL CLS_Jeu
CALL Affiche
CALL Voir_Image
CMP Gagne, 1
JE FinJeu
CMP Lost, 40
JB Boucle_Jeu

FinJeu:

MOV AX , 0A000H
MOV ES , AX
CALL CLS_Jeu
CALL Affiche
CALL Voir_Image

CALL Restore_Interupt1  ; RETABLIT LA GESTION DOS DU TIMER

RET

JEU ENDP

; ----------------------------------------------------

Init_Sb PROC NEAR

Init_Dsp:
MOV DX, 0226H
MOV AL, 1
CALL Send_DSP
MOV DX, 0226H
MOV AL, 0
CALL Send_DSP
CALL Recv_DSP
CMP AL, 0AAh
JNE Init_Dsp

MOV AL, 0D1h
CALL Send_DSP

RET
Init_Sb ENDP

; ----------------------------------------------------

Close_Sb PROC NEAR

MOV AL, 0D3h
CALL Send_DSP

RET
Close_Sb ENDP

; ----------------------------------------------------

Menu_Depart PROC NEAR

CALL Init320200
MOV AX, OFFSET Fichier_Start
MOV FileName, AX
MOV AX, 0A000H
MOV SegFichier, AX
CALL Charge_Pcx
MOV KeyPressed, 0
WaitKey:
CMP KeyPressed, 0
JE WaitKey

RET
Menu_Depart ENDP

; ----------------------------------------------------

Gagneprc PROC NEAR

MOV AX, OFFSET Fichier_Gagne
MOV FileName, AX
MOV AX, 0A000H
MOV SegFichier, AX
CALL Charge_Pcx
MOV Touche_G, 0
WaitKey2:
CMP Touche_G, 0
JE WaitKey2

INC NumberStage
INC BYTE PTR Fichier_Circuit+5
INC BYTE PTR Fichier_Mapping+3

CMP NumberStage, 9
JB PasTheFinalWinner
MOV AX, OFFSET Fichier_Best
MOV FileName, AX
MOV AX, 0A000H
MOV SegFichier, AX
CALL Charge_Pcx
MOV Touche_R, 0
WaitKey5:
CMP Touche_G, 0
JE WaitKey5
MOV Gagne, 0
MOV Perdu, 1
SUB BYTE PTR Fichier_Circuit+5, 9
SUB BYTE PTR Fichier_Mapping+3, 9
MOV NumberStage, 0

PasTheFinalWinner:

RET
Gagneprc ENDP

; ----------------------------------------------------

Perduprc PROC NEAR

ChargeGagnePerdu:
MOV AX, OFFSET Fichier_Perdu 
MOV FileName, AX
MOV AX, 0A000H
MOV SegFichier, AX
CALL Charge_Pcx

MOV Touche_Y, 0
MOV Touche_N, 0
WaitKey3:
CMP Touche_Y, 1
JE YesPerdu
CMP Touche_N, 1
JE NoPerdu
JMP WaitKey3

YesPerdu:
MOV Gagne, 1
MOV Perdu, 0
RET

NoPerdu:
MOV AL, NumberStage
SUB BYTE PTR Fichier_Circuit+5, AL
SUB BYTE PTR Fichier_Mapping+3, AL
MOV NumberStage, 0

RET
Perduprc ENDP

; ----------------------------------------------------

ImageFin PROC NEAR

CMP Gagne, 1
JE GagneFile
CMP Perdu, 1
JE PerduFile
GagneFile:
CALL Gagneprc
RET
PerduFile:
CALL Perduprc

RET
ImageFin ENDP

; ----------------------------------------------------

; -------------------- PROGRAMME --------------------

PROG proc near

MOV AX , STACKSEG
MOV SS , AX
MOV AX , DATA
MOV GS , AX
CALL Init_Interupt2   ;INITIALISE L'INTERUPTION DE GESTION DES TOUCHES

BouclePrincipale:

CMP Gagne, 1
JE NextStage
CALL Menu_Depart
CMP Touche_Echap, 1
JE FinBcPrince
NextStage:
CALL Jeu
CALL ImageFin

JMP BouclePrincipale

FinBcPrince:

CALL Restore_Interupt2  ; RETABLIT LA GESTION DOS DU CLAVIER
MOV AX , 4C00H          ; TERMINE LE PROGRAMME PAR 
INT 21H                 ; LE DOS

PROG endp

; ----------------------------------------------------

CODE ENDS
END PROG
