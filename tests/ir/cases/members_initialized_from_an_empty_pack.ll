target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0$$V@?$Pair@UEmpty@@PEAH@@QEAA@UZero@@@Z"(ptr %v27, i8 %t0)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call ptr @"??$?0$$V@?$Pair@UEmpty@@_J@@QEAA@UZero@@@Z"(ptr %v28, i8 %t2)
  store i32 7, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m2, i8 0, i64 1, i1 false)
  %t4 = load i8, ptr %m2, align 1
  %t5 = call ptr @"??$?0AEAH@?$Pair@UEmpty@@H@@QEAA@UZero@@AEAH@Z"(ptr %v30, i8 %t4, ptr %v29)
  %t6 = load ptr, ptr %v27, align 8
  %t7 = icmp eq ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t9 = load i64, ptr %v28, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v30, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??$?0$$V@?$Pair@UEmpty@@PEAH@@QEAA@UZero@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0$$V@?$Pair@UEmpty@@PEAH@@QEAA@UZero@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$V@?$Pair@UEmpty@@_J@@QEAA@UZero@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store i64 0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0$$V@?$Pair@UEmpty@@_J@@QEAA@UZero@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAH@?$Pair@UEmpty@@H@@QEAA@UZero@@AEAH@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEAH@?$Pair@UEmpty@@H@@QEAA@UZero@@AEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

