target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?get@@YA?AUIS@@AEBU?$TIS@H@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call ptr @"??B?$TIS@H@@QEGBAAEBUIS@@XZ"(ptr %t0)
  %t2 = call ptr @"??0IS@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define dso_local void @"?get2@@YA?AUIS@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v27 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0IS@@QEAA@XZ"(ptr %v27)
  %t1 = call ptr @"??B?$TIS@H@@QEGBAAEBUIS@@XZ"(ptr %v27)
  %t2 = call ptr @"??0IS@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0IS@@QEAA@XZ"(ptr %v32)
  %t1 = call ptr @"??0IS@@QEAA@XZ"(ptr %v33)
  %t2 = call ptr @"??B?$TIS@H@@QEGBAAEBUIS@@XZ"(ptr %v32)
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v33, align 4
  call void @"?get@@YA?AUIS@@AEBU?$TIS@H@@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v32)
  %t4 = load i32, ptr %m0, align 4
  call void @"?get2@@YA?AUIS@@XZ"(ptr sret([4 x i8]) align 4 %m1)
  %t5 = load i32, ptr %m1, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v33, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?a1@@YAHAEBU?$TIS@H@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"??B?$TIS@H@@QEGBAAEBUIS@@XZ"(ptr %t0)
  store ptr %t1, ptr %v40, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?a2@@YAHAEBUNT@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call ptr @"??BNT@@QEGBAAEBUIS@@XZ"(ptr %t0)
  store ptr %t1, ptr %v43, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local void @"?a3@@YA?AUIS@@AEBUNT@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"??BNT@@QEGBAAEBUIS@@XZ"(ptr %t0)
  %t2 = call ptr @"??0IS@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define dso_local void @"?a4@@YA?AUIS@@AEBU?$TIS@H@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call ptr @"??B?$TIS@H@@QEGBAAEBUIS@@XZ"(ptr %t0)
  store ptr %t1, ptr %v48, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = call ptr @"??0IS@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t2)
  ret void
}

define linkonce_odr dso_local ptr @"??B?$TIS@H@@QEGBAAEBUIS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$TIS@H@@QEGBAAEBUIS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0IS@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v14, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0IS@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0IS@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0IS@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BNT@@QEGBAAEBUIS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BNT@@QEGBAAEBUIS@@XZ" = comdat any

