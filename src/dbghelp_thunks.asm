EXTERN ResolveDbgHelpProc : PROC
EXTERN g_dbghelpProcs : QWORD

.code

ALIGN 16
DbgHelpLazyDispatch PROC
    sub rsp, 98h
    mov [rsp + 20h], rcx
    mov [rsp + 28h], rdx
    mov [rsp + 30h], r8
    mov [rsp + 38h], r9
    mov [rsp + 40h], r10
    movaps [rsp + 50h], xmm0
    movaps [rsp + 60h], xmm1
    movaps [rsp + 70h], xmm2
    movaps [rsp + 80h], xmm3
    mov rcx, r11
    call ResolveDbgHelpProc
    movaps xmm3, [rsp + 80h]
    movaps xmm2, [rsp + 70h]
    movaps xmm1, [rsp + 60h]
    movaps xmm0, [rsp + 50h]
    mov r10, [rsp + 40h]
    mov r9,  [rsp + 38h]
    mov r8,  [rsp + 30h]
    mov rdx, [rsp + 28h]
    mov rcx, [rsp + 20h]
    add rsp, 98h
    test rax, rax
    jz null_proc
    jmp rax
null_proc:
    xor eax, eax
    ret
DbgHelpLazyDispatch ENDP

; DbgHelpCreateUserDump
DbgProxy_0 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 0]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 0
    jmp DbgHelpLazyDispatch
DbgProxy_0 ENDP

; DbgHelpCreateUserDumpW
DbgProxy_1 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 8]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 1
    jmp DbgHelpLazyDispatch
DbgProxy_1 ENDP

; EnumDirTree
DbgProxy_2 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 16]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 2
    jmp DbgHelpLazyDispatch
DbgProxy_2 ENDP

; EnumDirTreeW
DbgProxy_3 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 24]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 3
    jmp DbgHelpLazyDispatch
DbgProxy_3 ENDP

; EnumerateLoadedModules
DbgProxy_4 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 32]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 4
    jmp DbgHelpLazyDispatch
DbgProxy_4 ENDP

; EnumerateLoadedModules64
DbgProxy_5 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 40]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 5
    jmp DbgHelpLazyDispatch
DbgProxy_5 ENDP

; EnumerateLoadedModulesEx
DbgProxy_6 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 48]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 6
    jmp DbgHelpLazyDispatch
DbgProxy_6 ENDP

; EnumerateLoadedModulesExW
DbgProxy_7 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 56]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 7
    jmp DbgHelpLazyDispatch
DbgProxy_7 ENDP

; EnumerateLoadedModulesW64
DbgProxy_8 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 64]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 8
    jmp DbgHelpLazyDispatch
DbgProxy_8 ENDP

; ExtensionApiVersion
DbgProxy_9 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 72]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 9
    jmp DbgHelpLazyDispatch
DbgProxy_9 ENDP

; FindDebugInfoFile
DbgProxy_10 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 80]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 10
    jmp DbgHelpLazyDispatch
DbgProxy_10 ENDP

; FindDebugInfoFileEx
DbgProxy_11 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 88]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 11
    jmp DbgHelpLazyDispatch
DbgProxy_11 ENDP

; FindDebugInfoFileExW
DbgProxy_12 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 96]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 12
    jmp DbgHelpLazyDispatch
DbgProxy_12 ENDP

; FindExecutableImage
DbgProxy_13 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 104]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 13
    jmp DbgHelpLazyDispatch
DbgProxy_13 ENDP

; FindExecutableImageEx
DbgProxy_14 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 112]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 14
    jmp DbgHelpLazyDispatch
DbgProxy_14 ENDP

; FindExecutableImageExW
DbgProxy_15 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 120]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 15
    jmp DbgHelpLazyDispatch
DbgProxy_15 ENDP

; FindFileInPath
DbgProxy_16 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 128]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 16
    jmp DbgHelpLazyDispatch
DbgProxy_16 ENDP

; FindFileInSearchPath
DbgProxy_17 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 136]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 17
    jmp DbgHelpLazyDispatch
DbgProxy_17 ENDP

; GetSymLoadError
DbgProxy_18 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 144]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 18
    jmp DbgHelpLazyDispatch
DbgProxy_18 ENDP

; GetTimestampForLoadedLibrary
DbgProxy_19 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 152]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 19
    jmp DbgHelpLazyDispatch
DbgProxy_19 ENDP

; ImageDirectoryEntryToData
DbgProxy_20 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 160]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 20
    jmp DbgHelpLazyDispatch
DbgProxy_20 ENDP

; ImageDirectoryEntryToDataEx
DbgProxy_21 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 168]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 21
    jmp DbgHelpLazyDispatch
DbgProxy_21 ENDP

; ImageNtHeader
DbgProxy_22 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 176]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 22
    jmp DbgHelpLazyDispatch
DbgProxy_22 ENDP

; ImageRvaToSection
DbgProxy_23 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 184]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 23
    jmp DbgHelpLazyDispatch
DbgProxy_23 ENDP

