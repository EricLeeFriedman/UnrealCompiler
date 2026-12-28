target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v55 = alloca [48 x i8], align 8
  %v56 = alloca [56 x i8], align 8
  %v57 = alloca [64 x i8], align 8
  %v58 = alloca [48 x i8], align 8
  %v59 = alloca [4 x ptr], align 8
  %v60 = alloca i32, align 4
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr @"??_7X@@6B@", ptr %v55, align 8
  %t0 = getelementptr inbounds i8, ptr %v55, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 8, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 9, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v55, i64 24
  store ptr @"??_7A@@6B@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 1, ptr %t4, align 4
  store ptr @"??_7B@@6BX@@@", ptr %v55, align 8
  %t5 = getelementptr inbounds i8, ptr %v55, i64 24
  store ptr @"??_7B@@6BA@@@", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %v55, i64 40
  store i32 2, ptr %t6, align 4
  store ptr @"??_7X@@6B@", ptr %v56, align 8
  %t7 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 12, i1 false)
  store i32 7, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 8, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 9, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v56, i64 24
  store ptr @"??_7A@@6B@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store i32 1, ptr %t11, align 4
  store ptr @"??_7B@@6BX@@@", ptr %v56, align 8
  %t12 = getelementptr inbounds i8, ptr %v56, i64 24
  store ptr @"??_7B@@6BA@@@", ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %v56, i64 40
  store i32 2, ptr %t13, align 4
  store ptr @"??_7C@@6BX@@@", ptr %v56, align 8
  %t14 = getelementptr inbounds i8, ptr %v56, i64 24
  store ptr @"??_7C@@6BA@@@", ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %v56, i64 48
  store i32 3, ptr %t15, align 4
  store ptr @"??_7X@@6B@", ptr %v57, align 8
  %t16 = getelementptr inbounds i8, ptr %v57, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t16, i8 0, i64 12, i1 false)
  store i32 7, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  store i32 8, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %t16, i64 8
  store i32 9, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %v57, i64 24
  store ptr @"??_7A@@6B@", ptr %t19, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store i32 1, ptr %t20, align 4
  store ptr @"??_7B@@6BX@@@", ptr %v57, align 8
  %t21 = getelementptr inbounds i8, ptr %v57, i64 24
  store ptr @"??_7B@@6BA@@@", ptr %t21, align 8
  %t22 = getelementptr inbounds i8, ptr %v57, i64 40
  store i32 2, ptr %t22, align 4
  store ptr @"??_7C@@6BX@@@", ptr %v57, align 8
  %t23 = getelementptr inbounds i8, ptr %v57, i64 24
  store ptr @"??_7C@@6BA@@@", ptr %t23, align 8
  %t24 = getelementptr inbounds i8, ptr %v57, i64 48
  store i32 3, ptr %t24, align 4
  store ptr @"??_7D@@6BX@@@", ptr %v57, align 8
  %t25 = getelementptr inbounds i8, ptr %v57, i64 24
  store ptr @"??_7D@@6BA@@@", ptr %t25, align 8
  %t26 = getelementptr inbounds i8, ptr %v57, i64 56
  store i32 4, ptr %t26, align 4
  %t27 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v58)
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 32, i1 false)
  %t28 = icmp eq ptr %v55, null
  %t29 = getelementptr inbounds i8, ptr %v55, i64 24
  %t30 = select i1 %t28, ptr null, ptr %t29
  store ptr %t30, ptr %v59, align 8
  %t31 = getelementptr inbounds i8, ptr %v59, i64 8
  %t32 = icmp eq ptr %v56, null
  %t33 = getelementptr inbounds i8, ptr %v56, i64 24
  %t34 = select i1 %t32, ptr null, ptr %t33
  store ptr %t34, ptr %t31, align 8
  %t35 = getelementptr inbounds i8, ptr %v59, i64 16
  %t36 = icmp eq ptr %v57, null
  %t37 = getelementptr inbounds i8, ptr %v57, i64 24
  %t38 = select i1 %t36, ptr null, ptr %t37
  store ptr %t38, ptr %t35, align 8
  %t39 = getelementptr inbounds i8, ptr %v59, i64 24
  %t40 = icmp eq ptr %v58, null
  %t41 = getelementptr inbounds i8, ptr %v58, i64 24
  %t42 = select i1 %t40, ptr null, ptr %t41
  store ptr %t42, ptr %t39, align 8
  store i32 0, ptr %v60, align 4
  store ptr %v59, ptr %m0, align 8
  %t43 = getelementptr inbounds i8, ptr %v59, i64 32
  store ptr %t43, ptr %m1, align 8
  br label %L1
