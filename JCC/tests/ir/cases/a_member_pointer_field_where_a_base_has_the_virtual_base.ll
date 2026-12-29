target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [48 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 48, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v22, i64 28
  store i32 -1, ptr %t0, align 4
  %t1 = call ptr @"??0C@@QEAA@XZ"(ptr %v22, i32 1)
  %t2 = getelementptr inbounds i8, ptr %v22, i64 24
  %t3 = load { i32, i32 }, ptr %t2, align 4
  %t4 = extractvalue { i32, i32 } %t3, 0
  %t5 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 0
  %t6 = icmp eq i32 %t4, %t5
  %t7 = extractvalue { i32, i32 } %t3, 1
  %t8 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 1
  %t9 = icmp eq i32 %t7, %t8
  %t10 = and i1 %t6, %t9
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = trunc i64 48 to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v22, i64 32
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp eq i32 %t17, 0
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8C@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  br label %L2
L2:
  %t2 = getelementptr inbounds i8, ptr %this, i64 8
  %t3 = call ptr @"??0S@@QEAA@XZ"(ptr %t2, i32 0)
  ret ptr %this
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8S@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  br label %L2
L2:
  ret ptr %this
}

$"??0S@@QEAA@XZ" = comdat any

$"??_8C@@7B@" = comdat any

@"??_8C@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 32], comdat, align 4

$"??_8S@@7B@" = comdat any

@"??_8S@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