; ImageRvaToVa
DbgProxy_24 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 192]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 24
    jmp DbgHelpLazyDispatch
DbgProxy_24 ENDP

; ImagehlpApiVersion
DbgProxy_25 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 200]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 25
    jmp DbgHelpLazyDispatch
DbgProxy_25 ENDP

; ImagehlpApiVersionEx
DbgProxy_26 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 208]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 26
    jmp DbgHelpLazyDispatch
DbgProxy_26 ENDP

; MakeSureDirectoryPathExists
DbgProxy_27 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 216]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 27
    jmp DbgHelpLazyDispatch
DbgProxy_27 ENDP

; MiniDumpReadDumpStream
DbgProxy_28 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 224]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 28
    jmp DbgHelpLazyDispatch
DbgProxy_28 ENDP

; MiniDumpWriteDump
DbgProxy_29 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 232]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 29
    jmp DbgHelpLazyDispatch
DbgProxy_29 ENDP

; RangeMapAddPeImageSections
DbgProxy_30 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 240]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 30
    jmp DbgHelpLazyDispatch
DbgProxy_30 ENDP

; RangeMapCreate
DbgProxy_31 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 248]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 31
    jmp DbgHelpLazyDispatch
DbgProxy_31 ENDP

; RangeMapFree
DbgProxy_32 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 256]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 32
    jmp DbgHelpLazyDispatch
DbgProxy_32 ENDP

; RangeMapRead
DbgProxy_33 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 264]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 33
    jmp DbgHelpLazyDispatch
DbgProxy_33 ENDP

; RangeMapRemove
DbgProxy_34 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 272]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 34
    jmp DbgHelpLazyDispatch
DbgProxy_34 ENDP

; RangeMapWrite
DbgProxy_35 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 280]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 35
    jmp DbgHelpLazyDispatch
DbgProxy_35 ENDP

; RemoveInvalidModuleList
DbgProxy_36 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 288]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 36
    jmp DbgHelpLazyDispatch
DbgProxy_36 ENDP

; ReportSymbolLoadSummary
DbgProxy_37 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 296]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 37
    jmp DbgHelpLazyDispatch
DbgProxy_37 ENDP

; SearchTreeForFile
DbgProxy_38 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 304]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 38
    jmp DbgHelpLazyDispatch
DbgProxy_38 ENDP

; SearchTreeForFileW
DbgProxy_39 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 312]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 39
    jmp DbgHelpLazyDispatch
DbgProxy_39 ENDP

; SetCheckUserInterruptShared
DbgProxy_40 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 320]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 40
    jmp DbgHelpLazyDispatch
DbgProxy_40 ENDP

; SetSymLoadError
DbgProxy_41 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 328]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 41
    jmp DbgHelpLazyDispatch
DbgProxy_41 ENDP

; StackWalk
DbgProxy_42 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 336]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 42
    jmp DbgHelpLazyDispatch
DbgProxy_42 ENDP

; StackWalk2
DbgProxy_43 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 344]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 43
    jmp DbgHelpLazyDispatch
DbgProxy_43 ENDP

; StackWalk64
DbgProxy_44 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 352]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 44
    jmp DbgHelpLazyDispatch
DbgProxy_44 ENDP

; StackWalkEx
DbgProxy_45 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 360]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 45
    jmp DbgHelpLazyDispatch
DbgProxy_45 ENDP

; SymAddSourceStream
DbgProxy_46 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 368]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 46
    jmp DbgHelpLazyDispatch
DbgProxy_46 ENDP

; SymAddSourceStreamA
DbgProxy_47 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 376]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 47
    jmp DbgHelpLazyDispatch
DbgProxy_47 ENDP

; SymAddSourceStreamW
DbgProxy_48 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 384]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 48
    jmp DbgHelpLazyDispatch
DbgProxy_48 ENDP

; SymAddSymbol
DbgProxy_49 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 392]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 49
    jmp DbgHelpLazyDispatch
DbgProxy_49 ENDP

; SymAddSymbolW
DbgProxy_50 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 400]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 50
    jmp DbgHelpLazyDispatch
DbgProxy_50 ENDP

; SymAddrIncludeInlineTrace
DbgProxy_51 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 408]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 51
    jmp DbgHelpLazyDispatch
DbgProxy_51 ENDP

; SymAllocDiaString
DbgProxy_52 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 416]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 52
    jmp DbgHelpLazyDispatch
DbgProxy_52 ENDP

; SymCleanup
DbgProxy_53 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 424]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 53
    jmp DbgHelpLazyDispatch
DbgProxy_53 ENDP

; SymCompareInlineTrace
DbgProxy_54 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 432]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 54
    jmp DbgHelpLazyDispatch
DbgProxy_54 ENDP

; SymDeleteSymbol
DbgProxy_55 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 440]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 55
    jmp DbgHelpLazyDispatch
DbgProxy_55 ENDP

; SymDeleteSymbolW
DbgProxy_56 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 448]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 56
    jmp DbgHelpLazyDispatch
DbgProxy_56 ENDP