L1:
  %t44 = load ptr, ptr %m0, align 8
  %t45 = load ptr, ptr %m1, align 8
  %t46 = icmp ne ptr %t44, %t45
  br i1 %t46, label %L2, label %L4
L2:
  %t47 = load ptr, ptr %m0, align 8
  %t48 = load ptr, ptr %t47, align 8
  store ptr %t48, ptr %v61, align 8
  %t49 = load ptr, ptr %v61, align 8
  %t50 = load ptr, ptr %t49, align 8
  %t51 = getelementptr inbounds ptr, ptr %t50, i64 0
  %t52 = load ptr, ptr %t51, align 8
  %t53 = call ptr %t52(ptr %t49)
  store ptr %t53, ptr %v62, align 8
  %t54 = load i32, ptr %v60, align 4
  %t55 = mul nsw i32 %t54, 3
  %t56 = load ptr, ptr %v62, align 8
  %t57 = icmp ne ptr %t56, null
  br i1 %t57, label %L5, label %L6
L5:
  %t58 = load ptr, ptr %v62, align 8
  %t59 = load ptr, ptr %t58, align 8
  %t60 = getelementptr inbounds ptr, ptr %t59, i64 2
  %t61 = load ptr, ptr %t60, align 8
  %t62 = call i32 %t61(ptr %t58)
  br label %L7
L6:
  %t63 = sub nsw i32 0, 1
  br label %L7
L7:
  %t64 = phi i32 [ %t62, %L5 ], [ %t63, %L6 ]
  %t65 = add nsw i32 %t55, %t64
  store i32 %t65, ptr %v60, align 4
  %t66 = load ptr, ptr %v61, align 8
  %t67 = load ptr, ptr %t66, align 8
  %t68 = getelementptr inbounds ptr, ptr %t67, i64 1
  %t69 = load ptr, ptr %t68, align 8
  %t70 = call ptr %t69(ptr %t66)
  store ptr %t70, ptr %v63, align 8
  %t71 = load i32, ptr %v60, align 4
  %t72 = mul nsw i32 %t71, 5
  %t73 = load ptr, ptr %v63, align 8
  %t74 = load ptr, ptr %t73, align 8
  %t75 = getelementptr inbounds ptr, ptr %t74, i64 2
  %t76 = load ptr, ptr %t75, align 8
  %t77 = call i32 %t76(ptr %t73)
  %t78 = add nsw i32 %t72, %t77
  store i32 %t78, ptr %v60, align 4
  %t79 = load ptr, ptr %v62, align 8
  %t80 = load ptr, ptr %v61, align 8
  %t81 = icmp eq ptr %t79, %t80
  %t82 = zext i1 %t81 to i32
  %t83 = mul nsw i32 %t82, 1000
  %t84 = load i32, ptr %v60, align 4
  %t85 = add nsw i32 %t84, %t83
  store i32 %t85, ptr %v60, align 4
  br label %L3
