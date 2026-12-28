target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v47 = alloca [8 x i8], align 4
  %v48 = alloca [8 x i8], align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  store i32 7, ptr %v47, align 4
  %t0 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = call ptr @"??0Ref@@QEAA@XZ"(ptr %v48)
  %t2 = call ptr @"??0Ref@@QEAA@XZ"(ptr %v49)
  %t3 = call ptr @"??0Ref@@QEAA@PEAUNode@@@Z"(ptr %m0, ptr %v47)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v49, ptr align 8 %m0, i64 8, i1 false)
  %t4 = call ptr @"??BRef@@QEBAPEAUNode@@XZ"(ptr %v48)
  %t5 = icmp eq ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  %t7 = call ptr @"??BRef@@QEBAPEAUNode@@XZ"(ptr %v49)
  %t8 = icmp eq ptr %t7, null
  br i1 %t8, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 1, %L4 ], [ 2, %L5 ]
  %t10 = add nsw i32 %t6, %t9
  %t11 = call ptr @"??BRef@@QEBAPEAUNode@@XZ"(ptr %v49)
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t13 = phi i32 [ 100, %L7 ], [ 200, %L8 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = call ptr @"??BRef@@QEBAPEAUNode@@XZ"(ptr %v49)
  %t16 = icmp eq ptr %t15, %v47
  br i1 %t16, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t17 = phi i32 [ 1000, %L10 ], [ 2000, %L11 ]
  %t18 = add nsw i32 %t14, %t17
  store i32 %t18, ptr %v50, align 4
  %t19 = load i32, ptr %v50, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = call ptr @"??BRef@@QEBAPEAUNode@@XZ"(ptr %v49)
  store ptr %t21, ptr %m2, align 8
  %t22 = getelementptr inbounds i8, ptr %m2, i64 8
  %t23 = call ptr @"??BRef@@QEBAPEAUNode@@XZ"(ptr %v48)
  store ptr %t23, ptr %t22, align 8
  store ptr %m2, ptr %m1, align 8
  %t24 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t24, align 8
  %t25 = call i32 @"?ids@@YAHV?$initializer_list@PEAUResource@@@std@@@Z"(ptr %m1)
  %t26 = add nsw i32 %t20, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0Ref@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Ref@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ref@@QEAA@PEAUNode@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ref@@QEAA@PEAUNode@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BRef@@QEBAPEAUNode@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BRef@@QEBAPEAUNode@@XZ" = comdat any

define internal i32 @"?ids@@YAHV?$initializer_list@PEAUResource@@@std@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store i32 0, ptr %v44, align 4
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call ptr @"?begin@?$initializer_list@PEAUResource@@@std@@QEBAPEBQEAUResource@@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@PEAUResource@@@std@@QEBAPEBQEAUResource@@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %t6, align 8
  store ptr %t7, ptr %v45, align 8
  %t8 = load i32, ptr %v44, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %v45, align 8
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = load ptr, ptr %v45, align 8
  %t13 = load i32, ptr %t12, align 4
  br label %L7
L6:
  br label %L7
L7:
  %t14 = phi i32 [ %t13, %L5 ], [ 0, %L6 ]
  %t15 = add nsw i32 %t9, %t14
  store i32 %t15, ptr %v44, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v44, align 4
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEAUResource@@@std@@QEBAPEBQEAUResource@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEAUResource@@@std@@QEBAPEBQEAUResource@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@PEAUResource@@@std@@QEBAPEBQEAUResource@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@PEAUResource@@@std@@QEBAPEBQEAUResource@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

