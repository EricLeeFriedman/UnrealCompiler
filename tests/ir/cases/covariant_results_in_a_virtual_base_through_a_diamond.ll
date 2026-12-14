target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v41 = alloca [56 x i8], align 8
  %v42 = alloca [80 x i8], align 8
  %v43 = alloca [88 x i8], align 8
  %v44 = alloca [3 x ptr], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %t0 = call ptr @"??0M1@@QEAA@XZ"(ptr %v41, i32 1)
  %t1 = call ptr @"??0Diamond@@QEAA@XZ"(ptr %v42, i32 1)
  %t2 = call ptr @"??0Leaf@@QEAA@XZ"(ptr %v43, i32 1)
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 24, i1 false)
  store ptr null, ptr %m0, align 8
  %t3 = icmp eq ptr %v41, null
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = getelementptr inbounds i8, ptr %v41, i64 24
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  store ptr %t9, ptr %m0, align 8
  br label %L2
L2:
  %t10 = load ptr, ptr %m0, align 8
  store ptr %t10, ptr %v44, align 8
  %t11 = getelementptr inbounds i8, ptr %v44, i64 8
  store ptr null, ptr %m1, align 8
  %t12 = icmp eq ptr %v42, null
  br i1 %t12, label %L4, label %L3
L3:
  %t13 = getelementptr inbounds i8, ptr %v42, i64 40
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %t13, i64 %t17
  store ptr %t18, ptr %m1, align 8
  br label %L4
L4:
  %t19 = load ptr, ptr %m1, align 8
  store ptr %t19, ptr %t11, align 8
  %t20 = getelementptr inbounds i8, ptr %v44, i64 16
  store ptr null, ptr %m2, align 8
  %t21 = icmp eq ptr %v43, null
  br i1 %t21, label %L6, label %L5
L5:
  %t22 = getelementptr inbounds i8, ptr %v43, i64 40
  %t23 = load ptr, ptr %t22, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %t22, i64 %t26
  store ptr %t27, ptr %m2, align 8
  br label %L6
L6:
  %t28 = load ptr, ptr %m2, align 8
  store ptr %t28, ptr %t20, align 8
  store i32 0, ptr %v45, align 4
  store ptr %v44, ptr %m3, align 8
  %t29 = getelementptr inbounds i8, ptr %v44, i64 24
  store ptr %t29, ptr %m4, align 8
  br label %L7
L7:
  %t30 = load ptr, ptr %m3, align 8
  %t31 = load ptr, ptr %m4, align 8
  %t32 = icmp ne ptr %t30, %t31
  br i1 %t32, label %L8, label %L10
L8:
  %t33 = load ptr, ptr %m3, align 8
  %t34 = load ptr, ptr %t33, align 8
  store ptr %t34, ptr %v46, align 8
  %t35 = load ptr, ptr %v46, align 8
  %t36 = load ptr, ptr %t35, align 8
  %t37 = getelementptr inbounds ptr, ptr %t36, i64 0
  %t38 = load ptr, ptr %t37, align 8
  %t39 = call ptr %t38(ptr %t35)
  store ptr %t39, ptr %v47, align 8
  %t40 = load i32, ptr %v45, align 4
  %t41 = mul nsw i32 %t40, 10
  %t42 = load ptr, ptr %v47, align 8
  %t43 = load ptr, ptr %v46, align 8
  %t44 = icmp eq ptr %t42, %t43
  %t45 = zext i1 %t44 to i32
  %t46 = add nsw i32 %t41, %t45
  %t47 = load ptr, ptr %v47, align 8
  %t48 = load ptr, ptr %t47, align 8
  %t49 = getelementptr inbounds ptr, ptr %t48, i64 2
  %t50 = load ptr, ptr %t49, align 8
  %t51 = call i32 %t50(ptr %t47)
  %t52 = srem i32 %t51, 7
  %t53 = add nsw i32 %t46, %t52
  store i32 %t53, ptr %v45, align 4
  %t54 = load i32, ptr %v45, align 4
  %t55 = mul nsw i32 %t54, 3
  %t56 = load ptr, ptr %v46, align 8
  %t57 = load ptr, ptr %t56, align 8
  %t58 = getelementptr inbounds ptr, ptr %t57, i64 1
  %t59 = load ptr, ptr %t58, align 8
  %t60 = call ptr %t59(ptr %t56)
  %t61 = load ptr, ptr %v46, align 8
  %t62 = icmp eq ptr %t60, %t61
  %t63 = zext i1 %t62 to i32
  %t64 = add nsw i32 %t55, %t63
  store i32 %t64, ptr %v45, align 4
  br label %L9
