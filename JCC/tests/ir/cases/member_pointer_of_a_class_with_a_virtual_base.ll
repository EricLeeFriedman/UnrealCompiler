target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [24 x i8], align 8
  %v23 = alloca { ptr, i32, i32 }, align 8
  %v24 = alloca { i32, i32 }, align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v21, i32 1)
  store { ptr, i32, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0, i32 0 }, ptr %v23, align 8
  store { i32, i32 } { i32 8, i32 0 }, ptr %v24, align 4
  %t1 = load { ptr, i32, i32 }, ptr %v23, align 8
  %t2 = extractvalue { ptr, i32, i32 } %t1, 0
  %t3 = extractvalue { ptr, i32, i32 } %t1, 1
  %t4 = extractvalue { ptr, i32, i32 } %t1, 2
  %t5 = load ptr, ptr %v21, align 8
  %t6 = ashr exact i32 %t4, 2
  %t7 = getelementptr inbounds i32, ptr %t5, i32 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v21, i32 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i32 %t3
  %t11 = call i32 %t2(ptr %t10, i32 3)
  %t12 = load { i32, i32 }, ptr %v24, align 4
  %t13 = extractvalue { i32, i32 } %t12, 1
  %t14 = load ptr, ptr %v21, align 8
  %t15 = ashr exact i32 %t13, 2
  %t16 = getelementptr inbounds i32, ptr %t14, i32 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr %v21, i32 %t17
  %t19 = extractvalue { i32, i32 } %t12, 0
  %t20 = getelementptr inbounds i8, ptr %t18, i32 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t11, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8A@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  br label %L2
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 4, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store i32 1, ptr %t10, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?f@A@@QEAAHH@Z" = comdat any

$"??_8A@@7B@" = comdat any

@"??_8A@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

