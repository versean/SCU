// sean cajigal 2026-11-18 implementation

        .syntax     unified
        .cpu        cortex-m4
        .text

// uint32_t Time2Msecs(uint32_t hour, uint32_t mins, uint32_t secs) ;

        .global     Time2Msecs
        .thumb_func

        .align
Time2Msecs:

        // R0 = hour
        // R1 = mins
        // R2 = secs

	// Implementation
        RSB R0,R0,R0,LSL 4
        LSL R0,R0,2
        ADD R1,R1,R0

        RSB R1,R1,R1,LSL 4
        LSL R1,R1,2
        ADD R2,R2,R1

        // times by 1000
        MOV R3,R2,LSL #10
        SUB R3,R3,R2,LSL #4
        SUB R0,R3,R2,LSL #3

        BX          LR                        

// void Msecs2Time(uint32_t msec, uint32_t *hour, uint32_t *mins, uint32_t *secs) ;

        .global     Msecs2Time
        .thumb_func

    .align
Msecs2Time:

        // R0 = msec
        // R1 = ptr to hour
        // R2 = ptr to mins
        // R3 = ptr to secs

        // R7 m
        // R8 s

	// Implementation
        //LDR R6,[R1]
        //LDR R7,[R2]
        //LDR R8,[R3]

        PUSH {R4-R8}

        LDR   R4,=274877907 // magic
        UMULL R5,R4,R4,R0 // discard, magic, magic, input
        LSRS  R8,R4,6 // output, magic
        // R8 = s

        LDR   R4,=2443359173
        UMULL R5,R4,R4,R8
        LSRS  R6,R4,11
        // R6 = h

        LDR R4,=3600
        MLS R8,R4,R6,R8
        // R8 = s
        
        LDR R4,=2290649225
        UMULL R5,R4,R4,R8
        LSRS R7,R4,5

        LDR R4,=60
        MLS R8,R4,R7,R8

        STR R6,[R1]
        STR R7,[R2]
        STR R8,[R3]

        POP {R4-R8}
	BX LR

        .end

 





