; SymEnumLines
DbgProxy_57 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 456]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 57
    jmp DbgHelpLazyDispatch
DbgProxy_57 ENDP

; SymEnumLinesW
DbgProxy_58 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 464]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 58
    jmp DbgHelpLazyDispatch
DbgProxy_58 ENDP

; SymEnumProcesses
DbgProxy_59 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 472]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 59
    jmp DbgHelpLazyDispatch
DbgProxy_59 ENDP

; SymEnumSourceFileTokens
DbgProxy_60 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 480]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 60
    jmp DbgHelpLazyDispatch
DbgProxy_60 ENDP

; SymEnumSourceFiles
DbgProxy_61 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 488]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 61
    jmp DbgHelpLazyDispatch
DbgProxy_61 ENDP

; SymEnumSourceFilesW
DbgProxy_62 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 496]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 62
    jmp DbgHelpLazyDispatch
DbgProxy_62 ENDP

; SymEnumSourceLines
DbgProxy_63 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 504]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 63
    jmp DbgHelpLazyDispatch
DbgProxy_63 ENDP

; SymEnumSourceLinesW
DbgProxy_64 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 512]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 64
    jmp DbgHelpLazyDispatch
DbgProxy_64 ENDP

; SymEnumSym
DbgProxy_65 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 520]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 65
    jmp DbgHelpLazyDispatch
DbgProxy_65 ENDP

; SymEnumSymbols
DbgProxy_66 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 528]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 66
    jmp DbgHelpLazyDispatch
DbgProxy_66 ENDP

; SymEnumSymbolsEx
DbgProxy_67 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 536]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 67
    jmp DbgHelpLazyDispatch
DbgProxy_67 ENDP

; SymEnumSymbolsExW
DbgProxy_68 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 544]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 68
    jmp DbgHelpLazyDispatch
DbgProxy_68 ENDP

; SymEnumSymbolsForAddr
DbgProxy_69 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 552]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 69
    jmp DbgHelpLazyDispatch
DbgProxy_69 ENDP

; SymEnumSymbolsForAddrW
DbgProxy_70 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 560]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 70
    jmp DbgHelpLazyDispatch
DbgProxy_70 ENDP

; SymEnumSymbolsW
DbgProxy_71 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 568]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 71
    jmp DbgHelpLazyDispatch
DbgProxy_71 ENDP

; SymEnumTypes
DbgProxy_72 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 576]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 72
    jmp DbgHelpLazyDispatch
DbgProxy_72 ENDP

; SymEnumTypesByName
DbgProxy_73 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 584]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 73
    jmp DbgHelpLazyDispatch
DbgProxy_73 ENDP

; SymEnumTypesByNameW
DbgProxy_74 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 592]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 74
    jmp DbgHelpLazyDispatch
DbgProxy_74 ENDP

; SymEnumTypesW
DbgProxy_75 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 600]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 75
    jmp DbgHelpLazyDispatch
DbgProxy_75 ENDP

; SymEnumerateModules
DbgProxy_76 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 608]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 76
    jmp DbgHelpLazyDispatch
DbgProxy_76 ENDP

; SymEnumerateModules64
DbgProxy_77 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 616]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 77
    jmp DbgHelpLazyDispatch
DbgProxy_77 ENDP

; SymEnumerateModulesW64
DbgProxy_78 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 624]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 78
    jmp DbgHelpLazyDispatch
DbgProxy_78 ENDP

; SymEnumerateSymbols
DbgProxy_79 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 632]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 79
    jmp DbgHelpLazyDispatch
DbgProxy_79 ENDP

; SymEnumerateSymbols64
DbgProxy_80 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 640]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 80
    jmp DbgHelpLazyDispatch
DbgProxy_80 ENDP

; SymEnumerateSymbolsW
DbgProxy_81 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 648]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 81
    jmp DbgHelpLazyDispatch
DbgProxy_81 ENDP

; SymEnumerateSymbolsW64
DbgProxy_82 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 656]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 82
    jmp DbgHelpLazyDispatch
DbgProxy_82 ENDP

; SymFindDebugInfoFile
DbgProxy_83 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 664]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 83
    jmp DbgHelpLazyDispatch
DbgProxy_83 ENDP

; SymFindDebugInfoFileW
DbgProxy_84 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 672]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 84
    jmp DbgHelpLazyDispatch
DbgProxy_84 ENDP

; SymFindExecutableImage
DbgProxy_85 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 680]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 85
    jmp DbgHelpLazyDispatch
DbgProxy_85 ENDP

; SymFindExecutableImageW
DbgProxy_86 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 688]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 86
    jmp DbgHelpLazyDispatch
DbgProxy_86 ENDP

; SymFindFileInPath
DbgProxy_87 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 696]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 87
    jmp DbgHelpLazyDispatch
DbgProxy_87 ENDP

; SymFindFileInPathW
DbgProxy_88 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 704]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 88
    jmp DbgHelpLazyDispatch
DbgProxy_88 ENDP

