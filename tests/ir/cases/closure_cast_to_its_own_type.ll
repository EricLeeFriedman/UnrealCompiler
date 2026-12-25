target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c_n@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v35 = alloca i8, align 1
  %v36 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  store i32 0, ptr %v31, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v32, i32 4)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v33, ptr %v32)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v33)
  %t3 = call i32 @"lambda.0"(ptr %m0)
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v33)
  %t5 = call i32 @"lambda.0"(ptr %m1)
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t3, %t6
  %t8 = call ptr @"??$c_move@V<lambda_1>@?2??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?2??run@@YAHXZ@AEAV0?2??1@YAHXZ@@Z"(ptr %v33)
  %t9 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %t8)
  %t10 = call i32 @"lambda.0"(ptr %m2)
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t7, %t11
  %t13 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v33)
  %t14 = call i32 @"??$c_take@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %m3)
  %t15 = mul nsw i32 %t14, 7
  %t16 = add nsw i32 %t12, %t15
  %t17 = load i32, ptr %v31, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v31, align 4
  call void @"??1C@@QEAA@XZ"(ptr %m2)
  call void @"??1C@@QEAA@XZ"(ptr %m1)
  call void @"??1C@@QEAA@XZ"(ptr %m0)
  %t19 = zext i1 false to i8
  store i8 %t19, ptr %v35, align 1
  %t20 = load i8, ptr %v35, align 1
  %t21 = trunc i8 %t20 to i1
  br i1 %t21, label %L1, label %L2
L1:
  %t22 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v36, ptr %v33)
  br label %L3
L2:
  %t23 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v36, ptr %v33)
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  %t24 = load i8, ptr %v35, align 1
  %t25 = trunc i8 %t24 to i1
  br i1 %t25, label %L4, label %L5
L4:
  %t26 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v40, ptr %v33)
  br label %L6
L5:
  %t27 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v40, ptr %v33)
  br label %L6
L6:
  %t28 = zext i1 true to i8
  store i8 %t28, ptr %v35, align 1
  %t29 = load i32, ptr %v31, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = call i32 @"lambda.0"(ptr %v36)
  %t32 = add nsw i32 %t30, %t31
  %t33 = call i32 @"lambda.0"(ptr %v40)
  %t34 = mul nsw i32 %t33, 3
  %t35 = add nsw i32 %t32, %t34
  %t36 = load i8, ptr %v35, align 1
  %t37 = trunc i8 %t36 to i1
  br i1 %t37, label %L7, label %L8
L7:
  %t38 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m4, ptr %v33)
  br label %L9
L8:
  %t39 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m4, ptr %v33)
  br label %L9
L9:
  %t40 = call i32 @"??$c_take@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %m4)
  %t41 = mul nsw i32 %t40, 5
  %t42 = add nsw i32 %t35, %t41
  store i32 %t42, ptr %v31, align 4
  call void @"??1C@@QEAA@XZ"(ptr %v40)
  call void @"??1C@@QEAA@XZ"(ptr %v36)
  call void @"??1C@@QEAA@XZ"(ptr %v33)
  call void @"??1C@@QEAA@XZ"(ptr %v32)
  store i32 3, ptr %m5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %m5, i64 4, i1 false)
  %t43 = load i32, ptr %v31, align 4
  %t44 = mul nsw i32 %t43, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %v41, i64 4, i1 false)
  %t45 = call i32 @"lambda.1"(ptr %m6)
  %t46 = add nsw i32 %t44, %t45
  %t47 = mul nsw i32 %t46, 1000
  %t48 = load i32, ptr @"?c_n@@3HA", align 4
  %t49 = add nsw i32 %t47, %t48
  ret i32 %t49
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?c_n@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?c_n@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$c_move@V<lambda_1>@?2??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?2??run@@YAHXZ@AEAV0?2??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

$"??$c_move@V<lambda_1>@?2??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?2??run@@YAHXZ@AEAV0?2??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?c_n@@3HA", align 4
  %t6 = add nsw i32 %t5, 10
  store i32 %t6, ptr @"?c_n@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_take@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t1
}

$"??$c_take@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?c_n@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?c_n@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

