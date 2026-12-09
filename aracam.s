;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; ARACAM - A Rather smAll Christmas cArd Maker ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; cl65 -t none --start-addr 0x0300 -o aracam.bin aracam.s

;; remember: GETLN is $FD6A
;; input buffer is at $0200
;; string length returned in X
;; use jsr b/c it returns

.segment "CODE"         ;; program code

get_input:              ;; just a label
    jsr $FD6A           ;; call GETLN from ROM
    lda #$00            ;; load accum with 00 (end)
    sta $0200,x         ;; store null-term'd string at 0200

print:
    lda #1              ;; PR#1, printer in slot 1
    jsr $FE95           ;; select printer output
    ldx #15             ;; length of "Merry Christmas " -1 (last char index)

print_message:
    lda message,x       ;; load accum w/ message
    ora #$80            ;; we need high-bit
    jsr $FDED           ;; COUT
    dex                 ;; work backwards
    bpl print_message   ;; loop till negative

    ldx #0              ;; start at first character

print_string:
    lda $0200,x         ;; load char from input string
    beq print_done      ;; stop at $00
    jsr $FDED           ;; COUT
    inx                 ;; next character
    jmp print_string    ;; run it again

print_done:
    lda #$8D            ;; carriage return
    jsr $FDED           ;; COUT (see above)
    jsr $FE93           ;; PR#0 restore screen
    rts                 ;; bye bye

message:
    .byte " samtsirhC yrreM"