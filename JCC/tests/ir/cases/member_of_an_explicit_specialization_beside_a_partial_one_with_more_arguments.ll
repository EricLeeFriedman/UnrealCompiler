target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$TEntityBuilder@$$V@@QEAA@XZ"(ptr %v46)
  call void @"?AddTag@?$TEntityBuilderImpl@U?$TIntegerSequence@H$S@@@@QEAA?AU?$TEntityBuilder@UFAdd@@@@H@Z"(ptr %v46, ptr sret([8 x i8]) align 4 %m0, i32 3)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0?$TEntityBuilder@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$TEntityBuilder@$$V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?AddTag@?$TEntityBuilderImpl@U?$TIntegerSequence@H$S@@@@QEAA?AU?$TEntityBuilder@UFAdd@@@@H@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v43, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0?$TEntityBuilder@UFAdd@@@@QEAA@UFAdd@@_N@Z"(ptr %ret, i32 %t1, i1 zeroext false)
  ret void
}

$"?AddTag@?$TEntityBuilderImpl@U?$TIntegerSequence@H$S@@@@QEAA?AU?$TEntityBuilder@UFAdd@@@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TEntityBuilder@UFAdd@@@@QEAA@UFAdd@@_N@Z"(ptr %this, i32 %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca [4 x i8], align 4
  %v31 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v31, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = trunc i64 1 to i32
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TEntityBuilder@UFAdd@@@@QEAA@UFAdd@@_N@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

