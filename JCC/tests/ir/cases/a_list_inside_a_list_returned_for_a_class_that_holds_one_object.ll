target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?find@@YA?AU?$Opt@U?$Pair@UInfo@@H@@@@H@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v53 = alloca i32, align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v53, align 4
  store i32 %t0, ptr %v55, align 4
  store i32 7, ptr %v56, align 4
  %t1 = call ptr @"??0?$Pair@UInfo@@H@@QEAA@AEBUInfo@@AEBH@Z"(ptr %m0, ptr %v55, ptr %v56)
  %t2 = call ptr @"??0?$Opt@U?$Pair@UInfo@@H@@@@QEAA@$$QEAU?$Pair@UInfo@@H@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca [12 x i8], align 4
  call void @"?find@@YA?AU?$Opt@U?$Pair@UInfo@@H@@@@H@Z"(ptr sret([12 x i8]) align 4 %v58, i32 4)
  %t0 = load i32, ptr %v58, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr %v58, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = getelementptr inbounds i8, ptr %v58, i64 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Pair@UInfo@@H@@QEAA@AEBUInfo@@AEBH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v22, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Pair@UInfo@@H@@QEAA@AEBUInfo@@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Opt@U?$Pair@UInfo@@H@@@@QEAA@$$QEAU?$Pair@UInfo@@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = call ptr @"??0?$Pair@UInfo@@H@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = zext i1 true to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$Opt@U?$Pair@UInfo@@H@@@@QEAA@$$QEAU?$Pair@UInfo@@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@UInfo@@H@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v24, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Pair@UInfo@@H@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

