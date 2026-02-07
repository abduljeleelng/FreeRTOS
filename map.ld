MEMORY
{
    FLASH : ORIGIN = 0X0, LENGTH = 128K
}

SECTIONS
{
    .text : {
        *(.vectors)
        *(.text)
    } > FLASH
}