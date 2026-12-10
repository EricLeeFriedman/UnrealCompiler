target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?alive@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v54)
  %t1 = load i32, ptr %v54, align 4
  %t2 = mul nsw i32 %t1, 10000
  %t3 = getelementptr inbounds i8, ptr %v54, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr @"?alive@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [320 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [4 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %m25 = alloca [4 x i8], align 4
  %m26 = alloca [4 x i8], align 4
  %m27 = alloca [4 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %m29 = alloca [4 x i8], align 4
  %m30 = alloca [4 x i8], align 4
  %m31 = alloca [4 x i8], align 4
  %m32 = alloca [4 x i8], align 4
  %m33 = alloca [4 x i8], align 4
  %m34 = alloca [4 x i8], align 4
  %m35 = alloca [4 x i8], align 4
  %m36 = alloca [4 x i8], align 4
  %m37 = alloca [4 x i8], align 4
  %m38 = alloca [4 x i8], align 4
  %m39 = alloca [4 x i8], align 4
  %m40 = alloca [4 x i8], align 4
  %m41 = alloca [4 x i8], align 4
  %m42 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m2, ptr @.str.0, i32 0)
  %t3 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %m1, i32 0, ptr %m2)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  %t5 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m3, ptr @.str.1, i32 1)
  %t6 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t4, i32 1, ptr %m3)
  %t7 = getelementptr inbounds i8, ptr %m1, i64 16
  %t8 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m4, ptr @.str.2, i32 2)
  %t9 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t7, i32 2, ptr %m4)
  %t10 = getelementptr inbounds i8, ptr %m1, i64 24
  %t11 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m5, ptr @.str.3, i32 0)
  %t12 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t10, i32 3, ptr %m5)
  %t13 = getelementptr inbounds i8, ptr %m1, i64 32
  %t14 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m6, ptr @.str.4, i32 1)
  %t15 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t13, i32 4, ptr %m6)
  %t16 = getelementptr inbounds i8, ptr %m1, i64 40
  %t17 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m7, ptr @.str.5, i32 2)
  %t18 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t16, i32 5, ptr %m7)
  %t19 = getelementptr inbounds i8, ptr %m1, i64 48
  %t20 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m8, ptr @.str.6, i32 0)
  %t21 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t19, i32 6, ptr %m8)
  %t22 = getelementptr inbounds i8, ptr %m1, i64 56
  %t23 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m9, ptr @.str.7, i32 1)
  %t24 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t22, i32 7, ptr %m9)
  %t25 = getelementptr inbounds i8, ptr %m1, i64 64
  %t26 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m10, ptr @.str.8, i32 2)
  %t27 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t25, i32 8, ptr %m10)
  %t28 = getelementptr inbounds i8, ptr %m1, i64 72
  %t29 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m11, ptr @.str.9, i32 0)
  %t30 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t28, i32 9, ptr %m11)
  %t31 = getelementptr inbounds i8, ptr %m1, i64 80
  %t32 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m12, ptr @.str.10, i32 1)
  %t33 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t31, i32 10, ptr %m12)
  %t34 = getelementptr inbounds i8, ptr %m1, i64 88
  %t35 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m13, ptr @.str.11, i32 2)
  %t36 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t34, i32 11, ptr %m13)
  %t37 = getelementptr inbounds i8, ptr %m1, i64 96
  %t38 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m14, ptr @.str.12, i32 0)
  %t39 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t37, i32 12, ptr %m14)
  %t40 = getelementptr inbounds i8, ptr %m1, i64 104
  %t41 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m15, ptr @.str.13, i32 1)
  %t42 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t40, i32 13, ptr %m15)
  %t43 = getelementptr inbounds i8, ptr %m1, i64 112
  %t44 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m16, ptr @.str.14, i32 2)
  %t45 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t43, i32 14, ptr %m16)
  %t46 = getelementptr inbounds i8, ptr %m1, i64 120
  %t47 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m17, ptr @.str.15, i32 0)
  %t48 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t46, i32 15, ptr %m17)
  %t49 = getelementptr inbounds i8, ptr %m1, i64 128
  %t50 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m18, ptr @.str.16, i32 1)
  %t51 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t49, i32 16, ptr %m18)
  %t52 = getelementptr inbounds i8, ptr %m1, i64 136
  %t53 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m19, ptr @.str.17, i32 2)
  %t54 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t52, i32 17, ptr %m19)
  %t55 = getelementptr inbounds i8, ptr %m1, i64 144
  %t56 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m20, ptr @.str.18, i32 0)
  %t57 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t55, i32 18, ptr %m20)
  %t58 = getelementptr inbounds i8, ptr %m1, i64 152
  %t59 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m21, ptr @.str.19, i32 1)
  %t60 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t58, i32 19, ptr %m21)
  %t61 = getelementptr inbounds i8, ptr %m1, i64 160
  %t62 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m22, ptr @.str.20, i32 2)
  %t63 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t61, i32 20, ptr %m22)
  %t64 = getelementptr inbounds i8, ptr %m1, i64 168
  %t65 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m23, ptr @.str.21, i32 0)
  %t66 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t64, i32 21, ptr %m23)
  %t67 = getelementptr inbounds i8, ptr %m1, i64 176
  %t68 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m24, ptr @.str.22, i32 1)
  %t69 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t67, i32 22, ptr %m24)
  %t70 = getelementptr inbounds i8, ptr %m1, i64 184
  %t71 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m25, ptr @.str.23, i32 2)
  %t72 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t70, i32 23, ptr %m25)
  %t73 = getelementptr inbounds i8, ptr %m1, i64 192
  %t74 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m26, ptr @.str.24, i32 0)
  %t75 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t73, i32 24, ptr %m26)
  %t76 = getelementptr inbounds i8, ptr %m1, i64 200
  %t77 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m27, ptr @.str.25, i32 1)
  %t78 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t76, i32 25, ptr %m27)
  %t79 = getelementptr inbounds i8, ptr %m1, i64 208
  %t80 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m28, ptr @.str.26, i32 2)
  %t81 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t79, i32 26, ptr %m28)
  %t82 = getelementptr inbounds i8, ptr %m1, i64 216
  %t83 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m29, ptr @.str.27, i32 0)
  %t84 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t82, i32 27, ptr %m29)
  %t85 = getelementptr inbounds i8, ptr %m1, i64 224
  %t86 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m30, ptr @.str.28, i32 1)
  %t87 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t85, i32 28, ptr %m30)
  %t88 = getelementptr inbounds i8, ptr %m1, i64 232
  %t89 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m31, ptr @.str.29, i32 2)
  %t90 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t88, i32 29, ptr %m31)
  %t91 = getelementptr inbounds i8, ptr %m1, i64 240
  %t92 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m32, ptr @.str.30, i32 0)
  %t93 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t91, i32 30, ptr %m32)
  %t94 = getelementptr inbounds i8, ptr %m1, i64 248
  %t95 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m33, ptr @.str.31, i32 1)
  %t96 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t94, i32 31, ptr %m33)
  %t97 = getelementptr inbounds i8, ptr %m1, i64 256
  %t98 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m34, ptr @.str.32, i32 2)
  %t99 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t97, i32 32, ptr %m34)
  %t100 = getelementptr inbounds i8, ptr %m1, i64 264
  %t101 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m35, ptr @.str.33, i32 0)
  %t102 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t100, i32 33, ptr %m35)
  %t103 = getelementptr inbounds i8, ptr %m1, i64 272
  %t104 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m36, ptr @.str.34, i32 1)
  %t105 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t103, i32 34, ptr %m36)
  %t106 = getelementptr inbounds i8, ptr %m1, i64 280
  %t107 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m37, ptr @.str.35, i32 2)
  %t108 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t106, i32 35, ptr %m37)
  %t109 = getelementptr inbounds i8, ptr %m1, i64 288
  %t110 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m38, ptr @.str.36, i32 0)
  %t111 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t109, i32 36, ptr %m38)
  %t112 = getelementptr inbounds i8, ptr %m1, i64 296
  %t113 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m39, ptr @.str.37, i32 1)
  %t114 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t112, i32 37, ptr %m39)
  %t115 = getelementptr inbounds i8, ptr %m1, i64 304
  %t116 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m40, ptr @.str.38, i32 2)
  %t117 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t115, i32 38, ptr %m40)
  %t118 = getelementptr inbounds i8, ptr %m1, i64 312
  %t119 = call ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %m41, ptr @.str.39, i32 0)
  %t120 = call ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %t118, i32 39, ptr %m41)
  store ptr %m1, ptr %m0, align 8
  %t121 = getelementptr inbounds i8, ptr %m0, i64 8
  %t122 = getelementptr inbounds i8, ptr %m1, i64 320
  store ptr %t122, ptr %t121, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m42, ptr align 8 %m0, i64 16, i1 false)
  %t123 = call ptr @"??0Table@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %t1, ptr %m42)
  call void @"??1Label@@QEAA@XZ"(ptr %m41)
  call void @"??1Label@@QEAA@XZ"(ptr %m40)
  call void @"??1Label@@QEAA@XZ"(ptr %m39)
  call void @"??1Label@@QEAA@XZ"(ptr %m38)
  call void @"??1Label@@QEAA@XZ"(ptr %m37)
  call void @"??1Label@@QEAA@XZ"(ptr %m36)
  call void @"??1Label@@QEAA@XZ"(ptr %m35)
  call void @"??1Label@@QEAA@XZ"(ptr %m34)
  call void @"??1Label@@QEAA@XZ"(ptr %m33)
  call void @"??1Label@@QEAA@XZ"(ptr %m32)
  call void @"??1Label@@QEAA@XZ"(ptr %m31)
  call void @"??1Label@@QEAA@XZ"(ptr %m30)
  call void @"??1Label@@QEAA@XZ"(ptr %m29)
  call void @"??1Label@@QEAA@XZ"(ptr %m28)
  call void @"??1Label@@QEAA@XZ"(ptr %m27)
  call void @"??1Label@@QEAA@XZ"(ptr %m26)
  call void @"??1Label@@QEAA@XZ"(ptr %m25)
  call void @"??1Label@@QEAA@XZ"(ptr %m24)
  call void @"??1Label@@QEAA@XZ"(ptr %m23)
  call void @"??1Label@@QEAA@XZ"(ptr %m22)
  call void @"??1Label@@QEAA@XZ"(ptr %m21)
  call void @"??1Label@@QEAA@XZ"(ptr %m20)
  call void @"??1Label@@QEAA@XZ"(ptr %m19)
  call void @"??1Label@@QEAA@XZ"(ptr %m18)
  call void @"??1Label@@QEAA@XZ"(ptr %m17)
  call void @"??1Label@@QEAA@XZ"(ptr %m16)
  call void @"??1Label@@QEAA@XZ"(ptr %m15)
  call void @"??1Label@@QEAA@XZ"(ptr %m14)
  call void @"??1Label@@QEAA@XZ"(ptr %m13)
  call void @"??1Label@@QEAA@XZ"(ptr %m12)
  call void @"??1Label@@QEAA@XZ"(ptr %m11)
  call void @"??1Label@@QEAA@XZ"(ptr %m10)
  call void @"??1Label@@QEAA@XZ"(ptr %m9)
  call void @"??1Label@@QEAA@XZ"(ptr %m8)
  call void @"??1Label@@QEAA@XZ"(ptr %m7)
  call void @"??1Label@@QEAA@XZ"(ptr %m6)
  call void @"??1Label@@QEAA@XZ"(ptr %m5)
  call void @"??1Label@@QEAA@XZ"(ptr %m4)
  call void @"??1Label@@QEAA@XZ"(ptr %m3)
  call void @"??1Label@@QEAA@XZ"(ptr %m2)
  %t124 = load ptr, ptr %this.addr, align 8
  ret ptr %t124
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Label@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %v29, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 1
  store ptr %t4, ptr %v29, align 8
  %t5 = load i8, ptr %t3, align 1
  %t6 = icmp ne i8 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  br label %L1
L3:
  %t10 = load i32, ptr @"?alive@@3HA", align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr @"?alive@@3HA", align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Label@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@@QEAA@HAEBULabel@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v39, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v40, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Pair@@QEAA@HAEBULabel@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Table@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v46, align 8
  %t4 = call ptr @"?begin@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %t3)
  store ptr %t4, ptr %v48, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v48, align 8
  %t6 = load ptr, ptr %v46, align 8
  %t7 = call ptr @"?end@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %t6)
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v48, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %v48, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, %t16
  store i32 %t20, ptr %t18, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %v48, align 8
  %t22 = mul i64 1, 8
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  store ptr %t23, ptr %v48, align 8
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??0Table@@QEAA@V?$initializer_list@UPair@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Label@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Label@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UPair@@@std@@QEBAPEBUPair@@XZ" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.6 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.7 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.8 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.9 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.10 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.11 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.12 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.13 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.14 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.15 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.16 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.17 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.18 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.19 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.20 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.21 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.22 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.23 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.24 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.25 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.26 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.27 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.28 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.29 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.30 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.31 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.32 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.33 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.34 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.35 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.36 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.37 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.38 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.39 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

