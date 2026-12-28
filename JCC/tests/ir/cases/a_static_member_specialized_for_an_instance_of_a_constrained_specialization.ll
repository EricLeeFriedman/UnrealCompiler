target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?format@?$fc@UN@@@@SAXAEAUStr@@_J@Z"(ptr %a0, i64 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca i64, align 8
  store ptr %a0, ptr %v48, align 8
  store i64 %a1, ptr %v49, align 8
  %t0 = load i64, ptr %v49, align 8
  %t1 = call ptr @"?get@?$fc@UN@@@@SAAEBUN@@_J@Z"(i64 %t0)
  call void @"?to_string@N@@QEBA?AUStr@@XZ"(ptr %t1, ptr sret([4 x i8]) align 4 %m0)
  %t2 = load ptr, ptr %v48, align 8
  %t3 = call ptr @"??YStr@@QEAAAEAU0@AEBU0@@Z"(ptr %t2, ptr %m0)
  %t4 = load ptr, ptr %v48, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr %t4, align 4
  ret void
}

define dso_local void @"?format@?$fc@UP@@@@SAXAEAUStr@@_J@Z"(ptr %a0, i64 %a1) {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca i64, align 8
  store ptr %a0, ptr %v51, align 8
  store i64 %a1, ptr %v52, align 8
  %t0 = load i64, ptr %v52, align 8
  %t1 = call ptr @"?get@?$fc@UP@@@@SAAEBUP@@_J@Z"(i64 %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v51, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 5, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  store i32 7, ptr %v56, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 9, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 1, ptr %v58, align 4
  %t0 = ptrtoint ptr %v55 to i64
  call void @"?format@?$fc@UN@@@@SAXAEAUStr@@_J@Z"(ptr %v58, i64 %t0)
  %t1 = ptrtoint ptr %v56 to i64
  call void @"?format@?$fc@UM@@@@SAXAEAUStr@@_J@Z"(ptr %v58, i64 %t1)
  %t2 = ptrtoint ptr %v57 to i64
  call void @"?format@?$fc@UP@@@@SAXAEAUStr@@_J@Z"(ptr %v58, i64 %t2)
  %t3 = load i32, ptr %v58, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"?get@?$fc@UN@@@@SAAEBUN@@_J@Z"(i64 %a0) alwaysinline comdat {
L0:
  %v32 = alloca i64, align 8
  store i64 %a0, ptr %v32, align 8
  %t0 = load i64, ptr %v32, align 8
  %t1 = inttoptr i64 %t0 to ptr
  ret ptr %t1
}

$"?get@?$fc@UN@@@@SAAEBUN@@_J@Z" = comdat any

define linkonce_odr dso_local void @"?to_string@N@@QEBA?AUStr@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"?to_string@N@@QEBA?AUStr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??YStr@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??YStr@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$fc@UP@@@@SAAEBUP@@_J@Z"(i64 %a0) comdat {
L0:
  %v27 = alloca i64, align 8
  store i64 %a0, ptr %v27, align 8
  %t0 = load i64, ptr %v27, align 8
  %t1 = inttoptr i64 %t0 to ptr
  ret ptr %t1
}

$"?get@?$fc@UP@@@@SAAEBUP@@_J@Z" = comdat any

define linkonce_odr dso_local void @"?format@?$fc@UM@@@@SAXAEAUStr@@_J@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca i64, align 8
  store ptr %a0, ptr %v34, align 8
  store i64 %a1, ptr %v35, align 8
  %t0 = load i64, ptr %v35, align 8
  %t1 = call ptr @"?get@?$fc@UM@@@@SAAEBUM@@_J@Z"(i64 %t0)
  call void @"?to_string@M@@QEBA?AUStr@@XZ"(ptr %t1, ptr sret([4 x i8]) align 4 %m0)
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call ptr @"??YStr@@QEAAAEAU0@AEBU0@@Z"(ptr %t2, ptr %m0)
  ret void
}

$"?format@?$fc@UM@@@@SAXAEAUStr@@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$fc@UM@@@@SAAEBUM@@_J@Z"(i64 %a0) alwaysinline comdat {
L0:
  %v32 = alloca i64, align 8
  store i64 %a0, ptr %v32, align 8
  %t0 = load i64, ptr %v32, align 8
  %t1 = inttoptr i64 %t0 to ptr
  ret ptr %t1
}

$"?get@?$fc@UM@@@@SAAEBUM@@_J@Z" = comdat any

define linkonce_odr dso_local void @"?to_string@M@@QEBA?AUStr@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"?to_string@M@@QEBA?AUStr@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

