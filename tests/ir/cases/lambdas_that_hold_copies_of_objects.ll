target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call i32 @"?sum@Arr@@QEBAHXZ"(ptr %t0)
  %t2 = load i32, ptr %v51, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v50, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call i32 @"?sum@Arr@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v50, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v53, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %v49, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v55, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca i32, align 4
  %v52 = alloca [24 x i8], align 8
  %v54 = alloca i8, align 1
  %v56 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Arr@@QEAA@H@Z"(ptr %v49, i32 4)
  %t1 = call ptr @"??0Arr@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v49)
  %t2 = call i32 @"??$apply@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@H@Z"(ptr %m0, i32 3)
  store i32 %t2, ptr %v50, align 4
  call void @"??1Arr@@QEAA@XZ"(ptr %m0)
  %t3 = call ptr @"??0Arr@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v49)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 16
  %t5 = load i32, ptr %v50, align 4
  store i32 %t5, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v52, ptr align 8 %m1, i64 24, i1 false)
  %t6 = call i32 @"??$apply@V<lambda_2>@?0??run@@YAHXZ@@@YAHAEBV<lambda_2>@?0??run@@YAHXZ@H@Z"(ptr %v52, i32 5)
  %t7 = call i32 @"lambda.0"(ptr %v52, i32 1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v50, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v50, align 4
  %t11 = call ptr @"?live@@YAAEAHXZ"()
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp ne i32 %t12, 2
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = sub nsw i32 0, 1
  call void @"??1Arr@@QEAA@XZ"(ptr %v52)
  call void @"??1Arr@@QEAA@XZ"(ptr %v49)
  ret i32 %t14
L2:
  call void @"??1Arr@@QEAA@XZ"(ptr %v52)
  %t15 = load i32, ptr %v50, align 4
  %t16 = icmp sgt i32 %t15, 0
  %t17 = zext i1 %t16 to i8
  store i8 %t17, ptr %v54, align 1
  %t18 = load i8, ptr %v54, align 1
  %t19 = trunc i8 %t18 to i1
  br i1 %t19, label %L3, label %L4
L3:
  %t20 = call ptr @"??0Arr@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v49)
  store i8 1, ptr %m3, align 1
  %t21 = call i32 @"??$apply@V<lambda_3>@?0??run@@YAHXZ@@@YAHAEBV<lambda_3>@?0??run@@YAHXZ@H@Z"(ptr %m2, i32 100)
  br label %L5
L4:
  br label %L5
L5:
  %t22 = phi i32 [ %t21, %L3 ], [ 0, %L4 ]
  %t23 = load i32, ptr %v50, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v50, align 4
  %t25 = load i8, ptr %m3, align 1
  %t26 = icmp ne i8 %t25, 0
  br i1 %t26, label %L6, label %L7
L6:
  call void @"??1Arr@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m3, align 1
  br label %L7
L7:
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  store i32 1000, ptr %v56, align 4
  %t27 = call i32 @"?total@Data@@QEAAHAEBUArr@@H@Z"(ptr %v56, ptr %v49, i32 7)
  %t28 = load i32, ptr %v50, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v50, align 4
  %t30 = load i32, ptr %v50, align 4
  %t31 = call ptr @"?live@@YAAEAHXZ"()
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 100000
  %t34 = add nsw i32 %t30, %t33
  %t35 = call ptr @"?copies@@YAAEAHXZ"()
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 1000000
  %t38 = add nsw i32 %t34, %t37
  call void @"??1Arr@@QEAA@XZ"(ptr %v49)
  ret i32 %t38
}

define linkonce_odr dso_local ptr @"??0Arr@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  store ptr %t5, ptr %t1, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load i32, ptr %v19, align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = call ptr @"?live@@YAAEAHXZ"()
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t11 = load i32, ptr %v25, align 4
  %t12 = load i32, ptr %v19, align 4
  %t13 = icmp slt i32 %t11, %t12
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load i32, ptr %v25, align 4
  %t15 = add nsw i32 %t14, 1
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load i32, ptr %v25, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  store i32 %t15, ptr %t21, align 4
  br label %L3
L3:
  %t22 = load i32, ptr %v25, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v25, align 4
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??0Arr@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Arr@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  store ptr %t7, ptr %t1, align 8
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = load ptr, ptr %v21, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t8, align 4
  %t12 = call ptr @"?live@@YAAEAHXZ"()
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %t12, align 4
  %t15 = call ptr @"?copies@@YAAEAHXZ"()
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %t15, align 4
  store i32 0, ptr %v26, align 4
  br label %L1
