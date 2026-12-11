target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i8, align 1
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca [8 x i8], align 8
  %t0 = trunc i32 7 to i8
  store i8 %t0, ptr %v36, align 1
  store ptr %v36, ptr %v37, align 8
  %t1 = call ptr @"??B?$Bitmap@E$00@@QEAAPEAEXZ"(ptr %v37)
  store ptr %t1, ptr %v38, align 8
  store ptr %v37, ptr %v39, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call ptr @"??B?$Bitmap@E$00@@QEBAPEBEXZ"(ptr %t2)
  store ptr %t3, ptr %v40, align 8
  call void @"??B?$Bitmap@E$00@@QEAA?AU?$Ref@E$00@@XZ"(ptr %v37, ptr sret([8 x i8]) align 8 %v41)
  %t4 = load ptr, ptr %v38, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = load ptr, ptr %v40, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t5 to i32
  %t9 = zext i8 %t7 to i32
  %t10 = add nsw i32 %t8, %t9
  %t11 = load ptr, ptr %v41, align 8
  %t12 = load i8, ptr %t11, align 1
  %t13 = zext i8 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??B?$Bitmap@E$00@@QEAAPEAEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Bitmap@E$00@@QEAAPEAEXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Bitmap@E$00@@QEBAPEBEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Bitmap@E$00@@QEBAPEBEXZ" = comdat any

define linkonce_odr dso_local void @"??B?$Bitmap@E$00@@QEAA?AU?$Ref@E$00@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"??B?$Bitmap@E$00@@QEAA?AU?$Ref@E$00@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

