target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %v30 = alloca [12 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 9, ptr %v31, align 4
  store ptr null, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v32, align 8
  br label %L3
L2:
  store i8 1, ptr %m1, align 1
  %t3 = call ptr @"??0Attr@@QEAA@XZ"(ptr %m0)
  %t4 = call ptr @"?Add@Menu@@QEAAAEAUSec@@HAEBUAttr@@@Z"(ptr %v30, i32 5, ptr %m0)
  br label %L3
L3:
  %t5 = phi ptr [ %t2, %L1 ], [ %t4, %L2 ]
  store ptr %t5, ptr %v33, align 8
  %t6 = load i8, ptr %m1, align 1
  %t7 = icmp ne i8 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  call void @"??1Attr@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L5
L5:
  %t8 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t8, ptr %v34, align 4
  store ptr %v31, ptr %v32, align 8
  %t9 = load ptr, ptr %v32, align 8
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L6, label %L7
L6:
  %t11 = load ptr, ptr %v32, align 8
  br label %L8
L7:
  store i8 1, ptr %m3, align 1
  %t12 = call ptr @"??0Attr@@QEAA@XZ"(ptr %m2)
  %t13 = call ptr @"?Add@Menu@@QEAAAEAUSec@@HAEBUAttr@@@Z"(ptr %v30, i32 7, ptr %m2)
  br label %L8
L8:
  %t14 = phi ptr [ %t11, %L6 ], [ %t13, %L7 ]
  store ptr %t14, ptr %v35, align 8
  %t15 = load i8, ptr %m3, align 1
  %t16 = icmp ne i8 %t15, 0
  br i1 %t16, label %L9, label %L10
L9:
  call void @"??1Attr@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m3, align 1
  br label %L10
L10:
  %t17 = load ptr, ptr %v33, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = load ptr, ptr %v35, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t19, %t22
  %t24 = load i32, ptr %v34, align 4
  %t25 = mul nsw i32 %t24, 100000
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr @"?log_@@3HA", align 4
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0Attr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Attr@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Add@Menu@@QEAAAEAUSec@@HAEBUAttr@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  store ptr %a1, ptr %v27, align 8
  %t0 = load i32, ptr %v26, align 4
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t4, i64 %t9
  store i32 %t3, ptr %t10, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  %t16 = sext i32 %t14 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t11, i64 %t17
  ret ptr %t18
}

$"?Add@Menu@@QEAAAEAUSec@@HAEBUAttr@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Attr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log_@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?log_@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Attr@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

