target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?get@@YA?AVStringView@@PEBD@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 3 to i64
  %t2 = call ptr @"??0?$ArrayView@$$CBD@@QEAA@PEBD_K@Z"(ptr %ret, ptr %t0, i64 %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [16 x i8], align 8
  %v35 = alloca [16 x i8], align 8
  call void @"?get@@YA?AVStringView@@PEBD@Z"(ptr sret([16 x i8]) align 8 %v34, ptr @.str.0)
  %t0 = sext i32 5 to i64
  %t1 = call ptr @"??0?$ArrayView@$$CBD@@QEAA@PEBD_K@Z"(ptr %v35, ptr @.str.1, i64 %t0)
  %t2 = call i64 @"?size@?$ArrayView@$$CBD@@QEBA_KXZ"(ptr %v34)
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i64 @"?size@?$ArrayView@$$CBD@@QEBA_KXZ"(ptr %v35)
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$ArrayView@$$CBD@@QEAA@PEBD_K@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i64 %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i64, ptr %v18, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$ArrayView@$$CBD@@QEAA@PEBD_K@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$ArrayView@$$CBD@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$ArrayView@$$CBD@@QEBA_KXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

