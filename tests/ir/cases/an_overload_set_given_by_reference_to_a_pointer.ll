target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  ret i32 %t0
}

define dso_local i32 @"?f@@YAHF@Z"(i16 %a0) {
L0:
  %v43 = alloca i16, align 2
  store i16 %a0, ptr %v43, align 2
  ret i32 9
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 100, ptr %v48, align 4
  %t0 = call ptr @"??0D@@QEAA@HPEBDH@Z"(ptr %m0, i32 1, ptr @.str.0, i32 2)
  store ptr @"?h@C@@QEAAHH@Z", ptr %m1, align 8
  %t1 = call ptr @"??0?$pr@UD@@P8C@@EAAHH@Z@@QEAA@AEBUD@@AEBQ8C@@EAAHH@Z@Z"(ptr %v49, ptr %m0, ptr %m1)
  %t2 = getelementptr inbounds i8, ptr %v49, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %v48, i32 3)
  %t5 = getelementptr inbounds i8, ptr %v49, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v51 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0D@@QEAA@HPEBDH@Z"(ptr %m0, i32 1, ptr @.str.1, i32 2)
  store ptr @"?f@@YAHH@Z", ptr %m1, align 8
  %t1 = call ptr @"??0?$pr@UD@@P6AHH@Z@@QEAA@AEBUD@@AEBQ6AHH@Z@Z"(ptr %v51, ptr %m0, ptr %m1)
  %t2 = getelementptr inbounds i8, ptr %v51, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 3)
  %t5 = getelementptr inbounds i8, ptr %v51, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  store i32 100, ptr %v53, align 4
  store i32 1, ptr %m0, align 4
  store ptr @"?h@C@@QEAAHH@Z", ptr %m1, align 8
  %t0 = call ptr @"??0?$pr@HP8C@@EAAHH@Z@@QEAA@AEBHAEBQ8C@@EAAHH@Z@Z"(ptr %v54, ptr %m0, ptr %m1)
  %t1 = getelementptr inbounds i8, ptr %v54, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %v53, i32 3)
  %t4 = load i32, ptr %v54, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  %t1 = call i32 @"?a3@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?a5@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@HPEBDH@Z"(ptr %this, i32 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  store ptr %a1, ptr %v16, align 8
  store i32 %a2, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v15, align 4
  %t5 = load i32, ptr %v17, align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0D@@QEAA@HPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@C@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?h@C@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$pr@UD@@P8C@@EAAHH@Z@@QEAA@AEBUD@@AEBQ8C@@EAAHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = load ptr, ptr %v27, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$pr@UD@@P8C@@EAAHH@Z@@QEAA@AEBUD@@AEBQ8C@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$pr@UD@@P6AHH@Z@@QEAA@AEBUD@@AEBQ6AHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = load ptr, ptr %v27, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$pr@UD@@P6AHH@Z@@QEAA@AEBUD@@AEBQ6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$pr@HP8C@@EAAHH@Z@@QEAA@AEBHAEBQ8C@@EAAHH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v27, align 8
  %t6 = load ptr, ptr %t5, align 8
  store ptr %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$pr@HP8C@@EAAHH@Z@@QEAA@AEBHAEBQ8C@@EAAHH@Z@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

