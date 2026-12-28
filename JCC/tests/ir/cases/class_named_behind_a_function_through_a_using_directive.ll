target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [1 x i8], align 1
  %t0 = call i32 @"?parse@Mine@@QEAAHH@Z"(ptr %v29, i32 0)
  %t1 = call i32 @"?parse@Mine@@QEAAHH@Z"(ptr %v29, i32 3)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?parse@Mine@@QEAAHH@Z"(ptr %v29, i32 7)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?parse@Mine@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call i32 @"?make@lib@@YA?AUError@1@H@Z"(i32 %t0)
  store i32 %t1, ptr %v27, align 4
  %t2 = call zeroext i1 @"??BError@lib@@QEBA_NXZ"(ptr %v27)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v27, align 4
  %t5 = call zeroext i1 @"?Error@Parser@lib@@QEAA_NH@Z"(ptr %t3, i32 %t4)
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v27, align 4
  %t7 = add nsw i32 100, %t6
  br label %L5
L4:
  %t8 = load i32, ptr %v27, align 4
  br label %L5
L5:
  %t9 = phi i32 [ %t7, %L3 ], [ %t8, %L4 ]
  ret i32 %t9
L2:
  %t10 = sub nsw i32 0, 1
  ret i32 %t10
}

$"?parse@Mine@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?make@lib@@YA?AUError@1@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v20, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"?make@lib@@YA?AUError@1@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BError@lib@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BError@lib@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Error@Parser@lib@@QEAA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = icmp sgt i32 %t0, 5
  ret i1 %t1
}

$"?Error@Parser@lib@@QEAA_NH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