L3:
  %t86 = load ptr, ptr %m0, align 8
  %t87 = getelementptr inbounds i8, ptr %t86, i64 8
  store ptr %t87, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v56, ptr %v64, align 8
  %t88 = load ptr, ptr %v64, align 8
  %t89 = getelementptr inbounds i8, ptr %t88, i64 24
  %t90 = load ptr, ptr %t89, align 8
  %t91 = getelementptr inbounds ptr, ptr %t90, i64 4
  %t92 = load ptr, ptr %t91, align 8
  %t93 = call ptr %t92(ptr %t89)
  %t94 = getelementptr inbounds i8, ptr %t93, i64 40
  %t95 = load i32, ptr %t94, align 4
  %t96 = mul nsw i32 %t95, 7
  %t97 = load ptr, ptr %v64, align 8
  %t98 = getelementptr inbounds i8, ptr %t97, i64 24
  %t99 = load ptr, ptr %t98, align 8
  %t100 = getelementptr inbounds ptr, ptr %t99, i64 5
  %t101 = load ptr, ptr %t100, align 8
  %t102 = call ptr %t101(ptr %t98)
  %t103 = getelementptr inbounds i8, ptr %t102, i64 40
  %t104 = load i32, ptr %t103, align 4
  %t105 = mul nsw i32 %t104, 3
  %t106 = add nsw i32 %t96, %t105
  %t107 = load i32, ptr %v60, align 4
  %t108 = add nsw i32 %t107, %t106
  store i32 %t108, ptr %v60, align 4
  store ptr %v55, ptr %v65, align 8
  %t109 = load ptr, ptr %v65, align 8
  %t110 = load ptr, ptr %t109, align 8
  %t111 = getelementptr inbounds ptr, ptr %t110, i64 0
  %t112 = load ptr, ptr %t111, align 8
  %t113 = call ptr %t112(ptr %t109)
  %t114 = load ptr, ptr %t113, align 8
  %t115 = getelementptr inbounds ptr, ptr %t114, i64 1
  %t116 = load ptr, ptr %t115, align 8
  %t117 = call i32 %t116(ptr %t113)
  %t118 = load i32, ptr %v60, align 4
  %t119 = add nsw i32 %t118, %t117
  store i32 %t119, ptr %v60, align 4
  %t120 = icmp eq ptr %v58, null
  %t121 = getelementptr inbounds i8, ptr %v58, i64 24
  %t122 = select i1 %t120, ptr null, ptr %t121
  store ptr %t122, ptr %v66, align 8
  %t123 = load ptr, ptr %v66, align 8
  %t124 = load ptr, ptr %t123, align 8
  %t125 = getelementptr inbounds ptr, ptr %t124, i64 0
  %t126 = load ptr, ptr %t125, align 8
  %t127 = call ptr %t126(ptr %t123)
  %t128 = load ptr, ptr %t127, align 8
  %t129 = getelementptr inbounds ptr, ptr %t128, i64 2
  %t130 = load ptr, ptr %t129, align 8
  %t131 = call i32 %t130(ptr %t127)
  %t132 = mul nsw i32 %t131, 11
  %t133 = load i32, ptr %v60, align 4
  %t134 = add nsw i32 %t133, %t132
  store i32 %t134, ptr %v60, align 4
  %t135 = load i32, ptr %v60, align 4
  %t136 = getelementptr inbounds i8, ptr %v58, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t136)
  call void @"??1X@@UEAA@XZ"(ptr %v58)
  %t137 = getelementptr inbounds i8, ptr %v57, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t137)
  call void @"??1X@@UEAA@XZ"(ptr %v57)
  %t138 = getelementptr inbounds i8, ptr %v56, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t138)
  call void @"??1X@@UEAA@XZ"(ptr %v56)
  %t139 = getelementptr inbounds i8, ptr %v55, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t139)
  call void @"??1X@@UEAA@XZ"(ptr %v55)
  ret i32 %t135
}

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7X@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 7, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 8, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 9, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 24
  %t5 = sext i32 55 to i64
  %t6 = call ptr @"??0?$TWrap@_J@@QEAA@_J@Z"(ptr %t4, i64 %t5)
  store ptr @"??_7Holder@@6BX@@@", ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_7Holder@@6B?$TWrap@_J@@@", ptr %t7, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1A@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1X@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7X@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1X@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TWrap@_J@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  store ptr @"??_7?$TWrap@_J@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i64, ptr %v46, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TWrap@_J@@QEAA@_J@Z" = comdat any

@"??_7X@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?Xs@X@@UEAAPEAU1@XZ", ptr @"?XId@X@@UEAAHXZ", ptr @"??_GX@@UEAAPEAXI@Z"], comdat, align 8

