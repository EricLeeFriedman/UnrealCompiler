target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr @"?twice@@YAHH@Z", ptr %v56, align 8
  store ptr @"?twice@@YANN@Z", ptr %v58, align 8
  %t0 = call i32 @"?all@S@@SAHXZ"()
  %t1 = load ptr, ptr %v56, align 8
  %t2 = call i32 %t1(i32 4)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t0, %t3
  %t5 = load ptr, ptr %v58, align 8
  %t6 = call double %t5(double 0x3FF8000000000000)
  %t7 = fptosi double %t6 to i32
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?twice@@YAHH@Z" = comdat any

define linkonce_odr dso_local double @"?twice@@YANN@Z"(double %a0) comdat {
L0:
  %v52 = alloca double, align 8
  store double %a0, ptr %v52, align 8
  %t0 = load double, ptr %v52, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  ret double %t2
}

$"?twice@@YANN@Z" = comdat any

define linkonce_odr dso_local i32 @"?all@S@@SAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store i32 0, ptr %v45, align 4
  store ptr @"?prev@S@@SAPEAXULast@@PEAH@Z", ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  store ptr %t0, ptr %v49, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %v49, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr %t1(i8 %t2, ptr %v45)
  store ptr %t3, ptr %v49, align 8
  br label %L2
L2:
  %t4 = load ptr, ptr %v49, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L3
L3:
  %t6 = load i32, ptr %v45, align 4
  ret i32 %t6
}

$"?all@S@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?prev@S@@SAPEAXULast@@PEAH@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store i8 %a0, ptr %v35, align 1
  store ptr %a1, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  store ptr @"?prev@S@@SAPEAXUSecond@@PEAH@Z", ptr %v44, align 8
  %t3 = load ptr, ptr %v44, align 8
  ret ptr %t3
}

$"?prev@S@@SAPEAXULast@@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?prev@S@@SAPEAXUSecond@@PEAH@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store i8 %a0, ptr %v32, align 1
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  store ptr @"?prev@S@@SAPEAXUFirst@@PEAH@Z", ptr %v41, align 8
  %t3 = load ptr, ptr %v41, align 8
  ret ptr %t3
}

$"?prev@S@@SAPEAXUSecond@@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?prev@S@@SAPEAXUFirst@@PEAH@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca ptr, align 8
  store i8 %a0, ptr %v29, align 1
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret ptr null
}

$"?prev@S@@SAPEAXUFirst@@PEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

