target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHXZ"() {
L0:
  %v33 = alloca [12 x i8], align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 12, i1 false)
  store ptr %v33, ptr %v34, align 8
  %t0 = call ptr @"??A?$Arr@H$02@@QEAAAEAHH@Z"(ptr %v33, i32 1)
  store i32 4, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  %t1 = call ptr @"?at@Plain@@QEAAAEAHH@Z"(ptr %v35, i32 0)
  store i32 2, ptr %t1, align 4
  %t2 = call ptr @"??RPlain@@QEAAAEAHH@Z"(ptr %v35, i32 1)
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %v34, align 8
  %t4 = call ptr @"??A?$Arr@H$02@@QEBAAEBHH@Z"(ptr %t3, i32 1)
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v35, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t5, %t9
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v35, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?use@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??A?$Arr@H$02@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = call ptr @"??R?$Arr@H$02@@QEAAAEAHH@Z"(ptr %t0, i32 %t1)
  ret ptr %t2
}

$"??A?$Arr@H$02@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?at@Plain@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v30, align 4
  %t2 = call ptr @"??RPlain@@QEAAAEAHH@Z"(ptr %t0, i32 %t1)
  ret ptr %t2
}

$"?at@Plain@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??RPlain@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??RPlain@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$Arr@H$02@@QEBAAEBHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = call ptr @"??R?$Arr@H$02@@QEBAAEBHH@Z"(ptr %t0, i32 %t1)
  ret ptr %t2
}

$"??A?$Arr@H$02@@QEBAAEBHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??R?$Arr@H$02@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??R?$Arr@H$02@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??R?$Arr@H$02@@QEBAAEBHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??R?$Arr@H$02@@QEBAAEBHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

