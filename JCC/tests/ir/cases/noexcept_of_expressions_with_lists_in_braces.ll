target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?throws@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?never@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?plain@@YAHUP@@@Z"(i64 %a0) {
L0:
  %v73 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v73, align 4
  ret i32 0
}

define dso_local i32 @"?refers@@YAHAEBUP@@@Z"(ptr %a0) {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  ret i32 0
}

define dso_local i32 @"?nested@@YAHUNested@@@Z"(ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  ret i32 0
}

define dso_local i32 @"?loud@@YAHULoud@@@Z"(ptr %a0) {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  ret i32 0
}

define dso_local i32 @"?quiet@@YAHUQuiet@@@Z"(i32 %a0) {
L0:
  %v81 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v81, align 4
  ret i32 0
}

define dso_local i32 @"?ends@@YAHUEnds@@@Z"(i32 %a0) {
L0:
  %v83 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  call void @"??1Ends@@QEAA@XZ"(ptr %v83)
  ret i32 0
}

define dso_local i32 @"?number@@YAHH@Z"(i32 %a0) {
L0:
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  ret i32 0
}

define dso_local i32 @"?numbers@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  ret i32 0
}

define dso_local i32 @"?louds@@YAHV?$initializer_list@ULoud@@@std@@@Z"(ptr %a0) {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  ret i32 0
}

define dso_local i32 @"?row@@YAHAEAY01$$CBH@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  ret i32 0
}

define dso_local i32 @"?loud_row@@YAHAEAY01$$CBULoud@@@Z"(ptr %a0) {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  ret i32 0
}

define dso_local i32 @"?defaulted@@YAHUDefaulted@@@Z"(i64 %a0) {
L0:
  %v95 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v95, align 4
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v102 = alloca [28 x i8], align 1
  %v103 = alloca i32, align 4
  %v104 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v102, i8 0, i64 28, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v102, align 1
  %t1 = getelementptr inbounds i8, ptr %v102, i64 1
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v102, i64 2
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v102, i64 3
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v102, i64 4
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v102, i64 5
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v102, i64 6
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v102, i64 7
  %t14 = zext i1 true to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v102, i64 8
  %t16 = zext i1 true to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v102, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v102, i64 10
  %t20 = zext i1 false to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v102, i64 11
  %t22 = zext i1 true to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v102, i64 12
  %t24 = zext i1 true to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = getelementptr inbounds i8, ptr %v102, i64 13
  %t26 = zext i1 true to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = getelementptr inbounds i8, ptr %v102, i64 14
  %t28 = zext i1 false to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = getelementptr inbounds i8, ptr %v102, i64 15
  %t30 = zext i1 true to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = getelementptr inbounds i8, ptr %v102, i64 16
  %t32 = zext i1 true to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = getelementptr inbounds i8, ptr %v102, i64 17
  %t34 = zext i1 false to i8
  store i8 %t34, ptr %t33, align 1
  %t35 = getelementptr inbounds i8, ptr %v102, i64 18
  %t36 = zext i1 true to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v102, i64 19
  %t38 = zext i1 false to i8
  store i8 %t38, ptr %t37, align 1
  %t39 = getelementptr inbounds i8, ptr %v102, i64 20
  %t40 = zext i1 true to i8
  store i8 %t40, ptr %t39, align 1
  %t41 = getelementptr inbounds i8, ptr %v102, i64 21
  %t42 = zext i1 true to i8
  store i8 %t42, ptr %t41, align 1
  %t43 = getelementptr inbounds i8, ptr %v102, i64 22
  %t44 = zext i1 false to i8
  store i8 %t44, ptr %t43, align 1
  %t45 = getelementptr inbounds i8, ptr %v102, i64 23
  %t46 = zext i1 false to i8
  store i8 %t46, ptr %t45, align 1
  %t47 = getelementptr inbounds i8, ptr %v102, i64 24
  %t48 = zext i1 true to i8
  store i8 %t48, ptr %t47, align 1
  %t49 = getelementptr inbounds i8, ptr %v102, i64 25
  %t50 = zext i1 false to i8
  store i8 %t50, ptr %t49, align 1
  %t51 = getelementptr inbounds i8, ptr %v102, i64 26
  %t52 = zext i1 false to i8
  store i8 %t52, ptr %t51, align 1
  %t53 = getelementptr inbounds i8, ptr %v102, i64 27
  %t54 = zext i1 true to i8
  store i8 %t54, ptr %t53, align 1
  store i32 0, ptr %v103, align 4
  store ptr %v102, ptr %m0, align 8
  %t55 = getelementptr inbounds i8, ptr %v102, i64 28
  store ptr %t55, ptr %m1, align 8
  br label %L1
L1:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = load ptr, ptr %m1, align 8
  %t58 = icmp ne ptr %t56, %t57
  br i1 %t58, label %L2, label %L4
L2:
  %t59 = load ptr, ptr %m0, align 8
  %t60 = load i8, ptr %t59, align 1
  %t61 = trunc i8 %t60 to i1
  %t62 = zext i1 %t61 to i8
  store i8 %t62, ptr %v104, align 1
  %t63 = load i32, ptr %v103, align 4
  %t64 = mul nsw i32 %t63, 2
  %t65 = load i8, ptr %v104, align 1
  %t66 = trunc i8 %t65 to i1
  %t67 = zext i1 %t66 to i32
  %t68 = add nsw i32 %t64, %t67
  %t69 = srem i32 %t68, 1000003
  store i32 %t69, ptr %v103, align 4
  br label %L3
L3:
  %t70 = load ptr, ptr %m0, align 8
  %t71 = getelementptr inbounds i8, ptr %t70, i64 1
  store ptr %t71, ptr %m0, align 8
  br label %L1
L4:
  %t72 = load i32, ptr %v103, align 4
  %t73 = mul nsw i32 %t72, 10
  %t74 = call i32 @"??$count@H@@YAHH@Z"(i32 1)
  %t75 = add nsw i32 %t73, %t74
  ret i32 %t75
}

define linkonce_odr dso_local void @"??1Ends@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ends@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$count@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v106 = alloca i32, align 4
  store i32 %a0, ptr %v106, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$count@H@@YAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

