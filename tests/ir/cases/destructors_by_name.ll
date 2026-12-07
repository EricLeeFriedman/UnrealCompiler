target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [64 x i8], align 1
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca [3 x i32], align 4
  %v45 = alloca ptr, align 8
  %t0 = call ptr @"??0Tracked@@QEAA@H@Z"(ptr %v39, i32 1)
  store ptr %v39, ptr %v40, align 8
  %t1 = load ptr, ptr %v40, align 8
  call void @"??1Tracked@@QEAA@XZ"(ptr %t1)
  store ptr %v39, ptr %v41, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = call ptr @"??0Tracked@@QEAA@H@Z"(ptr %t2, i32 20)
  %t4 = load ptr, ptr %v41, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = call ptr @"??0Tracked@@QEAA@H@Z"(ptr %t7, i32 300)
  %t9 = load ptr, ptr %v41, align 8
  call void @"??$DestructItems@UTracked@@@@YAXPEAUTracked@@H@Z"(ptr %t9, i32 2)
  %t10 = call ptr @"??0Holder@@QEAA@H@Z"(ptr %v39, i32 4000)
  store ptr %v39, ptr %v42, align 8
  %t11 = load ptr, ptr %v42, align 8
  call void @"??$DestructItem@UHolder@@@@YAXPEAUHolder@@@Z"(ptr %t11)
  %t12 = call ptr @"??0Tracked@@QEAA@H@Z"(ptr %v39, i32 500000)
  store ptr %v39, ptr %v43, align 8
  %t13 = load ptr, ptr %v43, align 8
  call void @"??1Tracked@@QEAA@XZ"(ptr %t13)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 12, i1 false)
  store i32 1, ptr %v44, align 4
  %t14 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 2, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v44, i64 8
  store i32 3, ptr %t15, align 4
  call void @"??$DestructItems@H@@YAXPEAHH@Z"(ptr %v44, i32 3)
  store ptr %v44, ptr %v45, align 8
  %t16 = load ptr, ptr %v45, align 8
  %t17 = load i32, ptr @"?ended@@3HA", align 4
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v44, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t17, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0Tracked@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Tracked@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Tracked@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Tracked@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$DestructItems@UTracked@@@@YAXPEAUTracked@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v34, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = load ptr, ptr %v33, align 8
  call void @"??1Tracked@@QEAA@XZ"(ptr %t2)
  %t3 = load ptr, ptr %v33, align 8
  %t4 = mul i64 1, 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  store ptr %t5, ptr %v33, align 8
  %t6 = load i32, ptr %v34, align 4
  %t7 = add nsw i32 %t6, -1
  store i32 %t7, ptr %v34, align 4
  br label %L1
L3:
  ret void
}

$"??$DestructItems@UTracked@@@@YAXPEAUTracked@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  %t3 = call ptr @"??0Tracked@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load i32, ptr %v25, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call ptr @"??0Tracked@@QEAA@H@Z"(ptr %t4, i32 %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Holder@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$DestructItem@UHolder@@@@YAXPEAUHolder@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??1Tracked@@QEAA@XZ"(ptr %t1)
  call void @"??1Tracked@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??$DestructItem@UHolder@@@@YAXPEAUHolder@@@Z" = comdat any

define linkonce_odr dso_local void @"??$DestructItems@H@@YAXPEAHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v34, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load ptr, ptr %v33, align 8
  %t4 = mul i64 1, 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  store ptr %t5, ptr %v33, align 8
  %t6 = load i32, ptr %v34, align 4
  %t7 = add nsw i32 %t6, -1
  store i32 %t7, ptr %v34, align 4
  br label %L1
L3:
  ret void
}

$"??$DestructItems@H@@YAXPEAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

