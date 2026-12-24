target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??G@YA?AUQ@@U0@0@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v18 = alloca [4 x i8], align 4
  %v19 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v18, align 4
  %t1 = load i32, ptr %v19, align 4
  %t2 = sub nsw i32 %t0, %t1
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"??D@YA?AUQ@@U0@0@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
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
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 4, i1 false)
  store i32 3, ptr %v61, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 4, i1 false)
  store i32 5, ptr %v62, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 7, ptr %v63, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v63, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v62, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v61, i64 4, i1 false)
  %t2 = load i32, ptr %m2, align 4
  %t3 = call i32 @"??$mul@UP@@U1@U1@@@YAHUP@@00@Z"(i32 %t2, i32 %t1, i32 %t0)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 4, ptr %m3, align 4
  %t4 = load i32, ptr %m3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 2, ptr %m4, align 4
  %t5 = load i32, ptr %m4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 1, ptr %m5, align 4
  %t6 = load i32, ptr %m5, align 4
  %t7 = call i32 @"??$orr@UP@@U1@U1@@@YAHUP@@00@Z"(i32 %t6, i32 %t5, i32 %t4)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t3, %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v63, i64 4, i1 false)
  %t10 = load i32, ptr %m6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m7, ptr align 4 %v62, i64 4, i1 false)
  %t11 = load i32, ptr %m7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v61, i64 4, i1 false)
  %t12 = load i32, ptr %m8, align 4
  %t13 = call i32 @"??$sub@UP@@U1@U1@@@YAHUP@@00@Z"(i32 %t12, i32 %t11, i32 %t10)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t9, %t14
  %t16 = call i32 @"??$subl@HHH@@YAHHHH@Z"(i32 10, i32 2, i32 3)
  %t17 = mul nsw i32 %t16, 100000
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$subi@HH@@YAHHH@Z"(i32 1, i32 2)
  %t20 = mul nsw i32 %t19, 3
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??$shl@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 1)
  %t23 = mul nsw i32 %t22, 7
  %t24 = add nsw i32 %t21, %t23
  call void @llvm.memset.p0.i64(ptr align 4 %m9, i8 0, i64 4, i1 false)
  store i32 3, ptr %m9, align 4
  %t25 = load i32, ptr %m9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 4, i1 false)
  store i32 4, ptr %m10, align 4
  %t26 = load i32, ptr %m10, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  store i32 10, ptr %m11, align 4
  %t27 = load i32, ptr %m11, align 4
  %t28 = call i32 @"??$qsub@UQ@@U1@U1@@@YA?AUQ@@U0@00@Z"(i32 %t27, i32 %t26, i32 %t25)
  store i32 %t28, ptr %m12, align 4
  %t29 = load i32, ptr %m12, align 4
  %t30 = mul nsw i32 %t29, 11
  %t31 = add nsw i32 %t24, %t30
  call void @llvm.memset.p0.i64(ptr align 4 %m13, i8 0, i64 4, i1 false)
  store i32 4, ptr %m13, align 4
  %t32 = load i32, ptr %m13, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m14, i8 0, i64 4, i1 false)
  store i32 3, ptr %m14, align 4
  %t33 = load i32, ptr %m14, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m15, i8 0, i64 4, i1 false)
  store i32 2, ptr %m15, align 4
  %t34 = load i32, ptr %m15, align 4
  %t35 = call i32 @"??$qmul@UQ@@U1@U1@@@YA?AUQ@@U0@00@Z"(i32 %t34, i32 %t33, i32 %t32)
  store i32 %t35, ptr %m16, align 4
  %t36 = load i32, ptr %m16, align 4
  %t37 = mul nsw i32 %t36, 13
  %t38 = add nsw i32 %t31, %t37
  %t39 = call double @"??$dsub@NNN@@YANNNN@Z"(double 0x3FF8000000000000, double 0x3FE0000000000000, double 0x4010000000000000)
  %t40 = fptosi double %t39 to i32
  %t41 = mul nsw i32 %t40, 17
  %t42 = add nsw i32 %t38, %t41
  %t43 = call i32 @"??$sub@H@@YAHH@Z"(i32 5)
  %t44 = mul nsw i32 %t43, 19
  %t45 = add nsw i32 %t42, %t44
  ret i32 %t45
}

define linkonce_odr dso_local i32 @"??$mul@UP@@U1@U1@@@YAHUP@@00@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  %t0 = call i32 @"??BP@@QEBAHXZ"(ptr %v66)
  %t1 = call i32 @"??BP@@QEBAHXZ"(ptr %v67)
  %t2 = mul nsw i32 %t0, %t1
  %t3 = call i32 @"??BP@@QEBAHXZ"(ptr %v65)
  %t4 = mul nsw i32 %t3, %t2
  ret i32 %t4
}