L1:
  %t18 = load i32, ptr %v26, align 4
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp slt i32 %t18, %t21
  br i1 %t22, label %L2, label %L4
L2:
  %t23 = load ptr, ptr %v21, align 8
  %t24 = load ptr, ptr %t23, align 8
  %t25 = load i32, ptr %v26, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t24, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = load ptr, ptr %this.addr, align 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = load i32, ptr %v26, align 4
  %t33 = sext i32 %t32 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %t31, i64 %t34
  store i32 %t29, ptr %t35, align 4
  br label %L3
L3:
  %t36 = load i32, ptr %v26, align 4
  %t37 = add nsw i32 %t36, 1
  store i32 %t37, ptr %v26, align 4
  br label %L1
L4:
  %t38 = load ptr, ptr %this.addr, align 8
  ret ptr %t38
}

$"??0Arr@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@Arr@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v27, align 4
  store i32 0, ptr %v28, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v28, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %v28, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v27, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v27, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v28, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v28, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v27, align 4
  ret i32 %t16
}

$"?sum@Arr@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$apply@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v30, align 8
  store i32 %a1, ptr %v31, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %v31, align 4
  %t2 = call i32 @"lambda.1"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$apply@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Arr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??_V@YAXPEAX@Z"(ptr %t1)
  br label %L3
L3:
  %t3 = call ptr @"?live@@YAAEAHXZ"()
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, -1
  store i32 %t5, ptr %t3, align 4
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Arr@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$apply@V<lambda_2>@?0??run@@YAHXZ@@@YAHAEBV<lambda_2>@?0??run@@YAHXZ@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v30, align 8
  store i32 %a1, ptr %v31, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %v31, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$apply@V<lambda_2>@?0??run@@YAHXZ@@@YAHAEBV<lambda_2>@?0??run@@YAHXZ@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?live@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??live@@YAAEAHXZ@4HA"
}

$"?live@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$apply@V<lambda_3>@?0??run@@YAHXZ@@@YAHAEBV<lambda_3>@?0??run@@YAHXZ@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v30, align 8
  store i32 %a1, ptr %v31, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %v31, align 4
  %t2 = call i32 @"lambda.2"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$apply@V<lambda_3>@?0??run@@YAHXZ@@@YAHAEBV<lambda_3>@?0??run@@YAHXZ@H@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?total@Data@@QEAAHAEBUArr@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  store i32 %a1, ptr %v45, align 4
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"??0Arr@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  %t3 = load i32, ptr %v45, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 24
  store ptr %t4, ptr %t5, align 8
  %t6 = load ptr, ptr %v44, align 8
  %t7 = call ptr @"??0Arr@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t6)
  %t8 = call i32 @"??$both@V<lambda_1>@?0??total@Data@@QEAAHAEBUArr@@H@Z@V<lambda_2>@?0??23@QEAAH0H@Z@@@YAHAEBV<lambda_1>@?0??total@Data@@QEAAHAEBUArr@@H@Z@AEBV<lambda_2>@?0??12@QEAAH0H@Z@@Z"(ptr %m0, ptr %m1)
  call void @"??1Arr@@QEAA@XZ"(ptr %m1)
  call void @"??1Arr@@QEAA@XZ"(ptr %m0)
  ret i32 %t8
}

$"?total@Data@@QEAAHAEBUArr@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?copies@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??copies@@YAAEAHXZ@4HA"
}

$"?copies@@YAAEAHXZ" = comdat any

define internal i32 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v45, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 24
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call i32 @"?sum@Arr@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v45, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$both@V<lambda_1>@?0??total@Data@@QEAAHAEBUArr@@H@Z@V<lambda_2>@?0??23@QEAAH0H@Z@@@YAHAEBV<lambda_1>@?0??total@Data@@QEAAHAEBUArr@@H@Z@AEBV<lambda_2>@?0??12@QEAAH0H@Z@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  store i32 1, ptr %v40, align 4
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"lambda.5"(ptr %t0, ptr %v40)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v37, align 8
  %t4 = call i32 @"lambda.4"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$both@V<lambda_1>@?0??total@Data@@QEAAHAEBUArr@@H@Z@V<lambda_2>@?0??23@QEAAH0H@Z@@@YAHAEBV<lambda_1>@?0??total@Data@@QEAAHAEBUArr@@H@Z@AEBV<lambda_2>@?0??12@QEAAH0H@Z@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

$"?n@?1??live@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??live@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1??copies@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??copies@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

