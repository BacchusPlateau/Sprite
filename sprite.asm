        icl 'equates.asm'
        icl 'routines.asm'

        org $2000

        .proc main
    


;======================================================
; draw pixels example
;======================================================

        jsr openGR8
        jsr clearScreen


        ; initialize sprite pointer to start of data
        lda #<shipSprite
        sta spritePtr_lo
        lda #>shipSprite
        sta spritePtr_hi

        mva #152 baseX_lo
        mva #0 baseX_hi
        mva #175 baseY

        jsr drawSprite


halt:
        jsr fightAttract
        jmp halt

        .endp

;===================================================================
; Data section
;===================================================================
        ;.local string1
        ;.byte 'HELLO FROM STRING ONE!',0
        ;.endl


        run main