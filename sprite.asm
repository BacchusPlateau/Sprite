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

        jsr drawSprite           ; draw the ship at its starting position

moveUp:
        ldx #1                  ; pause ~0.3 seconds (PAL) so the
                                ; current frame is visible to the eye
        jsr waitFrames

        jsr eraseSprite           ; clear the ship from its current spot

        dec baseY                 ; move up by one pixel

        jsr drawSprite             ; redraw the ship at the new position

        lda baseY
        cmp #0                      ; reached the top of the screen?
        bne moveUp                   ; no — keep climbing

stop:
        jsr fightAttract
        jmp stop

        .endp

;===================================================================
; Data section
;===================================================================
        ;.local string1
        ;.byte 'HELLO FROM STRING ONE!',0
        ;.endl


        run main