; SymFreeDiaString
DbgProxy_89 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 712]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 89
    jmp DbgHelpLazyDispatch
DbgProxy_89 ENDP

; SymFromAddr
DbgProxy_90 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 720]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 90
    jmp DbgHelpLazyDispatch
DbgProxy_90 ENDP

; SymFromAddrW
DbgProxy_91 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 728]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 91
    jmp DbgHelpLazyDispatch
DbgProxy_91 ENDP

; SymFromIndex
DbgProxy_92 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 736]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 92
    jmp DbgHelpLazyDispatch
DbgProxy_92 ENDP

; SymFromIndexW
DbgProxy_93 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 744]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 93
    jmp DbgHelpLazyDispatch
DbgProxy_93 ENDP

; SymFromInlineContext
DbgProxy_94 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 752]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 94
    jmp DbgHelpLazyDispatch
DbgProxy_94 ENDP

; SymFromInlineContextW
DbgProxy_95 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 760]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 95
    jmp DbgHelpLazyDispatch
DbgProxy_95 ENDP

; SymFromName
DbgProxy_96 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 768]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 96
    jmp DbgHelpLazyDispatch
DbgProxy_96 ENDP

; SymFromNameW
DbgProxy_97 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 776]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 97
    jmp DbgHelpLazyDispatch
DbgProxy_97 ENDP

; SymFromToken
DbgProxy_98 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 784]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 98
    jmp DbgHelpLazyDispatch
DbgProxy_98 ENDP

; SymFromTokenW
DbgProxy_99 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 792]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 99
    jmp DbgHelpLazyDispatch
DbgProxy_99 ENDP

; SymFunctionTableAccess
DbgProxy_100 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 800]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 100
    jmp DbgHelpLazyDispatch
DbgProxy_100 ENDP

; SymFunctionTableAccess64
DbgProxy_101 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 808]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 101
    jmp DbgHelpLazyDispatch
DbgProxy_101 ENDP

; SymFunctionTableAccess64AccessRoutines
DbgProxy_102 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 816]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 102
    jmp DbgHelpLazyDispatch
DbgProxy_102 ENDP

; SymGetDiaSession
DbgProxy_103 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 824]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 103
    jmp DbgHelpLazyDispatch
DbgProxy_103 ENDP

; SymGetDiaSource
DbgProxy_104 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 832]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 104
    jmp DbgHelpLazyDispatch
DbgProxy_104 ENDP

; SymGetExtendedOption
DbgProxy_105 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 840]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 105
    jmp DbgHelpLazyDispatch
DbgProxy_105 ENDP

; SymGetFileLineOffsets64
DbgProxy_106 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 848]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 106
    jmp DbgHelpLazyDispatch
DbgProxy_106 ENDP

; SymGetHomeDirectory
DbgProxy_107 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 856]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 107
    jmp DbgHelpLazyDispatch
DbgProxy_107 ENDP

; SymGetHomeDirectoryW
DbgProxy_108 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 864]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 108
    jmp DbgHelpLazyDispatch
DbgProxy_108 ENDP

; SymGetLineFromAddr
DbgProxy_109 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 872]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 109
    jmp DbgHelpLazyDispatch
DbgProxy_109 ENDP

; SymGetLineFromAddr64
DbgProxy_110 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 880]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 110
    jmp DbgHelpLazyDispatch
DbgProxy_110 ENDP

; SymGetLineFromAddrEx
DbgProxy_111 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 888]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 111
    jmp DbgHelpLazyDispatch
DbgProxy_111 ENDP

; SymGetLineFromAddrW64
DbgProxy_112 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 896]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 112
    jmp DbgHelpLazyDispatch
DbgProxy_112 ENDP

; SymGetLineFromInlineContext
DbgProxy_113 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 904]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 113
    jmp DbgHelpLazyDispatch
DbgProxy_113 ENDP

; SymGetLineFromInlineContextW
DbgProxy_114 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 912]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 114
    jmp DbgHelpLazyDispatch
DbgProxy_114 ENDP

; SymGetLineFromName
DbgProxy_115 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 920]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 115
    jmp DbgHelpLazyDispatch
DbgProxy_115 ENDP

; SymGetLineFromName64
DbgProxy_116 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 928]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 116
    jmp DbgHelpLazyDispatch
DbgProxy_116 ENDP

; SymGetLineFromNameEx
DbgProxy_117 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 936]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 117
    jmp DbgHelpLazyDispatch
DbgProxy_117 ENDP

; SymGetLineFromNameW64
DbgProxy_118 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 944]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 118
    jmp DbgHelpLazyDispatch
DbgProxy_118 ENDP

; SymGetLineNext
DbgProxy_119 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 952]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 119
    jmp DbgHelpLazyDispatch
DbgProxy_119 ENDP

; SymGetLineNext64
DbgProxy_120 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 960]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 120
    jmp DbgHelpLazyDispatch
DbgProxy_120 ENDP

; SymGetLineNextEx
DbgProxy_121 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 968]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 121
    jmp DbgHelpLazyDispatch
