target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0?$Sum@PEBUTerm@@@@QEAA@V?$initializer_list@UTerm@@@std@@@Z"(ptr %v34, ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 1, ptr %m4, align 4
  %t4 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m4, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 3, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 4, ptr %t6, align 4
  store ptr %m4, ptr %m3, align 8
  %t7 = getelementptr inbounds i8, ptr %m3, i64 8
  %t8 = getelementptr inbounds i8, ptr %m4, i64 16
  store ptr %t8, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t9 = call ptr @"??0?$Sum@PEBUTerm@@@@QEAA@V?$initializer_list@UTerm@@@std@@@Z"(ptr %v35, ptr %m5)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 8, i1 false)
  store i32 2, ptr %m7, align 4
  %t10 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t10, align 4
  store ptr %m7, ptr %m6, align 8
  %t11 = getelementptr inbounds i8, ptr %m6, i64 8
  %t12 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr %t12, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t13 = call ptr @"??0?$Sum@PEBUTerm@@@@QEAA@V?$initializer_list@UTerm@@@std@@@Z"(ptr %v36, ptr %m8)
  %t14 = load i32, ptr %v34, align 4
  %t15 = mul nsw i32 %t14, 10000
  %t16 = load i32, ptr %v35, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v36, align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0?$Sum@PEBUTerm@@@@QEAA@V?$initializer_list@UTerm@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call ptr @"?begin@?$initializer_list@UTerm@@@std@@QEBAPEBUTerm@@XZ"(ptr %t2)
  store ptr %t3, ptr %m0, align 8
  %t4 = call ptr @"?end@?$initializer_list@UTerm@@@std@@QEBAPEBUTerm@@XZ"(ptr %t2)
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v32, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v32, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v32, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %this.addr, align 8
  store i32 %t18, ptr %t19, align 4
  br label %L3
L3:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  store ptr %t21, ptr %m0, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Sum@PEBUTerm@@@@QEAA@V?$initializer_list@UTerm@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UTerm@@@std@@QEBAPEBUTerm@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UTerm@@@std@@QEBAPEBUTerm@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UTerm@@@std@@QEBAPEBUTerm@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UTerm@@@std@@QEBAPEBUTerm@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

