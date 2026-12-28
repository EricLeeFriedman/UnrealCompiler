target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?get@@YA?AUCV@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = call ptr @"??0CV@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  call void @"?get@@YA?AUCV@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 %t0)
  %t1 = load ptr, ptr %v37, align 8
  %t2 = call zeroext i1 @"??$?8$00@?$TV@$00@@QEBA_NAEBU0@@Z"(ptr %m0, ptr %t1)
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0CV@@QEAA@H@Z"(ptr %v37, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v37, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v38, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call zeroext i1 @"lambda.0"(ptr %v38, i32 3)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = call zeroext i1 @"lambda.0"(ptr %v38, i32 4)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0CV@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0CV@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8$00@?$TV@$00@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??$?8$00@?$TV@$00@@QEBA_NAEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

