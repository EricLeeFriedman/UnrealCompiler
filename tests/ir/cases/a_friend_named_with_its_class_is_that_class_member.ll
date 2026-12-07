target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [8 x i8], align 4
  %v33 = alloca [8 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0N@@QEAA@H@Z"(ptr %v32, i32 3)
  call void @"?get@H@@QEBA?AUN@@XZ"(ptr %v32, ptr sret([8 x i8]) align 4 %v33)
  %t1 = call ptr @"??0M@@QEAA@AEBUN@@@Z"(ptr %v34, ptr %v33)
  %t2 = load i32, ptr %v34, align 4
  %t3 = getelementptr inbounds i8, ptr %v33, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v23, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0N@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?get@H@@QEBA?AUN@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?get@H@@QEBA?AUN@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@AEBUN@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v25, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0M@@QEAA@AEBUN@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