L9:
  %t65 = load ptr, ptr %m3, align 8
  %t66 = getelementptr inbounds i8, ptr %t65, i64 8
  store ptr %t66, ptr %m3, align 8
  br label %L7
L10:
  store ptr %v42, ptr %v48, align 8
  %t67 = load ptr, ptr %v48, align 8
  %t68 = getelementptr inbounds i8, ptr %t67, i64 24
  %t69 = load ptr, ptr %t68, align 8
  %t70 = getelementptr inbounds i8, ptr %t69, i64 4
  %t71 = load i32, ptr %t70, align 4
  %t72 = sext i32 %t71 to i64
  %t73 = getelementptr inbounds i8, ptr %t68, i64 %t72
  %t74 = load ptr, ptr %t73, align 8
  %t75 = getelementptr inbounds ptr, ptr %t74, i64 4
  %t76 = load ptr, ptr %t75, align 8
  %t77 = call ptr %t76(ptr %t73)
  %t78 = load ptr, ptr %v48, align 8
  %t79 = icmp eq ptr %t77, %t78
  %t80 = zext i1 %t79 to i32
  %t81 = mul nsw i32 %t80, 100000
  %t82 = load ptr, ptr %v48, align 8
  %t83 = getelementptr inbounds i8, ptr %t82, i64 24
  %t84 = load ptr, ptr %t83, align 8
  %t85 = getelementptr inbounds i8, ptr %t84, i64 4
  %t86 = load i32, ptr %t85, align 4
  %t87 = sext i32 %t86 to i64
  %t88 = getelementptr inbounds i8, ptr %t83, i64 %t87
  %t89 = load ptr, ptr %t88, align 8
  %t90 = getelementptr inbounds ptr, ptr %t89, i64 4
  %t91 = load ptr, ptr %t90, align 8
  %t92 = call ptr %t91(ptr %t88)
  %t93 = getelementptr inbounds i8, ptr %t92, i64 32
  %t94 = load i32, ptr %t93, align 4
  %t95 = mul nsw i32 %t94, 1000000
  %t96 = add nsw i32 %t81, %t95
  %t97 = load i32, ptr %v45, align 4
  %t98 = add nsw i32 %t97, %t96
  store i32 %t98, ptr %v45, align 4
  store ptr %v43, ptr %v49, align 8
  %t99 = load ptr, ptr %v49, align 8
  %t100 = getelementptr inbounds i8, ptr %t99, i64 24
  %t101 = load ptr, ptr %t100, align 8
  %t102 = getelementptr inbounds i8, ptr %t101, i64 4
  %t103 = load i32, ptr %t102, align 4
  %t104 = sext i32 %t103 to i64
  %t105 = getelementptr inbounds i8, ptr %t100, i64 %t104
  %t106 = load ptr, ptr %t105, align 8
  %t107 = getelementptr inbounds ptr, ptr %t106, i64 5
  %t108 = load ptr, ptr %t107, align 8
  %t109 = call ptr %t108(ptr %t105)
  %t110 = getelementptr inbounds i8, ptr %t109, i64 24
  %t111 = load ptr, ptr %t110, align 8
  %t112 = getelementptr inbounds i8, ptr %t111, i64 4
  %t113 = load i32, ptr %t112, align 4
  %t114 = sext i32 %t113 to i64
  %t115 = getelementptr inbounds i8, ptr %t110, i64 %t114
  %t116 = load ptr, ptr %t115, align 8
  %t117 = getelementptr inbounds ptr, ptr %t116, i64 2
  %t118 = load ptr, ptr %t117, align 8
  %t119 = call i32 %t118(ptr %t115)
  %t120 = mul nsw i32 %t119, 10000000
  %t121 = load i32, ptr %v45, align 4
  %t122 = add nsw i32 %t121, %t120
  store i32 %t122, ptr %v45, align 4
  %t123 = load i32, ptr %v45, align 4
  %t124 = getelementptr inbounds i8, ptr %v43, i64 40
  %t125 = getelementptr inbounds i8, ptr %v43, i64 72
  call void @"??1VB@@UEAA@XZ"(ptr %t125)
  %t126 = getelementptr inbounds i8, ptr %v42, i64 40
  %t127 = getelementptr inbounds i8, ptr %v42, i64 64
  call void @"??1VB@@UEAA@XZ"(ptr %t127)
  %t128 = getelementptr inbounds i8, ptr %v41, i64 40
  call void @"??1VB@@UEAA@XZ"(ptr %t128)
  ret i32 %t123
}

