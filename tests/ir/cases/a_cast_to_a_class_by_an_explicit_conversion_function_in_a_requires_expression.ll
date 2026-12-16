target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 5, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 3, ptr %v36, align 4
  %t0 = call i32 @"??$use@UWeird@@@@YAHAEBUWeird@@@Z"(ptr %v35)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$use@UPlain@@@@YAHAEBUPlain@@@Z"(ptr %v36)
  %t3 = add nsw i32 %t1, %t2
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 50
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$use@UWeird@@@@YAHAEBUWeird@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  call void @"??BWeird@@QEBA?AUOrder@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = add nsw i32 %t1, 10
  ret i32 %t2
}

$"??$use@UWeird@@@@YAHAEBUWeird@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@UPlain@@@@YAHAEBUPlain@@@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$use@UPlain@@@@YAHAEBUPlain@@@Z" = comdat any

define linkonce_odr dso_local void @"??BWeird@@QEBA?AUOrder@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0Order@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

$"??BWeird@@QEBA?AUOrder@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Order@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Order@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

