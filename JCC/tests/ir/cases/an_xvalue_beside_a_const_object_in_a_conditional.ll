target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?kept@@3UA@@B" = internal constant [4 x i8] c"\05\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  store i32 0, ptr %v48, align 4
  store i32 0, ptr %v49, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v49, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v48, align 4
  %t3 = mul nsw i32 %t2, 31
  %t4 = load i32, ptr %v49, align 4
  %t5 = icmp ne i32 %t4, 0
  %t6 = call i32 @"?made@@YAH_N@Z"(i1 zeroext %t5)
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %v48, align 4
  %t8 = call ptr @"??0A@@QEAA@H@Z"(ptr %v50, i32 2)
  %t9 = call ptr @"??0A@@QEAA@H@Z"(ptr %v51, i32 8)
  %t10 = load i32, ptr %v48, align 4
  %t11 = mul nsw i32 %t10, 31
  %t12 = load i32, ptr %v49, align 4
  %t13 = icmp ne i32 %t12, 0
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v51)
  br label %L7
L6:
  %t15 = call ptr @"??0A@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v50)
  br label %L7
L7:
  %t16 = load i32, ptr %m0, align 4
  %t17 = add nsw i32 %t11, %t16
  %t18 = load i32, ptr %v50, align 4
  %t19 = mul nsw i32 %t18, 3
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr %v48, align 4
  %t21 = call ptr @"??0A@@QEAA@XZ"(ptr %v52)
  %t22 = load i32, ptr %v48, align 4
  %t23 = mul nsw i32 %t22, 31
  %t24 = load i32, ptr %v49, align 4
  %t25 = icmp ne i32 %t24, 0
  br i1 %t25, label %L8, label %L9
L8:
  br label %L10
L9:
  br label %L10
L10:
  %t26 = phi ptr [ @"?kept@@3UA@@B", %L8 ], [ %v52, %L9 ]
  %t27 = load i32, ptr %v49, align 4
  %t28 = icmp ne i32 %t27, 0
  br i1 %t28, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t29 = phi ptr [ @"?kept@@3UA@@B", %L11 ], [ %v52, %L12 ]
  %t30 = icmp eq ptr %t26, %t29
  %t31 = zext i1 %t30 to i32
  %t32 = add nsw i32 %t23, %t31
  store i32 %t32, ptr %v48, align 4
  %t33 = load i32, ptr %v48, align 4
  %t34 = mul nsw i32 %t33, 31
  %t35 = zext i1 true to i32
  %t36 = add nsw i32 %t34, %t35
  %t37 = zext i1 true to i32
  %t38 = mul nsw i32 2, %t37
  %t39 = add nsw i32 %t36, %t38
  store i32 %t39, ptr %v48, align 4
  %t40 = load i32, ptr %v48, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = load i32, ptr %v49, align 4
  %t43 = icmp ne i32 %t42, 0
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  %t44 = call ptr @"??0A@@QEAA@XZ"(ptr %m1)
  %t45 = getelementptr inbounds i8, ptr %m1, i64 4
  %t46 = call ptr @"??0A@@QEAA@XZ"(ptr %t45)
  %t47 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 4, ptr %t47, align 4
  %t48 = call i32 @"??$of@UWhole@@@@YAHAEBUWhole@@_N@Z"(ptr %m1, i1 zeroext %t43)
  %t49 = add nsw i32 %t41, %t48
  store i32 %t49, ptr %v48, align 4
  %t50 = load i32, ptr %v48, align 4
  %t51 = srem i32 %t50, 1000003
  store i32 %t51, ptr %v48, align 4
  br label %L3
L3:
  %t52 = load i32, ptr %v49, align 4
  %t53 = add nsw i32 %t52, 1
  store i32 %t53, ptr %v49, align 4
  br label %L1
L4:
  %t54 = load i32, ptr %v48, align 4
  ret i32 %t54
}

define linkonce_odr dso_local i32 @"?made@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v30 = alloca i8, align 1
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v30, align 1
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %v32, i32 3)
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %v33, i32 7)
  %t3 = load i8, ptr %v30, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v34, ptr %v32)
  br label %L3
L2:
  %t6 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v34, ptr %v33)
  br label %L3
L3:
  %t7 = load i8, ptr %v30, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L4, label %L5
L4:
  %t9 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v35, ptr %v33)
  br label %L6
L5:
  %t10 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v35, ptr %v32)
  br label %L6
L6:
  %t11 = load i32, ptr %v34, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = load i32, ptr %v35, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v33, align 4
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

$"?made@@YAH_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %v19, align 8
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@UWhole@@@@YAHAEBUWhole@@_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca i8, align 1
  %v45 = alloca [12 x i8], align 4
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v42, align 1
  %t1 = call ptr @"??0A@@QEAA@XZ"(ptr %v45)
  %t2 = getelementptr inbounds i8, ptr %v45, i64 4
  %t3 = call ptr @"??0A@@QEAA@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 4, ptr %t4, align 4
  %t5 = load i8, ptr %v42, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %v41, align 8
  %t8 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %m0, i64 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 4
  %t11 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t9, ptr %t10)
  %t12 = getelementptr inbounds i8, ptr %m0, i64 8
  %t13 = getelementptr inbounds i8, ptr %t7, i64 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %t12, align 4
  br label %L3
L2:
  %t15 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v45)
  %t16 = getelementptr inbounds i8, ptr %m0, i64 4
  %t17 = getelementptr inbounds i8, ptr %v45, i64 4
  %t18 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t16, ptr %t17)
  %t19 = getelementptr inbounds i8, ptr %m0, i64 8
  %t20 = getelementptr inbounds i8, ptr %v45, i64 8
  %t21 = load i32, ptr %t20, align 4
  store i32 %t21, ptr %t19, align 4
  br label %L3
L3:
  store ptr %m0, ptr %v46, align 8
  %t22 = load ptr, ptr %v46, align 8
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 7
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %v45, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t27, %t31
  %t33 = load ptr, ptr %v46, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t32, %t35
  ret i32 %t36
}

$"??$of@UWhole@@@@YAHAEBUWhole@@_N@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