define linkonce_odr dso_local ptr @"??0M1@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8M1@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_7VB@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 7, ptr %t2, align 4
  br label %L2
L2:
  store ptr @"??_7Pad@@6B@", ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  %t4 = sext i32 1 to i64
  store i64 %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = sext i32 2 to i64
  store i64 %t6, ptr %t5, align 8
  store ptr @"??_7M1@@6BPad@@@", ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 24
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr @"??_7M1@@6BVB@@@", ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %this, i64 32
  store i32 1, ptr %t13, align 4
  ret ptr %this
}

$"??0M1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Diamond@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_8Diamond@@7BM2@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8Diamond@@7BM1@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 64
  store ptr @"??_7VB@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 7, ptr %t3, align 4
  br label %L2
L2:
  %t4 = getelementptr inbounds i8, ptr %this, i64 40
  %t5 = call ptr @"??0M2@@QEAA@XZ"(ptr %t4, i32 0)
  %t6 = call ptr @"??0M1@@QEAA@XZ"(ptr %this, i32 0)
  store ptr @"??_7Diamond@@6BPad@@@", ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 40
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr @"??_7Diamond@@6B@", ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %this, i64 56
  store i32 9, ptr %t13, align 4
  ret ptr %this
}

$"??0Diamond@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Leaf@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_8Leaf@@7BM2@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8Leaf@@7BM1@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 72
  store ptr @"??_7VB@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 7, ptr %t3, align 4
  br label %L2
L2:
  %t4 = call ptr @"??0Diamond@@QEAA@XZ"(ptr %this, i32 0)
  store ptr @"??_7Leaf@@6BPad@@@", ptr %this, align 8
  %t5 = getelementptr inbounds i8, ptr %this, i64 40
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store ptr @"??_7Leaf@@6B@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %this, i64 64
  store i32 5, ptr %t11, align 4
  ret ptr %this
}

$"??0Leaf@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M2@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8M2@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7VB@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 7, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7M2@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 2, ptr %t7, align 4
  ret ptr %this
}

$"??0M2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1VB@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7VB@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1VB@@UEAA@XZ" = comdat any

@"??_7VB@@6B@" = linkonce_odr dso_local unnamed_addr constant [4 x ptr] [ptr @"?Me@VB@@UEAAPEAU1@XZ", ptr @"?MeRef@VB@@UEAAAEAU1@XZ", ptr @"?Q@VB@@UEAAHXZ", ptr @"??_GVB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7VB@@6B@" = comdat any

@"??_7Pad@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?P@Pad@@UEAAHXZ"], comdat, align 8

$"??_7Pad@@6B@" = comdat any

@"??_7M1@@6BPad@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?P@Pad@@UEAAHXZ"], comdat, align 8

