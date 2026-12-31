; An object of more members than most, as an allocator is told how to work by one: made whole, copied and passed on, and two numbers of it are read.
; Nothing of it stays in memory.
; gone: alloca
; gone: call void @llvm.memcpy
; gone: store
target triple = "x86_64-pc-windows-msvc"
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
define internal i64 @reads(ptr %p, i64 %k) alwaysinline {
  %copy = alloca [800 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %copy, ptr %p, i64 800, i1 false)
  %a = getelementptr i8, ptr %copy, i64 576
  %v = load i64, ptr %a, align 8
  %b = getelementptr i8, ptr %copy, i64 760
  %w = load i64, ptr %b, align 8
  %z = add i64 %v, %w
  %s = add i64 %z, %k
  ret i64 %s
}
define i32 @main() {
  %o = alloca [800 x i8], align 8
  call void @llvm.memset.p0.i64(ptr %o, i8 0, i64 800, i1 false)
  %p0 = getelementptr i8, ptr %o, i64 0
  store i64 1, ptr %p0, align 8
  %p1 = getelementptr i8, ptr %o, i64 8
  store i64 4, ptr %p1, align 8
  %p2 = getelementptr i8, ptr %o, i64 16
  store i64 7, ptr %p2, align 8
  %p3 = getelementptr i8, ptr %o, i64 24
  store i64 10, ptr %p3, align 8
  %p4 = getelementptr i8, ptr %o, i64 32
  store i64 13, ptr %p4, align 8
  %p5 = getelementptr i8, ptr %o, i64 40
  store i64 16, ptr %p5, align 8
  %p6 = getelementptr i8, ptr %o, i64 48
  store i64 19, ptr %p6, align 8
  %p7 = getelementptr i8, ptr %o, i64 56
  store i64 22, ptr %p7, align 8
  %p8 = getelementptr i8, ptr %o, i64 64
  store i64 25, ptr %p8, align 8
  %p9 = getelementptr i8, ptr %o, i64 72
  store i64 28, ptr %p9, align 8
  %p10 = getelementptr i8, ptr %o, i64 80
  store i64 31, ptr %p10, align 8
  %p11 = getelementptr i8, ptr %o, i64 88
  store i64 34, ptr %p11, align 8
  %p12 = getelementptr i8, ptr %o, i64 96
  store i64 37, ptr %p12, align 8
  %p13 = getelementptr i8, ptr %o, i64 104
  store i64 40, ptr %p13, align 8
  %p14 = getelementptr i8, ptr %o, i64 112
  store i64 43, ptr %p14, align 8
  %p15 = getelementptr i8, ptr %o, i64 120
  store i64 46, ptr %p15, align 8
  %p16 = getelementptr i8, ptr %o, i64 128
  store i64 49, ptr %p16, align 8
  %p17 = getelementptr i8, ptr %o, i64 136
  store i64 52, ptr %p17, align 8
  %p18 = getelementptr i8, ptr %o, i64 144
  store i64 55, ptr %p18, align 8
  %p19 = getelementptr i8, ptr %o, i64 152
  store i64 58, ptr %p19, align 8
  %p20 = getelementptr i8, ptr %o, i64 160
  store i64 61, ptr %p20, align 8
  %p21 = getelementptr i8, ptr %o, i64 168
  store i64 64, ptr %p21, align 8
  %p22 = getelementptr i8, ptr %o, i64 176
  store i64 67, ptr %p22, align 8
  %p23 = getelementptr i8, ptr %o, i64 184
  store i64 70, ptr %p23, align 8
  %p24 = getelementptr i8, ptr %o, i64 192
  store i64 73, ptr %p24, align 8
  %p25 = getelementptr i8, ptr %o, i64 200
  store i64 76, ptr %p25, align 8
  %p26 = getelementptr i8, ptr %o, i64 208
  store i64 79, ptr %p26, align 8
  %p27 = getelementptr i8, ptr %o, i64 216
  store i64 82, ptr %p27, align 8
  %p28 = getelementptr i8, ptr %o, i64 224
  store i64 85, ptr %p28, align 8
  %p29 = getelementptr i8, ptr %o, i64 232
  store i64 88, ptr %p29, align 8
  %p30 = getelementptr i8, ptr %o, i64 240
  store i64 91, ptr %p30, align 8
  %p31 = getelementptr i8, ptr %o, i64 248
  store i64 94, ptr %p31, align 8
  %p32 = getelementptr i8, ptr %o, i64 256
  store i64 97, ptr %p32, align 8
  %p33 = getelementptr i8, ptr %o, i64 264
  store i64 100, ptr %p33, align 8
  %p34 = getelementptr i8, ptr %o, i64 272
  store i64 103, ptr %p34, align 8
  %p35 = getelementptr i8, ptr %o, i64 280
  store i64 106, ptr %p35, align 8
  %p36 = getelementptr i8, ptr %o, i64 288
  store i64 109, ptr %p36, align 8
  %p37 = getelementptr i8, ptr %o, i64 296
  store i64 112, ptr %p37, align 8
  %p38 = getelementptr i8, ptr %o, i64 304
  store i64 115, ptr %p38, align 8
  %p39 = getelementptr i8, ptr %o, i64 312
  store i64 118, ptr %p39, align 8
  %p40 = getelementptr i8, ptr %o, i64 320
  store i64 121, ptr %p40, align 8
  %p41 = getelementptr i8, ptr %o, i64 328
  store i64 124, ptr %p41, align 8
  %p42 = getelementptr i8, ptr %o, i64 336
  store i64 127, ptr %p42, align 8
  %p43 = getelementptr i8, ptr %o, i64 344
  store i64 130, ptr %p43, align 8
  %p44 = getelementptr i8, ptr %o, i64 352
  store i64 133, ptr %p44, align 8
  %p45 = getelementptr i8, ptr %o, i64 360
  store i64 136, ptr %p45, align 8
  %p46 = getelementptr i8, ptr %o, i64 368
  store i64 139, ptr %p46, align 8
  %p47 = getelementptr i8, ptr %o, i64 376
  store i64 142, ptr %p47, align 8
  %p48 = getelementptr i8, ptr %o, i64 384
  store i64 145, ptr %p48, align 8
  %p49 = getelementptr i8, ptr %o, i64 392
  store i64 148, ptr %p49, align 8
  %p50 = getelementptr i8, ptr %o, i64 400
  store i64 151, ptr %p50, align 8
  %p51 = getelementptr i8, ptr %o, i64 408
  store i64 154, ptr %p51, align 8
  %p52 = getelementptr i8, ptr %o, i64 416
  store i64 157, ptr %p52, align 8
  %p53 = getelementptr i8, ptr %o, i64 424
  store i64 160, ptr %p53, align 8
  %p54 = getelementptr i8, ptr %o, i64 432
  store i64 163, ptr %p54, align 8
  %p55 = getelementptr i8, ptr %o, i64 440
  store i64 166, ptr %p55, align 8
  %p56 = getelementptr i8, ptr %o, i64 448
  store i64 169, ptr %p56, align 8
  %p57 = getelementptr i8, ptr %o, i64 456
  store i64 172, ptr %p57, align 8
  %p58 = getelementptr i8, ptr %o, i64 464
  store i64 175, ptr %p58, align 8
  %p59 = getelementptr i8, ptr %o, i64 472
  store i64 178, ptr %p59, align 8
  %p60 = getelementptr i8, ptr %o, i64 480
  store i64 181, ptr %p60, align 8
  %p61 = getelementptr i8, ptr %o, i64 488
  store i64 184, ptr %p61, align 8
  %p62 = getelementptr i8, ptr %o, i64 496
  store i64 187, ptr %p62, align 8
  %p63 = getelementptr i8, ptr %o, i64 504
  store i64 190, ptr %p63, align 8
  %p64 = getelementptr i8, ptr %o, i64 512
  store i64 193, ptr %p64, align 8
  %p65 = getelementptr i8, ptr %o, i64 520
  store i64 196, ptr %p65, align 8
  %p66 = getelementptr i8, ptr %o, i64 528
  store i64 199, ptr %p66, align 8
  %p67 = getelementptr i8, ptr %o, i64 536
  store i64 202, ptr %p67, align 8
  %p68 = getelementptr i8, ptr %o, i64 544
  store i64 205, ptr %p68, align 8
  %p69 = getelementptr i8, ptr %o, i64 552
  store i64 208, ptr %p69, align 8
  %p70 = getelementptr i8, ptr %o, i64 560
  store i64 211, ptr %p70, align 8
  %p71 = getelementptr i8, ptr %o, i64 568
  store i64 214, ptr %p71, align 8
  %p72 = getelementptr i8, ptr %o, i64 576
  store i64 217, ptr %p72, align 8
  %p73 = getelementptr i8, ptr %o, i64 584
  store i64 220, ptr %p73, align 8
  %p74 = getelementptr i8, ptr %o, i64 592
  store i64 223, ptr %p74, align 8
  %p75 = getelementptr i8, ptr %o, i64 600
  store i64 226, ptr %p75, align 8
  %p76 = getelementptr i8, ptr %o, i64 608
  store i64 229, ptr %p76, align 8
  %p77 = getelementptr i8, ptr %o, i64 616
  store i64 232, ptr %p77, align 8
  %p78 = getelementptr i8, ptr %o, i64 624
  store i64 235, ptr %p78, align 8
  %p79 = getelementptr i8, ptr %o, i64 632
  store i64 238, ptr %p79, align 8
  %p80 = getelementptr i8, ptr %o, i64 640
  store i64 241, ptr %p80, align 8
  %p81 = getelementptr i8, ptr %o, i64 648
  store i64 244, ptr %p81, align 8
  %p82 = getelementptr i8, ptr %o, i64 656
  store i64 247, ptr %p82, align 8
  %p83 = getelementptr i8, ptr %o, i64 664
  store i64 250, ptr %p83, align 8
  %p84 = getelementptr i8, ptr %o, i64 672
  store i64 253, ptr %p84, align 8
  %p85 = getelementptr i8, ptr %o, i64 680
  store i64 256, ptr %p85, align 8
  %p86 = getelementptr i8, ptr %o, i64 688
  store i64 259, ptr %p86, align 8
  %p87 = getelementptr i8, ptr %o, i64 696
  store i64 262, ptr %p87, align 8
  %p88 = getelementptr i8, ptr %o, i64 704
  store i64 265, ptr %p88, align 8
  %p89 = getelementptr i8, ptr %o, i64 712
  store i64 268, ptr %p89, align 8
  %r = call i64 @reads(ptr %o, i64 1)
  %d = sub i64 %r, 218
  %e = trunc i64 %d to i32
  ret i32 %e
}
