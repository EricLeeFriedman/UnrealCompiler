target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 3, ptr %v25, align 4
  call void @"??BC@@QEBA?AUV@@XZ"(ptr %v25, ptr sret([8 x i8]) align 4 %v26)
  call void @"??BC@@QEBA?AUV@@XZ"(ptr %v25, ptr sret([8 x i8]) align 4 %m0)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"?take@@YAHUV@@@Z"(i64 %t0)
  %t2 = load i32, ptr %v26, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local void @"??BC@@QEBA?AUV@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = call ptr @"??0V@@QEAA@HH@Z"(ptr %ret, i32 %t1, i32 %t4)
  ret void
}

$"??BC@@QEBA?AUV@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?take@@YAHUV@@@Z"(i64 %a0) comdat {
L0:
  %v22 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?take@@YAHUV@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v16, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V@@QEAA@HH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