$"??_7M1@@6BPad@@@" = comdat any

define linkonce_odr dso_local ptr @"?Me@M1@@QEAAPEAUVB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Me@M1@@UEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r1 = getelementptr inbounds i8, ptr %t1, i64 24
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
L2:
  ret ptr null
}

$"?Me@M1@@QEAAPEAUVB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?MeRef@M1@@QEAAAEAUVB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?MeRef@M1@@UEAAAEAU1@XZ"(ptr %t0)
  %r1 = getelementptr inbounds i8, ptr %t1, i64 24
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
}

$"?MeRef@M1@@QEAAAEAUVB@@XZ" = comdat any

@"??_7M1@@6BVB@@@" = linkonce_odr dso_local unnamed_addr constant [6 x ptr] [ptr @"?Me@M1@@QEAAPEAUVB@@XZ", ptr @"?MeRef@M1@@QEAAAEAUVB@@XZ", ptr @"?Q@M1@@UEAAHXZ", ptr @"??_GM1@@UEAAPEAXI@Z", ptr @"?Me@M1@@UEAAPEAU1@XZ", ptr @"?MeRef@M1@@UEAAAEAU1@XZ"], comdat, align 8

$"??_7M1@@6BVB@@@" = comdat any

@"??_7Diamond@@6BPad@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?P@Pad@@UEAAHXZ"], comdat, align 8

$"??_7Diamond@@6BPad@@@" = comdat any

define linkonce_odr dso_local ptr @"?Me@Diamond@@QEAAPEAUVB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Me@Diamond@@UEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r1 = getelementptr inbounds i8, ptr %t1, i64 40
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
L2:
  ret ptr null
}

$"?Me@Diamond@@QEAAPEAUVB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?MeRef@M1@@WBI@EAAAEAUVB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -24
  %t1 = call ptr @"?MeRef@M1@@UEAAAEAU1@XZ"(ptr %t0)
  %r1 = getelementptr inbounds i8, ptr %t1, i64 24
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
}

$"?MeRef@M1@@WBI@EAAAEAUVB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Me@Diamond@@QEAAPEAUM1@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Me@Diamond@@UEAAPEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?Me@Diamond@@QEAAPEAUM1@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?MeRef@M1@@WBI@EAAAEAU1@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -24
  %t1 = tail call ptr @"?MeRef@M1@@UEAAAEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?MeRef@M1@@WBI@EAAAEAU1@XZ" = comdat any

@"??_7Diamond@@6B@" = linkonce_odr dso_local unnamed_addr constant [7 x ptr] [ptr @"?Me@Diamond@@QEAAPEAUVB@@XZ", ptr @"?MeRef@M1@@WBI@EAAAEAUVB@@XZ", ptr @"?Q@Diamond@@UEAAHXZ", ptr @"??_GDiamond@@UEAAPEAXI@Z", ptr @"?Me@Diamond@@QEAAPEAUM1@@XZ", ptr @"?MeRef@M1@@WBI@EAAAEAU1@XZ", ptr @"?Me@Diamond@@UEAAPEAU1@XZ"], comdat, align 8

$"??_7Diamond@@6B@" = comdat any

@"??_7Leaf@@6BPad@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?P@Pad@@UEAAHXZ"], comdat, align 8

$"??_7Leaf@@6BPad@@@" = comdat any

define linkonce_odr dso_local ptr @"?Me@Diamond@@W7EAAPEAUVB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = call ptr @"?Me@Diamond@@UEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r1 = getelementptr inbounds i8, ptr %t1, i64 40
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
L2:
  ret ptr null
}

$"?Me@Diamond@@W7EAAPEAUVB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?MeRef@M1@@WCA@EAAAEAUVB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -32
  %t1 = call ptr @"?MeRef@M1@@UEAAAEAU1@XZ"(ptr %t0)
  %r1 = getelementptr inbounds i8, ptr %t1, i64 24
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
}

