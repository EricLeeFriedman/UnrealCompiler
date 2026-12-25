target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = internal global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v42, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v45, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [64 x i8], align 64
  %m2 = alloca [64 x i8], align 64
  %v39 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  %v43 = alloca [64 x i8], align 64
  store i32 0, ptr %v39, align 4
  %t0 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v40, i32 7)
  %t1 = call i32 @"??$copied@V<lambda_1>@?2??run@@YAHXZ@@@YAHAEAV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %v40)
  %t2 = mul nsw i32 %t1, 3
  %t3 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v40)
  %t4 = call i32 @"??$moved@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %m0)
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v39, align 4
  call void @"??1Counted@@QEAA@XZ"(ptr %v40)
  call void @llvm.memset.p0.i64(ptr align 64 %m1, i8 0, i64 64, i1 false)
  store i32 5, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 64 %v43, ptr align 64 %m1, i64 64, i1 false)
  %t6 = load i32, ptr %v39, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = load i32, ptr @"?made@@3HA", align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??$copied@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v43)
  %t11 = add nsw i32 %t9, %t10
  call void @llvm.memcpy.p0.p0.i64(ptr align 64 %m2, ptr align 64 %v43, i64 64, i1 false)
  %t12 = call i32 @"??$moved@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %m2)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$copied@V<lambda_1>@?2??run@@YAHXZ@@@YAHAEAV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = load ptr, ptr %v26, align 8
  %t2 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  store ptr %t0, ptr %v29, align 8
  %t3 = load ptr, ptr %v29, align 8
  %t4 = call i32 @"lambda.0"(ptr %t3, i32 1)
  store i32 %t4, ptr %v30, align 4
  %t5 = load ptr, ptr %v29, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  call void @"??1Counted@@QEAA@XZ"(ptr %t5)
  call void @"??3@YAXPEAX_K@Z"(ptr %t5, i64 4)
  br label %L2
L2:
  %t7 = load i32, ptr %v30, align 4
  ret i32 %t7
}

$"??$copied@V<lambda_1>@?2??run@@YAHXZ@@@YAHAEAV<lambda_1>@?2??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = add nsw i32 %t4, 10
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$moved@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = load ptr, ptr %v32, align 8
  %t2 = call ptr @"??0Counted@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %t1)
  store ptr %t0, ptr %v35, align 8
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t4 = load ptr, ptr %v35, align 8
  %t5 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %t3, ptr %t4)
  store ptr %t3, ptr %v36, align 8
  %t6 = load ptr, ptr %v35, align 8
  %t7 = call i32 @"lambda.0"(ptr %t6, i32 1)
  %t8 = mul nsw i32 %t7, 100
  %t9 = load ptr, ptr %v36, align 8
  %t10 = call i32 @"lambda.0"(ptr %t9, i32 2)
  %t11 = add nsw i32 %t8, %t10
  %t12 = load ptr, ptr %v35, align 8
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = urem i64 %t13, 4
  %t15 = sext i32 0 to i64
  %t16 = icmp ne i64 %t14, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t11, %t17
  store i32 %t18, ptr %v37, align 4
  %t19 = load ptr, ptr %v35, align 8
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L1, label %L2
L1:
  call void @"??1Counted@@QEAA@XZ"(ptr %t19)
  call void @"??3@YAXPEAX_K@Z"(ptr %t19, i64 4)
  br label %L2
L2:
  %t21 = load ptr, ptr %v36, align 8
  %t22 = icmp ne ptr %t21, null
  br i1 %t22, label %L3, label %L4
L3:
  call void @"??1Counted@@QEAA@XZ"(ptr %t21)
  call void @"??3@YAXPEAX_K@Z"(ptr %t21, i64 4)
  br label %L4
L4:
  %t23 = load i32, ptr %v37, align 4
  call void @"??1Counted@@QEAA@XZ"(ptr %a0)
  ret i32 %t23
}

$"??$moved@V<lambda_1>@?2??run@@YAHXZ@@@YAHV<lambda_1>@?2??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?made@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$copied@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  %t1 = load ptr, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 64, i1 false)
  store ptr %t0, ptr %v29, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call i32 @"lambda.1"(ptr %t2, i32 1)
  store i32 %t3, ptr %v30, align 4
  %t4 = load ptr, ptr %v29, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t4, i64 64, i64 64)
  br label %L2
L2:
  %t6 = load i32, ptr %v30, align 4
  ret i32 %t6
}

$"??$copied@V<lambda_2>@?1??run@@YAHXZ@@@YAHAEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$moved@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [64 x i8], align 64
  %m1 = alloca [64 x i8], align 64
  %v32 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  %t1 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 64, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %m0, i64 64, i1 false)
  store ptr %t0, ptr %v35, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  %t3 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t3, i64 64, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %m1, i64 64, i1 false)
  store ptr %t2, ptr %v36, align 8
  %t4 = load ptr, ptr %v35, align 8
  %t5 = call i32 @"lambda.1"(ptr %t4, i32 1)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v36, align 8
  %t8 = call i32 @"lambda.1"(ptr %t7, i32 2)
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v35, align 8
  %t11 = ptrtoint ptr %t10 to i64
  %t12 = urem i64 %t11, 64
  %t13 = sext i32 0 to i64
  %t14 = icmp ne i64 %t12, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t9, %t15
  store i32 %t16, ptr %v37, align 4
  %t17 = load ptr, ptr %v35, align 8
  %t18 = icmp ne ptr %t17, null
  br i1 %t18, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t17, i64 64, i64 64)
  br label %L2
L2:
  %t19 = load ptr, ptr %v36, align 8
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L3, label %L4
L3:
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t19, i64 64, i64 64)
  br label %L4
L4:
  %t21 = load i32, ptr %v37, align 4
  ret i32 %t21
}

$"??$moved@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v19, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load i32, ptr @"?made@@3HA", align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr @"?made@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Counted@@QEAA@$$QEAU0@@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64, i64)

declare dso_local void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr, i64, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

