target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?numbers@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [1 x i8], align 1
  %m16 = alloca [1 x i8], align 1
  %v181 = alloca i32, align 4
  %v182 = alloca i32, align 4
  store i32 1, ptr %v181, align 4
  %t0 = call ptr @"??0?$Bound@$$CBH$02@@QEAA@AEAY02$$CBH@Z"(ptr %m0, ptr @"?numbers@@3QBHB")
  %t1 = call i32 @"?id@?$Bound@$$CBH$02@@QEAAHXZ"(ptr %m0)
  store i32 %t1, ptr %v182, align 4
  %t2 = load i32, ptr %v182, align 4
  %t3 = mul nsw i32 %t2, 3
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t4 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = call ptr @"??0?$Bound@$$CBH$01@@QEAA@AEAY01$$CBH@Z"(ptr %m1, ptr %m2)
  %t6 = call i32 @"?id@?$Bound@$$CBH$01@@QEAAHXZ"(ptr %m1)
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %v182, align 4
  %t8 = load i32, ptr %v182, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = call ptr @"??0?$Clause@_NH@@QEAA@_NH@Z"(ptr %m3, i1 zeroext true, i32 1)
  %t11 = call i32 @"?id@?$Clause@_NH@@QEAAHXZ"(ptr %m3)
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v182, align 4
  %t13 = load i32, ptr %v182, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = call ptr @"??0?$Head@_NH@@QEAA@_NH@Z"(ptr %m4, i1 zeroext true, i32 1)
  %t16 = call i32 @"?id@?$Head@_NH@@QEAAHXZ"(ptr %m4)
  %t17 = add nsw i32 %t14, %t16
  store i32 %t17, ptr %v182, align 4
  %t18 = load i32, ptr %v182, align 4
  %t19 = mul nsw i32 %t18, 3
  %t20 = call ptr @"??0?$Both@H_N@@QEAA@_NHH@Z"(ptr %m5, i1 zeroext true, i32 1, i32 0)
  %t21 = call i32 @"?id@?$Both@H_N@@QEAAHXZ"(ptr %m5)
  %t22 = add nsw i32 %t19, %t21
  store i32 %t22, ptr %v182, align 4
  %t23 = load i32, ptr %v182, align 4
  %t24 = mul nsw i32 %t23, 3
  %t25 = call ptr @"??0?$Same@H_N@@QEAA@_NHH@Z"(ptr %m6, i1 zeroext true, i32 1, i32 0)
  %t26 = call i32 @"?id@?$Same@H_N@@QEAAHXZ"(ptr %m6)
  %t27 = add nsw i32 %t24, %t26
  store i32 %t27, ptr %v182, align 4
  %t28 = load i32, ptr %v182, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = load i32, ptr %v181, align 4
  %t31 = call ptr @"??0?$Pack@H$$V@@QEAA@H@Z"(ptr %m7, i32 %t30)
  %t32 = call i32 @"?id@?$Pack@H$$V@@QEAAHXZ"(ptr %m7)
  %t33 = add nsw i32 %t29, %t32
  store i32 %t33, ptr %v182, align 4
  %t34 = load i32, ptr %v182, align 4
  %t35 = mul nsw i32 %t34, 3
  %t36 = load i32, ptr %v181, align 4
  %t37 = call ptr @"??0?$Default@HD@@QEAA@HH@Z"(ptr %m8, i32 %t36, i32 4)
  %t38 = call i32 @"?id@?$Default@HD@@QEAAHXZ"(ptr %m8)
  %t39 = add nsw i32 %t35, %t38
  store i32 %t39, ptr %v182, align 4
  %t40 = load i32, ptr %v182, align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = load i32, ptr %v181, align 4
  %t43 = trunc i32 %t42 to i8
  %t44 = call ptr @"??0?$Plain@D@@QEAA@D@Z"(ptr %m9, i8 %t43)
  %t45 = call i32 @"?id@?$Plain@D@@QEAAHXZ"(ptr %m9)
  %t46 = add nsw i32 %t41, %t45
  store i32 %t46, ptr %v182, align 4
  %t47 = load i32, ptr %v182, align 4
  %t48 = mul nsw i32 %t47, 3
  %t49 = call ptr @"??0?$Plain@_N@@QEAA@_N@Z"(ptr %m10, i1 zeroext true)
  %t50 = call i32 @"?id@?$Plain@_N@@QEAAHXZ"(ptr %m10)
  %t51 = add nsw i32 %t48, %t50
  store i32 %t51, ptr %v182, align 4
  %t52 = load i32, ptr %v182, align 4
  %t53 = mul nsw i32 %t52, 3
  %t54 = load i32, ptr %v181, align 4
  %t55 = trunc i32 %t54 to i8
  store i8 %t55, ptr %m12, align 1
  %t56 = call ptr @"??0?$Binds@D@@QEAA@$$QEADH@Z"(ptr %m11, ptr %m12, i32 0)
  %t57 = call i32 @"?id@?$Binds@D@@QEAAHXZ"(ptr %m11)
  %t58 = add nsw i32 %t53, %t57
  store i32 %t58, ptr %v182, align 4
  %t59 = load i32, ptr %v182, align 4
  %t60 = mul nsw i32 %t59, 3
  store i32 5, ptr %m14, align 4
  %t61 = call ptr @"??0?$Binds@H@@QEAA@$$QEAHH@Z"(ptr %m13, ptr %m14, i32 0)
  %t62 = call i32 @"?id@?$Binds@H@@QEAAHXZ"(ptr %m13)
  %t63 = add nsw i32 %t60, %t62
  store i32 %t63, ptr %v182, align 4
  %t64 = load i32, ptr %v182, align 4
  %t65 = mul nsw i32 %t64, 3
  %t66 = call ptr @"??0?$Copy@D@@QEAA@XZ"(ptr %m15)
  %t67 = call i32 @"?id@?$Copy@D@@QEAAHXZ"(ptr %m15)
  %t68 = add nsw i32 %t65, %t67
  store i32 %t68, ptr %v182, align 4
  %t69 = load i32, ptr %v182, align 4
  %t70 = mul nsw i32 %t69, 3
  %t71 = call ptr @"??0?$Copy@D@@QEAA@D@Z"(ptr %m16, i8 97)
  %t72 = call i32 @"?id@?$Copy@D@@QEAAHXZ"(ptr %m16)
  %t73 = add nsw i32 %t70, %t72
  store i32 %t73, ptr %v182, align 4
  %t74 = load i32, ptr %v182, align 4
  ret i32 %t74
}

