target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %v26 = alloca [8 x i8], align 8
  %v27 = alloca ptr, align 8
  store ptr null, ptr %v26, align 8
  store ptr %v26, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca ptr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 %t1, i1 false)
  store ptr %v29, ptr %v30, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load ptr, ptr %t5, align 8
  %t7 = icmp eq ptr %t6, null
  %t8 = zext i1 %t7 to i32
  ret i32 %t8
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %t0 = sext i32 1 to i64
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %m0, align 8
  %t2 = icmp ult i64 %t1, %t0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = getelementptr inbounds [4 x i8], ptr %v32, i64 %t1
  %t4 = call ptr @"??0N@@QEAA@XZ"(ptr %t3)
  %t5 = add i64 %t1, 1
  store i64 %t5, ptr %m0, align 8
  br label %L1
L3:
  store ptr %v32, ptr %v33, align 8
  %t6 = load ptr, ptr %v33, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca ptr, align 8
  %t0 = sext i32 1 to i64
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %m0, align 8
  %t2 = icmp ult i64 %t1, %t0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = getelementptr inbounds [4 x i8], ptr %v35, i64 %t1
  %t4 = call ptr @"??0N@@QEAA@XZ"(ptr %t3)
  %t5 = add i64 %t1, 1
  store i64 %t5, ptr %m0, align 8
  br label %L1
L3:
  store ptr %v35, ptr %v36, align 8
  %t6 = load ptr, ptr %v36, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load i32, ptr @"?g@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca ptr, align 8
  %t0 = call ptr @"??0N@@QEAA@XZ"(ptr %v38)
  store ptr %v38, ptr %v39, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t1@@YAHXZ"()
  %t1 = call i32 @"?t2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?t3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?t4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?t5@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load i32, ptr @"?g@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?g@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0N@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

