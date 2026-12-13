target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [2 x [4 x i8]], align 4
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v42)
  %t1 = getelementptr inbounds i8, ptr %v42, i64 4
  %t2 = call ptr @"??0S@@QEAA@XZ"(ptr %t1)
  call void @"??$fill@$01@?$TA@US@@@@QEAAXPEAUS@@@Z"(ptr %v41, ptr %v42)
  %t3 = call i32 @"??$init@$02@?$TA@H@@QEAAHXZ"(ptr %v40)
  %t4 = call i32 @"??$init@$03@?$TA@US@@@@QEAAHXZ"(ptr %v41)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v42, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$fill@$01@?$TA@US@@@@QEAAXPEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  store i32 0, ptr %v38, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v38, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  %t3 = load ptr, ptr %v35, align 8
  %t4 = load i32, ptr %v38, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t7, ptr align 4 %m0, i64 4, i1 false)
  br label %L3
L3:
  %t8 = load i32, ptr %v38, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v38, align 4
  br label %L1
L4:
  ret void
}

$"??$fill@$01@?$TA@US@@@@QEAAXPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$init@$02@?$TA@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 3, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  ret i32 %t0
}

$"??$init@$02@?$TA@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$init@$03@?$TA@US@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %v33, ptr @.str.1)
  %t1 = load i32, ptr %v33, align 4
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

$"??$init@$03@?$TA@US@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"B\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

