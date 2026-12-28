target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?write@@YA?AU?$StatusOr@J@@_N@Z"(ptr sret([8 x i8]) align 4 %ret, i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v47 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v47, align 1
  %t1 = load i8, ptr %v47, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0Builder@@QEAA@H@Z"(ptr %m0, i32 5)
  %t4 = call ptr @"??6Builder@@QEAAAEAU0@PEBD@Z"(ptr %m0, ptr @.str.0)
  call void @"??$?BJ@Builder@@QEAA?AU?$StatusOr@J@@XZ"(ptr %t4, ptr sret([8 x i8]) align 4 %ret)
  ret void
L2:
  store i32 7, ptr %m1, align 4
  %t5 = call ptr @"??$?0J@?$StatusOr@J@@QEAA@$$QEAJ@Z"(ptr %ret, ptr %m1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @"?write@@YA?AU?$StatusOr@J@@_N@Z"(ptr sret([8 x i8]) align 4 %m0, i1 zeroext true)
  %t0 = load i32, ptr %m0, align 4
  call void @"?write@@YA?AU?$StatusOr@J@@_N@Z"(ptr sret([8 x i8]) align 4 %m1, i1 zeroext false)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Builder@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Builder@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Builder@@QEAAAEAU0@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??6Builder@@QEAAAEAU0@PEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$?BJ@Builder@@QEAA?AU?$StatusOr@J@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = call ptr @"??0?$StatusOr@J@@QEAA@UStatus@@@Z"(ptr %ret, i32 %t3)
  ret void
}

$"??$?BJ@Builder@@QEAA?AU?$StatusOr@J@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0J@?$StatusOr@J@@QEAA@$$QEAJ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v51, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0J@?$StatusOr@J@@QEAA@$$QEAJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$StatusOr@J@@QEAA@UStatus@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v39, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$StatusOr@J@@QEAA@UStatus@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"no\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

