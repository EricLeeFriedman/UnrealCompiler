target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v103 = alloca ptr, align 8
  %v104 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v103, align 8
  store i32 %a0, ptr %v104, align 4
  %t0 = load ptr, ptr %v103, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v104, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v105 = alloca ptr, align 8
  %v107 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v105, align 8
  store i32 %a0, ptr %v107, align 4
  %t0 = load ptr, ptr %v105, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v107, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v109 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v109, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [64 x i8], align 16
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v102 = alloca [272 x i8], align 16
  %v103 = alloca [4 x i8], align 4
  %v105 = alloca [4 x i8], align 4
  %v106 = alloca [64 x i8], align 16
  %v108 = alloca [64 x i8], align 16
  %v109 = alloca [4 x i8], align 4
  %v110 = alloca [4 x i8], align 4
  %v111 = alloca [4 x i8], align 16
  %v112 = alloca ptr, align 8
  %t0 = call ptr @"??0Func@@QEAA@XZ"(ptr %v102)
  %t1 = getelementptr inbounds i8, ptr %v102, i64 64
  %t2 = call ptr @"??0Func@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v102, i64 128
  %t4 = call ptr @"??0Func@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v102, i64 192
  %t6 = call ptr @"??0Func@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %v102, i64 256
  store i32 0, ptr %t7, align 4
  %t8 = call ptr @"??0T@@QEAA@H@Z"(ptr %v103, i32 3)
  %t9 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v103)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 4, i1 false)
  %t10 = call ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@Func@@QEAA@V<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m0, ptr %m1)
  call void @"?add@Registry@@QEAAXUFunc@@@Z"(ptr %v102, ptr %m0)
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 64
  %t13 = getelementptr inbounds i8, ptr %v102, i64 %t12
  %t14 = call i32 @"??RFunc@@QEAAHH@Z"(ptr %t13, i32 2)
  call void @"?put@@YAXH@Z"(i32 %t14)
  call void @"??1T@@QEAA@XZ"(ptr %v103)
  %t15 = getelementptr inbounds i8, ptr %v102, i64 192
  call void @"??1Func@@QEAA@XZ"(ptr %t15)
  %t16 = getelementptr inbounds i8, ptr %v102, i64 128
  call void @"??1Func@@QEAA@XZ"(ptr %t16)
  %t17 = getelementptr inbounds i8, ptr %v102, i64 64
  call void @"??1Func@@QEAA@XZ"(ptr %t17)
  call void @"??1Func@@QEAA@XZ"(ptr %v102)
  %t18 = call ptr @"??0T@@QEAA@H@Z"(ptr %v105, i32 5)
  %t19 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m4, ptr %v105)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 4, i1 false)
  %t20 = call ptr @"??$?0V<lambda_2>@?0??run@@YAHXZ@@Func@@QEAA@V<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %v106, ptr %m3)
  %t21 = call ptr @"??$mv@UFunc@@@@YA$$QEAUFunc@@AEAU0@@Z"(ptr %v106)
  %t22 = call ptr @"??0Func@@QEAA@$$QEAU0@@Z"(ptr %v108, ptr %t21)
  %t23 = call i32 @"??RFunc@@QEAAHH@Z"(ptr %v108, i32 3)
  call void @"?put@@YAXH@Z"(i32 %t23)
  call void @"??1Func@@QEAA@XZ"(ptr %v108)
  call void @"??1Func@@QEAA@XZ"(ptr %v106)
  call void @"??1T@@QEAA@XZ"(ptr %v105)
  %t24 = call ptr @"??0T@@QEAA@H@Z"(ptr %v109, i32 6)
  %t25 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m5, ptr %v109)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v110, ptr align 4 %m5, i64 4, i1 false)
  %t26 = call ptr @"??$mv@V<lambda_3>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_3>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %v110)
  %t27 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v111, ptr %t26)
  store ptr %v111, ptr %v112, align 8
  %t28 = load ptr, ptr %v112, align 8
  %t29 = call i32 @"lambda.0"(ptr %t28)
  call void @"?put@@YAXH@Z"(i32 %t29)
  %t30 = load ptr, ptr %v112, align 8
  call void @"??$destruct_items@V<lambda_3>@?0??run@@YAHXZ@@@YAXPEAV<lambda_3>@?0??run@@YAHXZ@H@Z"(ptr %t30, i32 1)
  call void @"??1T@@QEAA@XZ"(ptr %v110)
  call void @"??1T@@QEAA@XZ"(ptr %v109)
  call void @"?put@@YAXH@Z"(i32 999)
  %t31 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0Func@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 48
  store ptr null, ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Func@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v21, align 4
  call void @"?put@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  call void @"?put@@YAXH@Z"(i32 %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0T@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@Func@@QEAA@V<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 48
  store ptr @"?ops@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@2UOps@@B", ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v77, align 8
  %t5 = call ptr @"??$mv@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t4)
  %t6 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %t3, ptr %t5)
  call void @"??1T@@QEAA@XZ"(ptr %a0)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0V<lambda_1>@?0??run@@YAHXZ@@Func@@QEAA@V<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"?add@Registry@@QEAAXUFunc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = call ptr @"??$mv@UFunc@@@@YA$$QEAUFunc@@AEAU0@@Z"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 256
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = sext i32 %t5 to i64
  %t8 = mul i64 %t7, 64
  %t9 = getelementptr inbounds i8, ptr %t2, i64 %t8
  %t10 = call ptr @"??4Func@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t9, ptr %t1)
  call void @"??1Func@@QEAA@XZ"(ptr %a0)
  ret void
}