DbgProxy_121 ENDP

; SymGetLineNextW64
DbgProxy_122 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 976]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 122
    jmp DbgHelpLazyDispatch
DbgProxy_122 ENDP

; SymGetLinePrev
DbgProxy_123 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 984]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 123
    jmp DbgHelpLazyDispatch
DbgProxy_123 ENDP

; SymGetLinePrev64
DbgProxy_124 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 992]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 124
    jmp DbgHelpLazyDispatch
DbgProxy_124 ENDP

; SymGetLinePrevEx
DbgProxy_125 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1000]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 125
    jmp DbgHelpLazyDispatch
DbgProxy_125 ENDP

; SymGetLinePrevW64
DbgProxy_126 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1008]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 126
    jmp DbgHelpLazyDispatch
DbgProxy_126 ENDP

; SymGetModuleBase
DbgProxy_127 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1016]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 127
    jmp DbgHelpLazyDispatch
DbgProxy_127 ENDP

; SymGetModuleBase64
DbgProxy_128 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1024]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 128
    jmp DbgHelpLazyDispatch
DbgProxy_128 ENDP

; SymGetModuleInfo
DbgProxy_129 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1032]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 129
    jmp DbgHelpLazyDispatch
DbgProxy_129 ENDP

; SymGetModuleInfo64
DbgProxy_130 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1040]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 130
    jmp DbgHelpLazyDispatch
DbgProxy_130 ENDP

; SymGetModuleInfoW
DbgProxy_131 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1048]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 131
    jmp DbgHelpLazyDispatch
DbgProxy_131 ENDP

; SymGetModuleInfoW64
DbgProxy_132 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1056]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 132
    jmp DbgHelpLazyDispatch
DbgProxy_132 ENDP

; SymGetOmapBlockBase
DbgProxy_133 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1064]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 133
    jmp DbgHelpLazyDispatch
DbgProxy_133 ENDP

; SymGetOmaps
DbgProxy_134 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1072]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 134
    jmp DbgHelpLazyDispatch
DbgProxy_134 ENDP

; SymGetOptions
DbgProxy_135 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1080]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 135
    jmp DbgHelpLazyDispatch
DbgProxy_135 ENDP

; SymGetParentWindow
DbgProxy_136 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1088]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 136
    jmp DbgHelpLazyDispatch
DbgProxy_136 ENDP

; SymGetScope
DbgProxy_137 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1096]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 137
    jmp DbgHelpLazyDispatch
DbgProxy_137 ENDP

; SymGetScopeW
DbgProxy_138 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1104]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 138
    jmp DbgHelpLazyDispatch
DbgProxy_138 ENDP

; SymGetSearchPath
DbgProxy_139 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1112]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 139
    jmp DbgHelpLazyDispatch
DbgProxy_139 ENDP

; SymGetSearchPathW
DbgProxy_140 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1120]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 140
    jmp DbgHelpLazyDispatch
DbgProxy_140 ENDP

; SymGetSourceFile
DbgProxy_141 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1128]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 141
    jmp DbgHelpLazyDispatch
DbgProxy_141 ENDP

; SymGetSourceFileChecksum
DbgProxy_142 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1136]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 142
    jmp DbgHelpLazyDispatch
DbgProxy_142 ENDP

; SymGetSourceFileChecksumW
DbgProxy_143 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1144]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 143
    jmp DbgHelpLazyDispatch
DbgProxy_143 ENDP

; SymGetSourceFileFromToken
DbgProxy_144 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1152]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 144
    jmp DbgHelpLazyDispatch
DbgProxy_144 ENDP

; SymGetSourceFileFromTokenByTokenName
DbgProxy_145 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1160]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 145
    jmp DbgHelpLazyDispatch
DbgProxy_145 ENDP

; SymGetSourceFileFromTokenByTokenNameW
DbgProxy_146 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1168]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 146
    jmp DbgHelpLazyDispatch
DbgProxy_146 ENDP

; SymGetSourceFileFromTokenW
DbgProxy_147 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1176]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 147
    jmp DbgHelpLazyDispatch
DbgProxy_147 ENDP

; SymGetSourceFileToken
DbgProxy_148 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1184]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 148
    jmp DbgHelpLazyDispatch
DbgProxy_148 ENDP

; SymGetSourceFileTokenByTokenName
DbgProxy_149 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1192]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 149
    jmp DbgHelpLazyDispatch
DbgProxy_149 ENDP

; SymGetSourceFileTokenByTokenNameW
DbgProxy_150 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1200]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 150
    jmp DbgHelpLazyDispatch
DbgProxy_150 ENDP

; SymGetSourceFileTokenW
DbgProxy_151 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1208]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 151
    jmp DbgHelpLazyDispatch
DbgProxy_151 ENDP

; SymGetSourceFileW
DbgProxy_152 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1216]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 152
    jmp DbgHelpLazyDispatch
DbgProxy_152 ENDP

; SymGetSourceVarFromToken
DbgProxy_153 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1224]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 153
    jmp DbgHelpLazyDispatch
