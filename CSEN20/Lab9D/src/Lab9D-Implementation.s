// Sean Cajigal 2026-12-01 Lab9D Implementation

        .syntax     unified
        .cpu        cortex-m4
        .text

        .global     QuickTwoSum
        .thumb_func
        .align

QuickTwoSum:
        VADD.F32 S2,S0,S1
        VSUB.F32 S3,S2,S0
        VSUB.F32 S1,S1,S3
        VMOV.F32 S0,S2
        BX LR

        .global     TwoSum
        .thumb_func
        .align

TwoSum:
        VADD.F32 S2,S0,S1
        VSUB.F32 S3,S2,S0
        VSUB.F32 S4,S2,S3
        VSUB.F32 S5,S0,S4
        VSUB.F32 S6,S1,S3
        VADD.F32 S1,S5,S6
        VMOV.F32 S0,S2
        BX LR

        .global     Split
        .thumb_func
        .align

Split:
        LDR R12,=4097
        VMOV.F32 S1,R12
        VMUL.F32 S1,S1,S0
        VSUB.F32 S2,S1,S0
        VSUB.F32 S3,S1,S2
        VSUB.F32 S1,S0,S3
        VMOV.F32 S0,S3
        BX LR

        .end
