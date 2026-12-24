target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?id@@YA?AUC@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  store i32 1, ptr %v28, align 4
  store ptr @"??_7M@@6B@", ptr %v29, align 8
  store ptr %v29, ptr %v30, align 8
  store ptr @"?id@@YA?AUC@@U1@@Z", ptr %v32, align 8
  store ptr @"?m@M@@QEAA?AUC@@U2@@Z", ptr %v33, align 8
  store ptr @"??_9M@@$BA@AA", ptr %v34, align 8
  store ptr @"?sm@M@@SA?AUC@@U2@@Z", ptr %v36, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v28)
  call void %t0(ptr sret([4 x i8]) align 4 %v37, ptr %m0)
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v28)
  call void %t2(ptr sret([4 x i8]) align 4 %v38, ptr %m1)
  %t4 = load ptr, ptr %v33, align 8
  %t5 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v28)
  call void %t4(ptr %v29, ptr sret([4 x i8]) align 4 %v39, ptr %m2)
  %t6 = load ptr, ptr %v30, align 8
  %t7 = load ptr, ptr %v34, align 8
  %t8 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v28)
  call void %t7(ptr %t6, ptr sret([4 x i8]) align 4 %v40, ptr %m3)
  %t9 = load ptr, ptr %v36, align 8
  %t10 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m4, ptr %v28)
  call void %t9(ptr sret([4 x i8]) align 4 %v41, ptr %m4)
  %t11 = load i32, ptr %v37, align 4
  %t12 = load i32, ptr %v38, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v39, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t14, %t16
  %t18 = load i32, ptr %v40, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i32, ptr %v41, align 4
  %t22 = mul nsw i32 %t21, 10000
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?m@M@@QEAA?AUC@@U2@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?m@M@@QEAA?AUC@@U2@@Z" = comdat any

define linkonce_odr dso_local void @"?sm@M@@SA?AUC@@U2@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?sm@M@@SA?AUC@@U2@@Z" = comdat any

@"??_7M@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vm@M@@UEAA?AUC@@U2@@Z"], comdat, align 8

$"??_7M@@6B@" = comdat any

define linkonce_odr dso_local void @"?vm@M@@UEAA?AUC@@U2@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?vm@M@@UEAA?AUC@@U2@@Z" = comdat any

$"??_9M@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9M@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