$"?add@Registry@@QEAAXUFunc@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RFunc@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v87, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %v87, align 4
  %t6 = call i32 %t3(ptr %t4, i32 %t5)
  ret i32 %t6
}

$"??RFunc@@QEAAHH@Z" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  call void @"?put@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Func@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 48
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 24
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  call void %t8(ptr %t9)
  br label %L3
L3:
  br label %L1
L1:
  %t10 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Func@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_2>@?0??run@@YAHXZ@@Func@@QEAA@V<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 48
  store ptr @"?ops@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@2UOps@@B", ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v77, align 8
  %t5 = call ptr @"??$mv@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t4)
  %t6 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %t3, ptr %t5)
  call void @"??1T@@QEAA@XZ"(ptr %a0)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0V<lambda_2>@?0??run@@YAHXZ@@Func@@QEAA@V<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UFunc@@@@YA$$QEAUFunc@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  ret ptr %t0
}

$"??$mv@UFunc@@@@YA$$QEAUFunc@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Func@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 48
  %t3 = load ptr, ptr %v82, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 48
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t2, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 48
  %t8 = load ptr, ptr %t7, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 48
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 16
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = load ptr, ptr %v82, align 8
  call void %t14(ptr %t15, ptr %t16)
  br label %L2
L2:
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0Func@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_3>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_3>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_3>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_3>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  call void @"?put@@YAXH@Z"(i32 %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0T@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$destruct_items@V<lambda_3>@?0??run@@YAHXZ@@@YAXPEAV<lambda_3>@?0??run@@YAHXZ@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v96 = alloca ptr, align 8
  %v97 = alloca i32, align 4
  store ptr %a0, ptr %v96, align 8
  store i32 %a1, ptr %v97, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v97, align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr %v97, align 4
  %t2 = icmp ne i32 %t0, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %v96, align 8
  call void @"??1T@@QEAA@XZ"(ptr %t3)
  %t4 = load ptr, ptr %v96, align 8
  %t5 = mul i64 1, 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  store ptr %t6, ptr %v96, align 8
  br label %L1
L3:
  ret void
}

$"??$destruct_items@V<lambda_3>@?0??run@@YAHXZ@@@YAXPEAV<lambda_3>@?0??run@@YAHXZ@H@Z" = comdat any

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"?call@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAHPEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %a0, ptr %v59, align 8
  store i32 %a1, ptr %v60, align 4
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %v60, align 4
  %t2 = call i32 @"lambda.1"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?call@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAHPEAXH@Z" = comdat any

define linkonce_odr dso_local void @"?copy@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAXPEBX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  store ptr %a1, ptr %v63, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?copy@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAXPEBX@Z" = comdat any

define linkonce_odr dso_local void @"?move@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAX0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v66, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load ptr, ptr %v66, align 8
  %t2 = call ptr @"??$mv@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t1)
  %t3 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %t2)
  ret void
}

$"?move@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAX0@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

$"?destroy@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Func@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 48
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 24
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  call void %t8(ptr %t9)
  br label %L2
L2:
  %t10 = load ptr, ptr %v84, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 48
  %t12 = load ptr, ptr %t11, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 48
  store ptr %t12, ptr %t14, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 48
  %t17 = load ptr, ptr %t16, align 8
  %t18 = icmp ne ptr %t17, null
  br i1 %t18, label %L3, label %L4
L3:
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 48
  %t21 = load ptr, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 16
  %t23 = load ptr, ptr %t22, align 8
  %t24 = load ptr, ptr %this.addr, align 8
  %t25 = load ptr, ptr %v84, align 8
  call void %t23(ptr %t24, ptr %t25)
  br label %L4
L4:
  %t26 = load ptr, ptr %this.addr, align 8
  ret ptr %t26
}

$"??4Func@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?call@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAHPEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %a0, ptr %v59, align 8
  store i32 %a1, ptr %v60, align 4
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %v60, align 4
  %t2 = call i32 @"lambda.2"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?call@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAHPEAXH@Z" = comdat any

define linkonce_odr dso_local void @"?copy@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAXPEBX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  store ptr %a1, ptr %v63, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?copy@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAXPEBX@Z" = comdat any

define linkonce_odr dso_local void @"?move@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAX0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v66, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load ptr, ptr %v66, align 8
  %t2 = call ptr @"??$mv@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t1)
  %t3 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %t2)
  ret void
}

$"?move@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAX0@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

$"?destroy@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

$"?ops@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@2UOps@@B" = comdat any

@"?ops@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@2UOps@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, ptr }> <{ ptr @"?call@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAHPEAXH@Z", ptr @"?copy@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAXPEBX@Z", ptr @"?move@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAX0@Z", ptr @"?destroy@?$OpsFor@V<lambda_1>@?0??run@@YAHXZ@@@SAXPEAX@Z" }>, comdat, align 8

$"?ops@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@2UOps@@B" = comdat any

@"?ops@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@2UOps@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, ptr }> <{ ptr @"?call@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAHPEAXH@Z", ptr @"?copy@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAXPEBX@Z", ptr @"?move@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAX0@Z", ptr @"?destroy@?$OpsFor@V<lambda_2>@?0??run@@YAHXZ@@@SAXPEAX@Z" }>, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

