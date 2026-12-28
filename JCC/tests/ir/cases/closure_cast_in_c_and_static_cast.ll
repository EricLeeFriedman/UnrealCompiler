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

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v35 = alloca i8, align 1
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca [1 x i8], align 1
  store i32 0, ptr %v31, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v32, i32 4)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v33, ptr %v32)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v33)
  %t3 = call i32 @"??$c_both@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %m0)
  %t4 = load i32, ptr %v31, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v31, align 4
  %t6 = load i32, ptr %v31, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = call ptr @"??$c_move@V<lambda_1>@?2??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?2??run@@YAHXZ@AEAV0?2??1@YAHXZ@@Z"(ptr %v33)
  %t9 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %t8)
  %t10 = call i32 @"lambda.0"(ptr %m1)
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"??$c_move@V<lambda_1>@?2??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?2??run@@YAHXZ@AEAV0?2??1@YAHXZ@@Z"(ptr %v33)
  %t13 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %t12)
  %t14 = call i32 @"lambda.0"(ptr %m2)
  %t15 = mul nsw i32 %t14, 3
  %t16 = add nsw i32 %t11, %t15
  store i32 %t16, ptr %v31, align 4
  call void @"??1C@@QEAA@XZ"(ptr %m2)
  call void @"??1C@@QEAA@XZ"(ptr %m1)
  %t17 = zext i1 false to i8
  store i8 %t17, ptr %v35, align 1
  %t18 = load i8, ptr %v35, align 1
  %t19 = trunc i8 %t18 to i1
  br i1 %t19, label %L1, label %L2
L1:
  %t20 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v36, ptr %v33)
  br label %L3
L2:
  %t21 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v36, ptr %v33)
  br label %L3
L3:
  %t22 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t23 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t22, ptr %v36)
  store ptr %t22, ptr %v37, align 8
  %t24 = load i32, ptr %v31, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = load ptr, ptr %v37, align 8
  %t27 = call i32 @"lambda.0"(ptr %t26)
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"lambda.0"(ptr %v36)
  %t30 = add nsw i32 %t28, %t29
  store i32 %t30, ptr %v31, align 4
  %t31 = load ptr, ptr %v37, align 8
  %t32 = icmp ne ptr %t31, null
  br i1 %t32, label %L4, label %L5
L4:
  call void @"??1C@@QEAA@XZ"(ptr %t31)
  call void @"??3@YAXPEAX_K@Z"(ptr %t31, i64 4)
  br label %L5
L5:
  call void @"??1C@@QEAA@XZ"(ptr %v36)
  call void @"??1C@@QEAA@XZ"(ptr %v33)
  call void @"??1C@@QEAA@XZ"(ptr %v32)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v38, ptr align 1 %m3, i64 1, i1 false)
  %t33 = load i32, ptr %v31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %v38, i64 1, i1 false)
  %t34 = call i32 @"lambda.1"(ptr %m4, i32 3)
  %t35 = add nsw i32 %t33, %t34
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %v38, i64 1, i1 false)
  %t36 = call i32 @"lambda.1"(ptr %m5, i32 4)
  %t37 = add nsw i32 %t35, %t36
  %t38 = mul nsw i32 %t37, 1000
  %t39 = load i32, ptr @"?c_n@@3HA", align 4
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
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

define linkonce_odr dso_local i32 @"??$c_both@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"lambda.0"(ptr %m0)
  %t3 = load ptr, ptr %v27, align 8
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t3)
  %t5 = call i32 @"lambda.0"(ptr %m1)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t2, %t6
  call void @"??1C@@QEAA@XZ"(ptr %m1)
  call void @"??1C@@QEAA@XZ"(ptr %m0)
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  ret i32 %t7
}

$"??$c_both@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z" = comdat any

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

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

