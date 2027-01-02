target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?takes@@YAHP6AH_J@Z@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 1 to i64
  %t2 = call i32 %t0(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?over@@YAHP6AHFF@Z@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 1
}

define dso_local i32 @"?over@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"?m@S@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v57 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v64 = alloca [2 x ptr], align 8
  %v66 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca [1 x i8], align 1
  %v70 = alloca ptr, align 8
  %v72 = alloca [1 x i8], align 1
  store ptr @"??$g@D@@YAHD@Z", ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = trunc i32 0 to i8
  %t2 = call i32 %t0(i8 %t1)
  %t3 = icmp ne i32 %t2, 1
  br i1 %t3, label %L1, label %L2
L1:
  ret i32 1
L2:
  store ptr @"??$g@D@@YAHD@Z", ptr %v57, align 8
  %t4 = load ptr, ptr %v57, align 8
  %t5 = trunc i32 0 to i8
  %t6 = call i32 %t4(i8 %t5)
  %t7 = icmp ne i32 %t6, 1
  br i1 %t7, label %L3, label %L4
L3:
  ret i32 2
L4:
  store ptr @"??$g@H@@YAHH@Z", ptr %v59, align 8
  %t8 = load ptr, ptr %v59, align 8
  %t9 = call i32 %t8(i32 0)
  %t10 = icmp ne i32 %t9, 4
  br i1 %t10, label %L5, label %L6
L5:
  ret i32 3
L6:
  store ptr @"??$h@NF@@YAHNF@Z", ptr %v62, align 8
  %t11 = load ptr, ptr %v62, align 8
  %t12 = trunc i32 0 to i16
  %t13 = sitofp i32 0 to double
  %t14 = call i32 %t11(double %t13, i16 %t12)
  %t15 = icmp ne i32 %t14, 82
  br i1 %t15, label %L7, label %L8
L7:
  ret i32 4
L8:
  store ptr @"??$h@NF@@YAHNF@Z", ptr %v62, align 8
  %t16 = load ptr, ptr %v62, align 8
  %t17 = trunc i32 0 to i16
  %t18 = sitofp i32 0 to double
  %t19 = call i32 %t16(double %t18, i16 %t17)
  %t20 = icmp ne i32 %t19, 82
  br i1 %t20, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t21 = call i32 @"?takes@@YAHP6AH_J@Z@Z"(ptr @"??$g@_J@@YAH_J@Z")
  %t22 = icmp ne i32 %t21, 8
  br i1 %t22, label %L11, label %L12
L11:
  ret i32 7
L12:
  %t23 = call i32 @"?over@@YAHP6AHH@Z@Z"(ptr @"??$g@H@@YAHH@Z")
  %t24 = icmp ne i32 %t23, 104
  br i1 %t24, label %L13, label %L14
L13:
  ret i32 8
L14:
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 16, i1 false)
  store ptr @"??$g@D@@YAHD@Z", ptr %v64, align 8
  %t25 = getelementptr inbounds i8, ptr %v64, i64 8
  store ptr @"??$g@D@@YAHD@Z", ptr %t25, align 8
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %v64, i64 %t27
  %t29 = load ptr, ptr %t28, align 8
  %t30 = trunc i32 0 to i8
  %t31 = call i32 %t29(i8 %t30)
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %v64, i64 %t33
  %t35 = load ptr, ptr %t34, align 8
  %t36 = trunc i32 0 to i8
  %t37 = call i32 %t35(i8 %t36)
  %t38 = add nsw i32 %t31, %t37
  %t39 = icmp ne i32 %t38, 2
  br i1 %t39, label %L15, label %L16
L15:
  ret i32 10
L16:
  store ptr @"?s@S@@SAHH@Z", ptr %v66, align 8
  %t40 = load ptr, ptr %v66, align 8
  %t41 = call i32 %t40(i32 1)
  %t42 = icmp ne i32 %t41, 5
  br i1 %t42, label %L17, label %L18
L17:
  ret i32 11
L18:
  store ptr @"??$t@D@S@@QEAAHD@Z", ptr %v68, align 8
  %t43 = load ptr, ptr %v68, align 8
  %t44 = call i32 %t43(ptr %v69, i8 97)
  %t45 = icmp ne i32 %t44, 1
  br i1 %t45, label %L19, label %L20
L19:
  ret i32 12
L20:
  br i1 true, label %L21, label %L22
L21:
  br label %L23
L22:
  br label %L23
L23:
  %t46 = phi ptr [ @"??$g@_J@@YAH_J@Z", %L21 ], [ null, %L22 ]
  store ptr %t46, ptr %v70, align 8
  %t47 = load ptr, ptr %v70, align 8
  %t48 = sext i32 1 to i64
  %t49 = call i32 %t47(i64 %t48)
  %t50 = icmp ne i32 %t49, 8
  br i1 %t50, label %L24, label %L25
L24:
  ret i32 13
L25:
  store ptr %v69, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t51 = load i64, ptr %m0, align 8
  %t52 = call i32 @"??$app@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i64 %t51)
  %t53 = icmp ne i32 %t52, 7
  br i1 %t53, label %L26, label %L27
L26:
  ret i32 14
L27:
  %t54 = call i32 @"??BP@@QEBAHXZ"(ptr %v72)
  %t55 = icmp slt i32 %t54, 4
  %t56 = xor i1 %t55, true
  br i1 %t56, label %L29, label %L28
L28:
  %t57 = call i32 @"??BP@@QEBAHXZ"(ptr %v72)
  %t58 = icmp eq i32 %t57, 2
  br label %L29
L29:
  %t59 = phi i1 [ true, %L27 ], [ %t58, %L28 ]
  br i1 %t59, label %L30, label %L31
L30:
  ret i32 15
L31:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$g@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca i8, align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$g@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$g@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@NF@@YAHNF@Z"(double %a0, i16 %a1) comdat {
L0:
  %v17 = alloca double, align 8
  %v18 = alloca i16, align 2
  store double %a0, ptr %v17, align 8
  store i16 %a1, ptr %v18, align 2
  %t0 = sext i32 10 to i64
  %t1 = mul i64 8, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$h@NF@@YAHNF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca i64, align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$g@_J@@YAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@S@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret i32 5
}

$"?s@S@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@D@S@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v48, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$t@D@S@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?m@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$app@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v52 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v52, align 8
  %t0 = call i32 @"lambda.0"(ptr %v52)
  ret i32 %t0
}

$"??$app@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BP@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BP@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

