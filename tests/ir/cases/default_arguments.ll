target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?scale@N@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  store i32 %a1, ptr %v14, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?plain@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  store i32 %a2, ptr %v18, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load i32, ptr %v17, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v18, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?with_object@@YAHHUPoint@@@Z"(i32 %a0, i64 %a1) {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v24, align 4
  store i64 %a1, ptr %v25, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = load i32, ptr %v25, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = getelementptr inbounds i8, ptr %v25, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 7, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 8, i1 false)
  store double 0x3FF8000000000000, ptr %v56, align 8
  %t0 = call ptr @"??0Counter@@QEAA@H@Z"(ptr %v57, i32 5)
  call void @"?add@Counter@@QEAAXH@Z"(ptr %v57, i32 1)
  call void @"?add@Counter@@QEAAXH@Z"(ptr %v57, i32 10)
  %t1 = call ptr @"??0Counter@@QEAA@H@Z"(ptr %v58, i32 100)
  %t2 = call i32 @"?plain@@YAHHHH@Z"(i32 1, i32 10, i32 100)
  %t3 = call i32 @"?plain@@YAHHHH@Z"(i32 1, i32 2, i32 100)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?plain@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?scale@N@@YAHHH@Z"(i32 5, i32 3)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?scale@N@@YAHHH@Z"(i32 5, i32 2)
  %t10 = add nsw i32 %t8, %t9
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 4, ptr %m0, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t11, align 4
  %t12 = load i64, ptr %m0, align 4
  %t13 = call i32 @"?with_object@@YAHHUPoint@@@Z"(i32 1, i64 %t12)
  %t14 = add nsw i32 %t10, %t13
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t15 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 1, ptr %t15, align 4
  %t16 = load i64, ptr %m1, align 4
  %t17 = call i32 @"?with_object@@YAHHUPoint@@@Z"(i32 2, i64 %t16)
  %t18 = add nsw i32 %t14, %t17
  %t19 = call i32 @"?get@?$Box@H@@QEBAHH@Z"(ptr %v55, i32 2)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?get@?$Box@H@@QEBAHH@Z"(ptr %v55, i32 10)
  %t22 = add nsw i32 %t20, %t21
  %t23 = sitofp i32 2 to double
  %t24 = call double @"?get@?$Box@N@@QEBANN@Z"(ptr %v56, double %t23)
  %t25 = sitofp i32 10 to double
  %t26 = fmul double %t24, %t25
  %t27 = fptosi double %t26 to i32
  %t28 = add nsw i32 %t22, %t27
  %t29 = trunc i64 1 to i32
  %t30 = call i32 @"?size@?$Box@D@@SAHH@Z"(i32 %t29)
  %t31 = add nsw i32 %t28, %t30
  %t32 = trunc i64 8 to i32
  %t33 = call i32 @"?size@?$Box@_J@@SAHH@Z"(i32 %t32)
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"?size@?$Box@H@@SAHH@Z"(i32 1)
  %t36 = add nsw i32 %t34, %t35
  %t37 = call i32 @"??$twice@H@@YAHHH@Z"(i32 4, i32 2)
  %t38 = add nsw i32 %t36, %t37
  %t39 = sitofp i32 2 to double
  %t40 = call double @"??$twice@N@@YANNN@Z"(double 0x4004000000000000, double %t39)
  %t41 = fptosi double %t40 to i32
  %t42 = add nsw i32 %t38, %t41
  %t43 = call i32 @"??$twice@H@@YAHHH@Z"(i32 3, i32 3)
  %t44 = add nsw i32 %t42, %t43
  %t45 = call i32 @"?get@Counter@@QEBAH_N@Z"(ptr %v57, i1 zeroext false)
  %t46 = add nsw i32 %t44, %t45
  %t47 = call i32 @"?get@Counter@@QEBAH_N@Z"(ptr %v57, i1 zeroext true)
  %t48 = add nsw i32 %t46, %t47
  %t49 = call i32 @"?get@Counter@@QEBAH_N@Z"(ptr %v58, i1 zeroext false)
  %t50 = add nsw i32 %t48, %t49
  %t51 = sext i32 3 to i64
  %t52 = call i64 @"??$as@_J@?$Box@H@@QEBA_J_J@Z"(ptr %v55, i64 %t51)
  %t53 = trunc i64 %t52 to i32
  %t54 = add nsw i32 %t50, %t53
  %t55 = sitofp i32 3 to float
  %t56 = call float @"??$as@M@?$Box@N@@QEBAMM@Z"(ptr %v56, float %t55)
  %t57 = sitofp i32 10 to float
  %t58 = fmul float %t56, %t57
  %t59 = fptosi float %t58 to i32
  %t60 = add nsw i32 %t54, %t59
  ret i32 %t60
}

define linkonce_odr dso_local ptr @"??0Counter@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v52, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counter@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?add@Counter@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?add@Counter@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Box@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@?$Box@H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local double @"?get@?$Box@N@@QEBANN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load double, ptr %v32, align 8
  %t3 = fadd double %t1, %t2
  ret double %t3
}

$"?get@?$Box@N@@QEBANN@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Box@D@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?size@?$Box@D@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Box@_J@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?size@?$Box@_J@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Box@H@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?size@?$Box@H@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$twice@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = load i32, ptr %v42, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$twice@H@@YAHHH@Z" = comdat any

define linkonce_odr dso_local double @"??$twice@N@@YANNN@Z"(double %a0, double %a1) comdat {
L0:
  %v41 = alloca double, align 8
  %v42 = alloca double, align 8
  store double %a0, ptr %v41, align 8
  store double %a1, ptr %v42, align 8
  %t0 = load double, ptr %v41, align 8
  %t1 = load double, ptr %v42, align 8
  %t2 = fmul double %t0, %t1
  ret double %t2
}

$"??$twice@N@@YANNN@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Counter@@QEBAH_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v50, align 1
  %t1 = load i8, ptr %v50, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  br label %L3
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  br label %L3
L3:
  %t8 = phi i32 [ %t5, %L1 ], [ %t7, %L2 ]
  ret i32 %t8
}

$"?get@Counter@@QEBAH_N@Z" = comdat any

define linkonce_odr dso_local i64 @"??$as@_J@?$Box@H@@QEBA_J_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = load i64, ptr %v37, align 8
  %t4 = mul nsw i64 %t2, %t3
  ret i64 %t4
}

$"??$as@_J@?$Box@H@@QEBA_J_J@Z" = comdat any

define linkonce_odr dso_local float @"??$as@M@?$Box@N@@QEBAMM@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptrunc double %t1 to float
  %t3 = load float, ptr %v37, align 4
  %t4 = fmul float %t2, %t3
  ret float %t4
}

$"??$as@M@?$Box@N@@QEBAMM@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