$"??_7X@@6B@" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [4 x ptr] [ptr @"?Get@A@@UEAAPEAU1@XZ", ptr @"?Ref@A@@UEAAAEAU1@XZ", ptr @"?Id@A@@UEBAHXZ", ptr @"??_GA@@UEAAPEAXI@Z"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7B@@6BX@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?Xs@B@@UEAAPEAUX@@XZ", ptr @"?XId@X@@UEAAHXZ", ptr @"??_GB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7B@@6BX@@@" = comdat any

define linkonce_odr dso_local ptr @"?Get@B@@QEAAPEAUA@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Get@B@@UEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r7 = getelementptr inbounds i8, ptr %t1, i64 24
  ret ptr %r7
L2:
  ret ptr null
}

$"?Get@B@@QEAAPEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Ref@B@@QEAAAEAUA@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Ref@B@@UEAAAEAU1@XZ"(ptr %t0)
  %r7 = getelementptr inbounds i8, ptr %t1, i64 24
  ret ptr %r7
}

$"?Ref@B@@QEAAAEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_EB@@WBI@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -24
  %t1 = tail call ptr @"??_GB@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EB@@WBI@EAAPEAXI@Z" = comdat any

@"??_7B@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [6 x ptr] [ptr @"?Get@B@@QEAAPEAUA@@XZ", ptr @"?Ref@B@@QEAAAEAUA@@XZ", ptr @"?Id@B@@UEBAHXZ", ptr @"??_EB@@WBI@EAAPEAXI@Z", ptr @"?Get@B@@UEAAPEAU1@XZ", ptr @"?Ref@B@@UEAAAEAU1@XZ"], comdat, align 8

$"??_7B@@6BA@@@" = comdat any

@"??_7C@@6BX@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?Xs@B@@UEAAPEAUX@@XZ", ptr @"?XId@X@@UEAAHXZ", ptr @"??_GC@@UEAAPEAXI@Z"], comdat, align 8

$"??_7C@@6BX@@@" = comdat any

define linkonce_odr dso_local ptr @"?Get@C@@QEAAPEAUA@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Get@C@@MEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r7 = getelementptr inbounds i8, ptr %t1, i64 24
  ret ptr %r7
L2:
  ret ptr null
}

$"?Get@C@@QEAAPEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Ref@C@@QEAAAEAUA@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Ref@C@@UEAAAEAU1@XZ"(ptr %t0)
  %r7 = getelementptr inbounds i8, ptr %t1, i64 24
  ret ptr %r7
}

$"?Ref@C@@QEAAAEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_EC@@WBI@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -24
  %t1 = tail call ptr @"??_GC@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EC@@WBI@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@C@@IEAAPEAUB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Get@C@@MEAAPEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?Get@C@@IEAAPEAUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Ref@C@@QEAAAEAUB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Ref@C@@UEAAAEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?Ref@C@@QEAAAEAUB@@XZ" = comdat any

@"??_7C@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [8 x ptr] [ptr @"?Get@C@@QEAAPEAUA@@XZ", ptr @"?Ref@C@@QEAAAEAUA@@XZ", ptr @"?Id@C@@UEBAHXZ", ptr @"??_EC@@WBI@EAAPEAXI@Z", ptr @"?Get@C@@IEAAPEAUB@@XZ", ptr @"?Ref@C@@QEAAAEAUB@@XZ", ptr @"?Get@C@@MEAAPEAU1@XZ", ptr @"?Ref@C@@UEAAAEAU1@XZ"], comdat, align 8

$"??_7C@@6BA@@@" = comdat any

@"??_7D@@6BX@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?Xs@B@@UEAAPEAUX@@XZ", ptr @"?XId@X@@UEAAHXZ", ptr @"??_GD@@UEAAPEAXI@Z"], comdat, align 8

$"??_7D@@6BX@@@" = comdat any

define linkonce_odr dso_local ptr @"?Get@D@@QEAAPEAUA@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Get@D@@UEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r7 = getelementptr inbounds i8, ptr %t1, i64 24
  ret ptr %r7
L2:
  ret ptr null
}