$"??$mul@UP@@U1@U1@@@YAHUP@@00@Z" = comdat any

define linkonce_odr dso_local i32 @"??$orr@UP@@U1@U1@@@YAHUP@@00@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  %t0 = call i32 @"??BP@@QEBAHXZ"(ptr %v66)
  %t1 = call i32 @"??BP@@QEBAHXZ"(ptr %v67)
  %t2 = or i32 %t0, %t1
  %t3 = call i32 @"??BP@@QEBAHXZ"(ptr %v65)
  %t4 = or i32 %t3, %t2
  ret i32 %t4
}

$"??$orr@UP@@U1@U1@@@YAHUP@@00@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sub@UP@@U1@U1@@@YAHUP@@00@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  %t0 = call i32 @"??BP@@QEBAHXZ"(ptr %v66)
  %t1 = call i32 @"??BP@@QEBAHXZ"(ptr %v67)
  %t2 = sub nsw i32 %t0, %t1
  %t3 = call i32 @"??BP@@QEBAHXZ"(ptr %v65)
  %t4 = sub nsw i32 %t3, %t2
  ret i32 %t4
}

$"??$sub@UP@@U1@U1@@@YAHUP@@00@Z" = comdat any

define linkonce_odr dso_local i32 @"??$subl@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = load i32, ptr %v66, align 4
  %t2 = sub nsw i32 %t0, %t1
  %t3 = load i32, ptr %v67, align 4
  %t4 = sub nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$subl@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$subi@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = sub nsw i32 %t0, 100
  %t2 = load i32, ptr %v65, align 4
  %t3 = sub nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$subi@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$shl@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = load i32, ptr %v67, align 4
  %t2 = shl i32 %t0, %t1
  %t3 = load i32, ptr %v65, align 4
  %t4 = shl i32 %t3, %t2
  ret i32 %t4
}

$"??$shl@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$qsub@UQ@@U1@U1@@@YA?AUQ@@U0@00@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v66, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v67, i64 4, i1 false)
  %t1 = load i32, ptr %m2, align 4
  %t2 = call i32 @"??G@YA?AUQ@@U0@0@Z"(i32 %t0, i32 %t1)
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v65, i64 4, i1 false)
  %t3 = load i32, ptr %m4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %m3, i64 4, i1 false)
  %t4 = load i32, ptr %m5, align 4
  %t5 = call i32 @"??G@YA?AUQ@@U0@0@Z"(i32 %t3, i32 %t4)
  store i32 %t5, ptr %m6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m6, i64 4, i1 false)
  %t6 = load i32, ptr %m0, align 4
  ret i32 %t6
}

$"??$qsub@UQ@@U1@U1@@@YA?AUQ@@U0@00@Z" = comdat any

define linkonce_odr dso_local i32 @"??$qmul@UQ@@U1@U1@@@YA?AUQ@@U0@00@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v65, align 4
  store i32 %a1, ptr %v66, align 4
  store i32 %a2, ptr %v67, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v66, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v67, i64 4, i1 false)
  %t1 = load i32, ptr %m2, align 4
  %t2 = call i32 @"??D@YA?AUQ@@U0@0@Z"(i32 %t0, i32 %t1)
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v65, i64 4, i1 false)
  %t3 = load i32, ptr %m4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %m3, i64 4, i1 false)
  %t4 = load i32, ptr %m5, align 4
  %t5 = call i32 @"??D@YA?AUQ@@U0@0@Z"(i32 %t3, i32 %t4)
  store i32 %t5, ptr %m6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m6, i64 4, i1 false)
  %t6 = load i32, ptr %m0, align 4
  ret i32 %t6
}

$"??$qmul@UQ@@U1@U1@@@YA?AUQ@@U0@00@Z" = comdat any

define linkonce_odr dso_local double @"??$dsub@NNN@@YANNNN@Z"(double %a0, double %a1, double %a2) comdat {
L0:
  %v65 = alloca double, align 8
  %v66 = alloca double, align 8
  %v67 = alloca double, align 8
  store double %a0, ptr %v65, align 8
  store double %a1, ptr %v66, align 8
  store double %a2, ptr %v67, align 8
  %t0 = load double, ptr %v66, align 8
  %t1 = load double, ptr %v67, align 8
  %t2 = fsub double %t0, %t1
  %t3 = load double, ptr %v65, align 8
  %t4 = fsub double %t3, %t2
  ret double %t4
}

$"??$dsub@NNN@@YANNNN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sub@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  ret i32 %t0
}

$"??$sub@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??BP@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BP@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

