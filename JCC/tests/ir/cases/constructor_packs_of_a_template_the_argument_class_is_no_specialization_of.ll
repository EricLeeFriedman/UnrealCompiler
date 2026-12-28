target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [36 x i8], align 4
  %v80 = alloca [36 x i8], align 4
  %v81 = alloca [12 x i8], align 4
  %v82 = alloca [36 x i8], align 4
  %t0 = call ptr @"??0?$mat@$02$02M@@QEAA@XZ"(ptr %v80)
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 12
  %t3 = getelementptr inbounds i8, ptr %v80, i64 %t2
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store float 0x4014000000000000, ptr %t6, align 4
  %t7 = call ptr @"??$?0M$0A@@?$vec@$02M@@QEAA@M@Z"(ptr %v81, float 0x4000000000000000)
  %t8 = call ptr @"??$?0MMM$0A@@?$mat@$02$02M@@QEAA@AEBU?$vec@$02M@@00@Z"(ptr %v82, ptr %v81, ptr %v81, ptr %v81)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v80, i64 36, i1 false)
  %t9 = call i32 @"?take@@YAHU?$mat@$02$02M@@@Z"(ptr %m0)
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 12
  %t12 = getelementptr inbounds i8, ptr %v82, i64 %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load float, ptr %t15, align 4
  %t17 = fptosi float %t16 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t9, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0?$mat@$02$02M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 36, i1 false)
  %t2 = call ptr @"??0?$vec@$02M@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 12
  %t4 = call ptr @"??0?$vec@$02M@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 24
  %t6 = call ptr @"??0?$vec@$02M@@QEAA@XZ"(ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$mat@$02$02M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0M$0A@@?$vec@$02M@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca float, align 4
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v43, align 4
  %t3 = icmp ult i32 %t2, 3
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load float, ptr %v36, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v43, align 4
  %t7 = zext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  store float %t4, ptr %t9, align 4
  br label %L3
L3:
  %t10 = load i32, ptr %v43, align 4
  %t11 = add i32 %t10, 1
  store i32 %t11, ptr %v43, align 4
  br label %L1
L4:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0M$0A@@?$vec@$02M@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0MMM$0A@@?$mat@$02$02M@@QEAA@AEBU?$vec@$02M@@00@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v84, align 8
  store ptr %a1, ptr %v85, align 8
  store ptr %a2, ptr %v86, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 36, i1 false)
  %t2 = load ptr, ptr %v84, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 12, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 12
  %t4 = load ptr, ptr %v85, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 12, i1 false)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 24
  %t6 = load ptr, ptr %v86, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t6, i64 12, i1 false)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0MMM$0A@@?$mat@$02$02M@@QEAA@AEBU?$vec@$02M@@00@Z" = comdat any

define linkonce_odr dso_local i32 @"?take@@YAHU?$mat@$02$02M@@@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 12
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load float, ptr %t6, align 4
  %t8 = fptosi float %t7 to i32
  ret i32 %t8
}

$"?take@@YAHU?$mat@$02$02M@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$vec@$02M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$vec@$02M@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

