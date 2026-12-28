target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?read@@YAHAEBU?$Level@$0M@@@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call i32 @"??RRoot@@QEBAHH@Z"(ptr %t0, i32 1)
  ret i32 %t1
}

define dso_local void @"?write@@YAXAEAU?$Level@$0M@@@@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call ptr @"??RRoot@@QEAAAEAHH@Z"(ptr %t0, i32 0)
  store i32 7, ptr %t1, align 4
  ret void
}

define dso_local i32 @"?deep@@YAHAEBU?$Level@$0CI@@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call i32 @"??RRoot@@QEBAHH@Z"(ptr %t0, i32 2)
  %t2 = sub nsw i32 0, %t1
  ret i32 %t2
}

define dso_local i32 @"?surrogate@@YAHAEBU?$Above@$0M@@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call ptr @"??BSurrogate@@QEBAP6AHJ@ZXZ"(ptr %t0)
  %t2 = call i32 %t1(i32 3)
  ret i32 %t2
}

define dso_local i32 @"?both@@YAHAEBUBoth@@@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call i32 @"??RRoot@@QEBAHH@Z"(ptr %t0, i32 4)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [1 x i8], align 1
  %v58 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  call void @"?write@@YAXAEAU?$Level@$0M@@@@Z"(ptr %v55)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??RRoot@@QEAAAEAHH@Z"(ptr %v56, i32 0)
  store i32 30, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v58, i64 4
  %t2 = call i32 @"?read@@YAHAEBU?$Level@$0M@@@@Z"(ptr %v55)
  %t3 = call i32 @"??$through@U?$Level@$0M@@@@@YAHAEBU?$Level@$0M@@@H@Z"(ptr %v55, i32 5)
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?deep@@YAHAEBU?$Level@$0CI@@@@Z"(ptr %v56)
  %t7 = mul nsw i32 %t6, 5
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?surrogate@@YAHAEBU?$Above@$0M@@@@Z"(ptr %v57)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?both@@YAHAEBUBoth@@@Z"(ptr %v58)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??RRoot@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v14, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??RRoot@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??RRoot@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??RRoot@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??BSurrogate@@QEBAP6AHJ@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?by_pointer@@YAHJ@Z"
}

$"??BSurrogate@@QEBAP6AHJ@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$through@U?$Level@$0M@@@@@YAHAEBU?$Level@$0M@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %v41, align 4
  %t2 = call i32 @"??RRoot@@QEBAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$through@U?$Level@$0M@@@@@YAHAEBU?$Level@$0M@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?by_pointer@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = mul nsw i32 %t0, 100
  ret i32 %t1
}

$"?by_pointer@@YAHJ@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