DbgProxy_153 ENDP

; SymGetSourceVarFromTokenW
DbgProxy_154 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1232]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 154
    jmp DbgHelpLazyDispatch
DbgProxy_154 ENDP

; SymGetSymFromAddr
DbgProxy_155 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1240]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 155
    jmp DbgHelpLazyDispatch
DbgProxy_155 ENDP

; SymGetSymFromAddr64
DbgProxy_156 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1248]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 156
    jmp DbgHelpLazyDispatch
DbgProxy_156 ENDP

; SymGetSymFromName
DbgProxy_157 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1256]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 157
    jmp DbgHelpLazyDispatch
DbgProxy_157 ENDP

; SymGetSymFromName64
DbgProxy_158 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1264]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 158
    jmp DbgHelpLazyDispatch
DbgProxy_158 ENDP

; SymGetSymNext
DbgProxy_159 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1272]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 159
    jmp DbgHelpLazyDispatch
DbgProxy_159 ENDP

; SymGetSymNext64
DbgProxy_160 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1280]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 160
    jmp DbgHelpLazyDispatch
DbgProxy_160 ENDP

; SymGetSymPrev
DbgProxy_161 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1288]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 161
    jmp DbgHelpLazyDispatch
DbgProxy_161 ENDP

; SymGetSymPrev64
DbgProxy_162 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1296]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 162
    jmp DbgHelpLazyDispatch
DbgProxy_162 ENDP

; SymGetSymbolFile
DbgProxy_163 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1304]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 163
    jmp DbgHelpLazyDispatch
DbgProxy_163 ENDP

; SymGetSymbolFileW
DbgProxy_164 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1312]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 164
    jmp DbgHelpLazyDispatch
DbgProxy_164 ENDP

; SymGetTypeFromName
DbgProxy_165 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1320]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 165
    jmp DbgHelpLazyDispatch
DbgProxy_165 ENDP

; SymGetTypeFromNameW
DbgProxy_166 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1328]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 166
    jmp DbgHelpLazyDispatch
DbgProxy_166 ENDP

; SymGetTypeInfo
DbgProxy_167 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1336]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 167
    jmp DbgHelpLazyDispatch
DbgProxy_167 ENDP

; SymGetTypeInfoEx
DbgProxy_168 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1344]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 168
    jmp DbgHelpLazyDispatch
DbgProxy_168 ENDP

; SymGetUnwindInfo
DbgProxy_169 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1352]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 169
    jmp DbgHelpLazyDispatch
DbgProxy_169 ENDP

; SymInitialize
DbgProxy_170 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1360]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 170
    jmp DbgHelpLazyDispatch
DbgProxy_170 ENDP

; SymInitializeW
DbgProxy_171 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1368]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 171
    jmp DbgHelpLazyDispatch
DbgProxy_171 ENDP

; SymLoadModule
DbgProxy_172 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1376]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 172
    jmp DbgHelpLazyDispatch
DbgProxy_172 ENDP

; SymLoadModule64
DbgProxy_173 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1384]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 173
    jmp DbgHelpLazyDispatch
DbgProxy_173 ENDP

; SymLoadModuleEx
DbgProxy_174 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1392]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 174
    jmp DbgHelpLazyDispatch
DbgProxy_174 ENDP

; SymLoadModuleExW
DbgProxy_175 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1400]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 175
    jmp DbgHelpLazyDispatch
DbgProxy_175 ENDP

; SymMatchFileName
DbgProxy_176 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1408]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 176
    jmp DbgHelpLazyDispatch
DbgProxy_176 ENDP

; SymMatchFileNameW
DbgProxy_177 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1416]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 177
    jmp DbgHelpLazyDispatch
DbgProxy_177 ENDP

; SymMatchString
DbgProxy_178 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1424]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 178
    jmp DbgHelpLazyDispatch
DbgProxy_178 ENDP

; SymMatchStringA
DbgProxy_179 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1432]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 179
    jmp DbgHelpLazyDispatch
DbgProxy_179 ENDP

; SymMatchStringW
DbgProxy_180 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1440]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 180
    jmp DbgHelpLazyDispatch
DbgProxy_180 ENDP

; SymNext
DbgProxy_181 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1448]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 181
    jmp DbgHelpLazyDispatch
DbgProxy_181 ENDP

; SymNextW
DbgProxy_182 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1456]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 182
    jmp DbgHelpLazyDispatch
DbgProxy_182 ENDP

; SymPrev
DbgProxy_183 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1464]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 183
    jmp DbgHelpLazyDispatch
DbgProxy_183 ENDP

; SymPrevW
DbgProxy_184 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1472]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 184
    jmp DbgHelpLazyDispatch
DbgProxy_184 ENDP

; SymQueryInlineTrace
DbgProxy_185 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1480]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 185
    jmp DbgHelpLazyDispatch
DbgProxy_185 ENDP

; SymRefreshModuleList
DbgProxy_186 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1488]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 186
    jmp DbgHelpLazyDispatch
DbgProxy_186 ENDP

