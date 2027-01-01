target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"??$f@H@@3HA" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"??$g@H@@3HA" = dso_local dllexport global [4 x i8] c"\05\00\00\00", align 4

define weak_odr dso_local dllexport i32 @"?q@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  ret i32 %t0
}

$"?q@S@@QEAAHH@Z" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v137 = alloca [4 x i8], align 4
  %v138 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v137, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??$w@H@@YA?AU?$Two@HH@@H@Z"(i32 1)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"??$w1@H@@YAHH@Z"(i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$w2@H@@YAHH@Z"(i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$w3@H@@YAHH@Z"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$w3@H@@YAHHH@Z"(i32 1, i32 2)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$w4@H@@YAHH@Z"(i32 1)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$m@H@S@@QEAAHH@Z"(ptr %v137, i32 1)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$n@H@S@@SAHH@Z"(i32 1)
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$o@H@S@@QEAAHH@Z"(ptr %v137, i32 1)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"?q@S@@QEAAHH@Z"(ptr %v137, i32 3)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"??$m@H@?$R@H@@QEAAHH@Z"(ptr %v138, i32 2)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"?n@?$R@H@@QEAAHH@Z"(ptr %v138, i32 3)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?o@?$R@H@@QEAAHH@Z"(ptr %v138, i32 3)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$r@H@?$R@H@@QEAAHH@Z"(ptr %v138, i32 3)
  %t28 = add nsw i32 %t26, %t27
  %t29 = load i32, ptr @"??$vb@H@@3HA", align 4
  %t30 = add nsw i32 %t28, %t29
  %t31 = load i32, ptr @"??$a@H@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  %t33 = load i32, ptr @"??$b@H@@3HA", align 4
  %t34 = add nsw i32 %t32, %t33
  %t35 = load i32, ptr @"??$c@H@@3HA", align 4
  %t36 = add nsw i32 %t34, %t35
  %t37 = load i32, ptr @"??$f@H@@3HA", align 4
  %t38 = add nsw i32 %t36, %t37
  %t39 = load i32, ptr @"??$g@H@@3HA", align 4
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
}

define weak_odr dso_local dllexport i32 @"??$w@H@@YA?AU?$Two@HH@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$w@H@@YA?AU?$Two@HH@@H@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$w1@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  ret i32 1
}

$"??$w1@H@@YAHH@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$w2@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  ret i32 1
}

$"??$w2@H@@YAHH@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$w3@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret i32 1
}

$"??$w3@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$w3@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  ret i32 1
}

$"??$w3@H@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$w4@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  ret i32 1
}

$"??$w4@H@@YAHH@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$m@H@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  ret i32 %t0
}

$"??$m@H@S@@QEAAHH@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$n@H@S@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  ret i32 2
}

$"??$n@H@S@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$o@H@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  ret i32 %t0
}

$"??$o@H@S@@QEAAHH@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$m@H@?$R@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  ret i32 %t0
}

$"??$m@H@?$R@H@@QEAAHH@Z" = comdat any

define weak_odr dso_local dllexport i32 @"?n@?$R@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v103, align 4
  %t0 = load i32, ptr %v103, align 4
  ret i32 %t0
}

$"?n@?$R@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?o@?$R@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v106, align 4
  %t0 = load i32, ptr %v106, align 4
  ret i32 %t0
}

$"?o@?$R@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r@H@?$R@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v110 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$r@H@?$R@H@@QEAAHH@Z" = comdat any

$"??$vb@H@@3HA" = comdat any

@"??$vb@H@@3HA" = weak_odr dso_local dllexport global [4 x i8] c"\03\00\00\00", comdat, align 4

$"??$a@H@@3HA" = comdat any

@"??$a@H@@3HA" = weak_odr dso_local dllexport global [4 x i8] c"\03\00\00\00", comdat, align 4

$"??$b@H@@3HA" = comdat any

@"??$b@H@@3HA" = weak_odr dso_local dllexport global [4 x i8] c"\02\00\00\00", comdat, align 4

$"??$c@H@@3HA" = comdat any

@"??$c@H@@3HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

