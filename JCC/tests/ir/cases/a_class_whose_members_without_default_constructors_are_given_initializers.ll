target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?G@@3U?$Opt@UD@@@@A" = dso_local global [12 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca ptr, align 8
  %t0 = call ptr @"??$Emplace@$$V@?$Opt@UD@@@@QEAAAEAUD@@XZ"(ptr @"?G@@3U?$Opt@UD@@@@A")
  store ptr %t0, ptr %v43, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v43, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??$Emplace@$$V@?$Opt@UD@@@@QEAAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  %t4 = call ptr @"??0SV@@QEAA@PEB_W@Z"(ptr %m0, ptr @.str.0)
  %t5 = call ptr @"??0W@@QEAA@USV@@@Z"(ptr %t3, ptr %m0)
  %t6 = getelementptr inbounds i8, ptr %t3, i64 4
  %t7 = call ptr @"??0SV@@QEAA@PEB_W@Z"(ptr %m1, ptr @.str.1)
  %t8 = call ptr @"??0W@@QEAA@USV@@@Z"(ptr %t6, ptr %m1)
  ret ptr %t3
}

$"??$Emplace@$$V@?$Opt@UD@@@@QEAAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0SV@@QEAA@PEB_W@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %v15, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 2
  %t10 = getelementptr inbounds i8, ptr %t4, i64 %t9
  %t11 = load i16, ptr %t10, align 2
  %t12 = icmp ne i16 %t11, 0
  br i1 %t12, label %L2, label %L3
L2:
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %t14, align 4
  br label %L1
L3:
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0SV@@QEAA@PEB_W@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@USV@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0W@@QEAA@USV@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

@.str.1 = private unnamed_addr constant [6 x i16] [i16 100, i16 101, i16 102, i16 103, i16 104, i16 0], align 2

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