; SymRegisterCallback
DbgProxy_187 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1496]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 187
    jmp DbgHelpLazyDispatch
DbgProxy_187 ENDP

; SymRegisterCallback64
DbgProxy_188 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1504]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 188
    jmp DbgHelpLazyDispatch
DbgProxy_188 ENDP

; SymRegisterCallbackW64
DbgProxy_189 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1512]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 189
    jmp DbgHelpLazyDispatch
DbgProxy_189 ENDP

; SymRegisterFunctionEntryCallback
DbgProxy_190 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1520]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 190
    jmp DbgHelpLazyDispatch
DbgProxy_190 ENDP

; SymRegisterFunctionEntryCallback64
DbgProxy_191 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1528]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 191
    jmp DbgHelpLazyDispatch
DbgProxy_191 ENDP

; SymRegisterGetSourcePathPartCallback
DbgProxy_192 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1536]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 192
    jmp DbgHelpLazyDispatch
DbgProxy_192 ENDP

; SymRegisterSourceFileUrlListCallback
DbgProxy_193 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1544]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 193
    jmp DbgHelpLazyDispatch
DbgProxy_193 ENDP

; SymSearch
DbgProxy_194 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1552]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 194
    jmp DbgHelpLazyDispatch
DbgProxy_194 ENDP

; SymSearchW
DbgProxy_195 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1560]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 195
    jmp DbgHelpLazyDispatch
DbgProxy_195 ENDP

; SymSetContext
DbgProxy_196 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1568]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 196
    jmp DbgHelpLazyDispatch
DbgProxy_196 ENDP

; SymSetDiaSession
DbgProxy_197 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1576]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 197
    jmp DbgHelpLazyDispatch
DbgProxy_197 ENDP

; SymSetExtendedOption
DbgProxy_198 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1584]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 198
    jmp DbgHelpLazyDispatch
DbgProxy_198 ENDP

; SymSetHomeDirectory
DbgProxy_199 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1592]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 199
    jmp DbgHelpLazyDispatch
DbgProxy_199 ENDP

; SymSetHomeDirectoryW
DbgProxy_200 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1600]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 200
    jmp DbgHelpLazyDispatch
DbgProxy_200 ENDP

; SymSetOptions
DbgProxy_201 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1608]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 201
    jmp DbgHelpLazyDispatch
DbgProxy_201 ENDP

; SymSetParentWindow
DbgProxy_202 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1616]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 202
    jmp DbgHelpLazyDispatch
DbgProxy_202 ENDP

; SymSetScopeFromAddr
DbgProxy_203 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1624]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 203
    jmp DbgHelpLazyDispatch
DbgProxy_203 ENDP

; SymSetScopeFromIndex
DbgProxy_204 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1632]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 204
    jmp DbgHelpLazyDispatch
DbgProxy_204 ENDP

; SymSetScopeFromInlineContext
DbgProxy_205 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1640]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 205
    jmp DbgHelpLazyDispatch
DbgProxy_205 ENDP

; SymSetSearchPath
DbgProxy_206 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1648]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 206
    jmp DbgHelpLazyDispatch
DbgProxy_206 ENDP

; SymSetSearchPathW
DbgProxy_207 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1656]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 207
    jmp DbgHelpLazyDispatch
DbgProxy_207 ENDP

; SymSetServiceManager
DbgProxy_208 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1664]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 208
    jmp DbgHelpLazyDispatch
DbgProxy_208 ENDP

; SymSrvDeltaName
DbgProxy_209 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1672]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 209
    jmp DbgHelpLazyDispatch
DbgProxy_209 ENDP

; SymSrvDeltaNameW
DbgProxy_210 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1680]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 210
    jmp DbgHelpLazyDispatch
DbgProxy_210 ENDP

; SymSrvGetFileIndexInfo
DbgProxy_211 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1688]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 211
    jmp DbgHelpLazyDispatch
DbgProxy_211 ENDP

; SymSrvGetFileIndexInfoW
DbgProxy_212 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1696]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 212
    jmp DbgHelpLazyDispatch
DbgProxy_212 ENDP

; SymSrvGetFileIndexString
DbgProxy_213 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1704]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 213
    jmp DbgHelpLazyDispatch
DbgProxy_213 ENDP

; SymSrvGetFileIndexStringW
DbgProxy_214 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1712]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 214
    jmp DbgHelpLazyDispatch
DbgProxy_214 ENDP

; SymSrvGetFileIndexes
DbgProxy_215 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1720]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 215
    jmp DbgHelpLazyDispatch
DbgProxy_215 ENDP

; SymSrvGetFileIndexesW
DbgProxy_216 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1728]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 216
    jmp DbgHelpLazyDispatch
DbgProxy_216 ENDP

; SymSrvGetSupplement
DbgProxy_217 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1736]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 217
    jmp DbgHelpLazyDispatch
DbgProxy_217 ENDP

; SymSrvGetSupplementW
DbgProxy_218 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1744]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 218
    jmp DbgHelpLazyDispatch