define linkonce_odr dso_local ptr @"??0?$Bound@$$CBH$02@@QEAA@AEAY02$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Bound@$$CBH$02@@QEAA@AEAY02$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Bound@$$CBH$02@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

$"?id@?$Bound@$$CBH$02@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bound@$$CBH$01@@QEAA@AEAY01$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Bound@$$CBH$01@@QEAA@AEAY01$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Bound@$$CBH$01@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"?id@?$Bound@$$CBH$01@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Clause@_NH@@QEAA@_NH@Z"(ptr %this, i1 zeroext %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i8, align 1
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v56, align 1
  store i32 %a1, ptr %v57, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Clause@_NH@@QEAA@_NH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Clause@_NH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?id@?$Clause@_NH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Head@_NH@@QEAA@_NH@Z"(ptr %this, i1 zeroext %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca i8, align 1
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v71, align 1
  store i32 %a1, ptr %v72, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Head@_NH@@QEAA@_NH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Head@_NH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?id@?$Head@_NH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Both@H_N@@QEAA@_NHH@Z"(ptr %this, i1 zeroext %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca i8, align 1
  %v90 = alloca i32, align 4
  %v91 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v89, align 1
  store i32 %a1, ptr %v90, align 4
  store i32 %a2, ptr %v91, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Both@H_N@@QEAA@_NHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Both@H_N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 1, 10
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

$"?id@?$Both@H_N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Same@H_N@@QEAA@_NHH@Z"(ptr %this, i1 zeroext %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v108 = alloca i8, align 1
  %v109 = alloca i32, align 4
  %v110 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v108, align 1
  store i32 %a1, ptr %v109, align 4
  store i32 %a2, ptr %v110, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Same@H_N@@QEAA@_NHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Same@H_N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 1, 10
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

$"?id@?$Same@H_N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pack@H$$V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v124 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v124, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Pack@H$$V@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Pack@H$$V@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 1, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 0
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?id@?$Pack@H$$V@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Default@HD@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v138 = alloca i32, align 4
  %v139 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v138, align 4
  store i32 %a1, ptr %v139, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Default@HD@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Default@HD@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 1, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?id@?$Default@HD@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Plain@D@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v152 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v152, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Plain@D@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Plain@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?id@?$Plain@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Plain@_N@@QEAA@_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v152 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v152, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Plain@_N@@QEAA@_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Plain@_N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?id@?$Plain@_N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Binds@D@@QEAA@$$QEADH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v163, align 8
  store i32 %a1, ptr %v164, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Binds@D@@QEAA@$$QEADH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Binds@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?id@?$Binds@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Binds@H@@QEAA@$$QEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v163, align 8
  store i32 %a1, ptr %v164, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Binds@H@@QEAA@$$QEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Binds@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?id@?$Binds@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Copy@D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Copy@D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?id@?$Copy@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?id@?$Copy@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Copy@D@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v176 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v176, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Copy@D@@QEAA@D@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