$"?Get@D@@QEAAPEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_ED@@WBI@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -24
  %t1 = tail call ptr @"??_GD@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ED@@WBI@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@D@@QEAAPEAUB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Get@D@@UEAAPEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?Get@D@@QEAAPEAUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@D@@QEAAPEAUC@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Get@D@@UEAAPEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?Get@D@@QEAAPEAUC@@XZ" = comdat any

@"??_7D@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [9 x ptr] [ptr @"?Get@D@@QEAAPEAUA@@XZ", ptr @"?Ref@C@@QEAAAEAUA@@XZ", ptr @"?Id@C@@UEBAHXZ", ptr @"??_ED@@WBI@EAAPEAXI@Z", ptr @"?Get@D@@QEAAPEAUB@@XZ", ptr @"?Ref@C@@QEAAAEAUB@@XZ", ptr @"?Get@D@@QEAAPEAUC@@XZ", ptr @"?Ref@C@@UEAAAEAU1@XZ", ptr @"?Get@D@@UEAAPEAU1@XZ"], comdat, align 8

$"??_7D@@6BA@@@" = comdat any

@"??_7Holder@@6BX@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?Xs@X@@UEAAPEAU1@XZ", ptr @"?XId@X@@UEAAHXZ", ptr @"??_GHolder@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Holder@@6BX@@@" = comdat any

define linkonce_odr dso_local ptr @"?Get@Holder@@QEAAPEAUA@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Get@Holder@@UEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r7 = getelementptr inbounds i8, ptr %t1, i64 24
  ret ptr %r7
L2:
  ret ptr null
}

$"?Get@Holder@@QEAAPEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_EHolder@@WBI@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -24
  %t1 = tail call ptr @"??_GHolder@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EHolder@@WBI@EAAPEAXI@Z" = comdat any

@"??_7Holder@@6B?$TWrap@_J@@@" = linkonce_odr dso_local unnamed_addr constant [5 x ptr] [ptr @"?Get@Holder@@QEAAPEAUA@@XZ", ptr @"?Ref@A@@UEAAAEAU1@XZ", ptr @"?Id@?$TWrap@_J@@UEBAHXZ", ptr @"??_EHolder@@WBI@EAAPEAXI@Z", ptr @"?Get@Holder@@UEAAPEAU1@XZ"], comdat, align 8

$"??_7Holder@@6B?$TWrap@_J@@@" = comdat any

@"??_7?$TWrap@_J@@6B@" = linkonce_odr dso_local unnamed_addr constant [4 x ptr] [ptr @"?Get@?$TWrap@_J@@UEAAPEAU1@XZ", ptr @"?Ref@A@@UEAAAEAU1@XZ", ptr @"?Id@?$TWrap@_J@@UEBAHXZ", ptr @"??_G?$TWrap@_J@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$TWrap@_J@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GX@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1X@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GX@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  call void @"??1X@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 48)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  call void @"??1X@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 56)
  br label %L2
L2:
  ret ptr %this
}

$"??_GC@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  call void @"??1X@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 64)
  br label %L2
L2:
  ret ptr %this
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GHolder@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  call void @"??1X@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 48)
  br label %L2
L2:
  ret ptr %this
}

$"??_GHolder@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TWrap@_J@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TWrap@_J@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"?Xs@X@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Xs@X@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?XId@X@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?XId@X@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@A@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Get@A@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Ref@A@@UEAAAEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Ref@A@@UEAAAEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Id@A@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Id@A@@UEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Xs@B@@UEAAPEAUX@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Xs@B@@UEAAPEAUX@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@B@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Get@B@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Ref@B@@UEAAAEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Ref@B@@UEAAAEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Id@B@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 40
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

$"?Id@B@@UEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@C@@MEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Get@C@@MEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Ref@C@@UEAAAEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Ref@C@@UEAAAEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Id@C@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  ret i32 %t3
}

$"?Id@C@@UEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@D@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  ret ptr null
}

$"?Get@D@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@Holder@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Get@Holder@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Id@?$TWrap@_J@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i64, ptr %t1, align 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?Id@?$TWrap@_J@@UEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$TWrap@_J@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Get@?$TWrap@_J@@UEAAPEAU1@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