DbgProxy_218 ENDP

; SymSrvIsStore
DbgProxy_219 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1752]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 219
    jmp DbgHelpLazyDispatch
DbgProxy_219 ENDP

; SymSrvIsStoreW
DbgProxy_220 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1760]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 220
    jmp DbgHelpLazyDispatch
DbgProxy_220 ENDP

; SymSrvStoreFile
DbgProxy_221 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1768]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 221
    jmp DbgHelpLazyDispatch
DbgProxy_221 ENDP

; SymSrvStoreFileW
DbgProxy_222 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1776]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 222
    jmp DbgHelpLazyDispatch
DbgProxy_222 ENDP

; SymSrvStoreSupplement
DbgProxy_223 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1784]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 223
    jmp DbgHelpLazyDispatch
DbgProxy_223 ENDP

; SymSrvStoreSupplementW
DbgProxy_224 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1792]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 224
    jmp DbgHelpLazyDispatch
DbgProxy_224 ENDP

; SymUnDName
DbgProxy_225 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1800]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 225
    jmp DbgHelpLazyDispatch
DbgProxy_225 ENDP

; SymUnDName64
DbgProxy_226 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1808]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 226
    jmp DbgHelpLazyDispatch
DbgProxy_226 ENDP

; SymUnloadModule
DbgProxy_227 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1816]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 227
    jmp DbgHelpLazyDispatch
DbgProxy_227 ENDP

; SymUnloadModule64
DbgProxy_228 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1824]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 228
    jmp DbgHelpLazyDispatch
DbgProxy_228 ENDP

; UnDecorateSymbolName
DbgProxy_229 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1832]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 229
    jmp DbgHelpLazyDispatch
DbgProxy_229 ENDP

; UnDecorateSymbolNameW
DbgProxy_230 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1840]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 230
    jmp DbgHelpLazyDispatch
DbgProxy_230 ENDP

; WinDbgExtensionDllInit
DbgProxy_231 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1848]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 231
    jmp DbgHelpLazyDispatch
DbgProxy_231 ENDP

; _EFN_DumpImage
DbgProxy_232 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1856]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 232
    jmp DbgHelpLazyDispatch
DbgProxy_232 ENDP

; block
DbgProxy_233 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1864]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 233
    jmp DbgHelpLazyDispatch
DbgProxy_233 ENDP

; chksym
DbgProxy_234 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1872]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 234
    jmp DbgHelpLazyDispatch
DbgProxy_234 ENDP

; dbghelp
DbgProxy_235 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1880]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 235
    jmp DbgHelpLazyDispatch
DbgProxy_235 ENDP

; dh
DbgProxy_236 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1888]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 236
    jmp DbgHelpLazyDispatch
DbgProxy_236 ENDP

; fptr
DbgProxy_237 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1896]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 237
    jmp DbgHelpLazyDispatch
DbgProxy_237 ENDP

; homedir
DbgProxy_238 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1904]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 238
    jmp DbgHelpLazyDispatch
DbgProxy_238 ENDP

; inlinedbg
DbgProxy_239 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1912]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 239
    jmp DbgHelpLazyDispatch
DbgProxy_239 ENDP

; itoldyouso
DbgProxy_240 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1920]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 240
    jmp DbgHelpLazyDispatch
DbgProxy_240 ENDP

; lmi
DbgProxy_241 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1928]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 241
    jmp DbgHelpLazyDispatch
DbgProxy_241 ENDP

; lminfo
DbgProxy_242 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1936]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 242
    jmp DbgHelpLazyDispatch
DbgProxy_242 ENDP

; lmsourcesinfo
DbgProxy_243 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1944]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 243
    jmp DbgHelpLazyDispatch
DbgProxy_243 ENDP

; omap
DbgProxy_244 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1952]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 244
    jmp DbgHelpLazyDispatch
DbgProxy_244 ENDP

; optdbgdump
DbgProxy_245 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1960]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 245
    jmp DbgHelpLazyDispatch
DbgProxy_245 ENDP

; optdbgdumpaddr
DbgProxy_246 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1968]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 246
    jmp DbgHelpLazyDispatch
DbgProxy_246 ENDP

; srcfiles
DbgProxy_247 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1976]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 247
    jmp DbgHelpLazyDispatch
DbgProxy_247 ENDP

; stack_force_ebp
DbgProxy_248 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1984]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 248
    jmp DbgHelpLazyDispatch
DbgProxy_248 ENDP

; stackdbg
DbgProxy_249 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 1992]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 249
    jmp DbgHelpLazyDispatch
DbgProxy_249 ENDP

; sym
DbgProxy_250 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 2000]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 250
    jmp DbgHelpLazyDispatch
DbgProxy_250 ENDP

; vc7fpo
DbgProxy_251 PROC
    lea r11, g_dbghelpProcs
    mov rax, QWORD PTR [r11 + 2008]
    test rax, rax
    jz @F
    jmp rax
@@:
    mov r11d, 251
    jmp DbgHelpLazyDispatch
DbgProxy_251 ENDP

END