$"?MeRef@M1@@WCA@EAAAEAUVB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Me@Diamond@@W7EAAPEAUM1@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = call ptr @"?Me@Diamond@@UEAAPEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?Me@Diamond@@W7EAAPEAUM1@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?MeRef@M1@@WCA@EAAAEAU1@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -32
  %t1 = tail call ptr @"?MeRef@M1@@UEAAAEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?MeRef@M1@@WCA@EAAAEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Me@Diamond@@W7EAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"?Me@Diamond@@UEAAPEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?Me@Diamond@@W7EAAPEAU1@XZ" = comdat any

@"??_7Leaf@@6B@" = linkonce_odr dso_local unnamed_addr constant [7 x ptr] [ptr @"?Me@Diamond@@W7EAAPEAUVB@@XZ", ptr @"?MeRef@M1@@WCA@EAAAEAUVB@@XZ", ptr @"?Q@Leaf@@UEAAHXZ", ptr @"??_GLeaf@@UEAAPEAXI@Z", ptr @"?Me@Diamond@@W7EAAPEAUM1@@XZ", ptr @"?MeRef@M1@@WCA@EAAAEAU1@XZ", ptr @"?Me@Diamond@@W7EAAPEAU1@XZ"], comdat, align 8

$"??_7Leaf@@6B@" = comdat any

@"??_7M2@@6B@" = linkonce_odr dso_local unnamed_addr constant [4 x ptr] [ptr @"?Me@VB@@UEAAPEAU1@XZ", ptr @"?MeRef@VB@@UEAAAEAU1@XZ", ptr @"?Q@VB@@UEAAHXZ", ptr @"??_GM2@@UEAAPEAXI@Z"], comdat, align 8

$"??_7M2@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GVB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1VB@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GM1@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -40
  %t0 = getelementptr inbounds i8, ptr %start, i64 40
  call void @"??1VB@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 56)
  br label %L2
L2:
  ret ptr %start
}

$"??_GM1@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDiamond@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -64
  %t0 = getelementptr inbounds i8, ptr %start, i64 40
  %t1 = getelementptr inbounds i8, ptr %start, i64 64
  call void @"??1VB@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 80)
  br label %L2
L2:
  ret ptr %start
}

$"??_GDiamond@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GLeaf@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -72
  %t0 = getelementptr inbounds i8, ptr %start, i64 40
  %t1 = getelementptr inbounds i8, ptr %start, i64 72
  call void @"??1VB@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 88)
  br label %L2
L2:
  ret ptr %start
}

$"??_GLeaf@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GM2@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1VB@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GM2@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"?Me@VB@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Me@VB@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"?MeRef@VB@@UEAAAEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?MeRef@VB@@UEAAAEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Q@VB@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Q@VB@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?P@Pad@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i64, ptr %t4, align 8
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

$"?P@Pad@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Me@M1@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Me@M1@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"?MeRef@M1@@UEAAAEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?MeRef@M1@@UEAAAEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Q@M1@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 32
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 100, %t11
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

$"?Q@M1@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Me@Diamond@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -64
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Me@Diamond@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Q@Diamond@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -64
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 56
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 40
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t2, %t11
  ret i32 %t12
}

$"?Q@Diamond@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Q@Leaf@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -72
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 64
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Q@Leaf@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8M1@@7B@" = comdat any

@"??_8M1@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -24, i32 16], comdat, align 4

$"??_8Diamond@@7BM2@@@" = comdat any

@"??_8Diamond@@7BM2@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -40, i32 24], comdat, align 4

$"??_8Diamond@@7BM1@@@" = comdat any

@"??_8Diamond@@7BM1@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -24, i32 40], comdat, align 4

$"??_8Leaf@@7BM2@@@" = comdat any

@"??_8Leaf@@7BM2@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -40, i32 32], comdat, align 4

$"??_8Leaf@@7BM1@@@" = comdat any

@"??_8Leaf@@7BM1@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -24, i32 48], comdat, align 4

$"??_8M2@@7B@" = comdat any

@"??_8M2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

