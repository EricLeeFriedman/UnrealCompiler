target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal float @"lambda.0"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v30, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v30, align 8
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load float, ptr %t6, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi float [ %t7, %L1 ], [ 0x0000000000000000, %L2 ]
  ret float %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 16
  %v30 = alloca [16 x i8], align 16
  %v31 = alloca i8, align 1
  %v32 = alloca [32 x i8], align 16
  %v33 = alloca [64 x i8], align 16
  %v34 = alloca i32, align 4
  %t0 = call ptr @"??0Style@@QEAA@XZ"(ptr %v30)
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %v31, align 1
  %t2 = load i8, ptr %v31, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i8
  store i8 %t4, ptr %m0, align 1
  %t5 = getelementptr inbounds i8, ptr %m0, i64 16
  %t6 = call ptr @"??0Style@@QEAA@AEBU0@@Z"(ptr %t5, ptr %v30)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v32, ptr align 16 %m0, i64 32, i1 false)
  %t7 = call ptr @"??0?$Instance@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v33, ptr %v32)
  store i32 0, ptr %v34, align 4
  %t8 = sext i32 48 to i64
  %t9 = icmp eq i64 64, %t8
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load i32, ptr %v34, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v34, align 4
  br label %L2
L2:
  %t12 = getelementptr inbounds i8, ptr %v33, i64 32
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = sext i32 16 to i64
  %t15 = urem i64 %t13, %t14
  %t16 = sext i32 0 to i64
  %t17 = icmp eq i64 %t15, %t16
  br i1 %t17, label %L3, label %L4
L3:
  %t18 = load i32, ptr %v34, align 4
  %t19 = add nsw i32 %t18, 2
  store i32 %t19, ptr %v34, align 4
  br label %L4
L4:
  %t20 = getelementptr inbounds i8, ptr %v33, i64 32
  %t21 = ptrtoint ptr %t20 to i64
  %t22 = ptrtoint ptr %v33 to i64
  %t23 = sub i64 %t21, %t22
  %t24 = sext i32 32 to i64
  %t25 = icmp eq i64 %t23, %t24
  br i1 %t25, label %L5, label %L6
L5:
  %t26 = load i32, ptr %v34, align 4
  %t27 = add nsw i32 %t26, 4
  store i32 %t27, ptr %v34, align 4
  br label %L6
L6:
  %t28 = getelementptr inbounds i8, ptr %v33, i64 32
  %t29 = call float @"lambda.0"(ptr %t28)
  %t30 = fcmp oeq float %t29, 0x4008000000000000
  br i1 %t30, label %L7, label %L8
L7:
  %t31 = load i32, ptr %v34, align 4
  %t32 = add nsw i32 %t31, 8
  store i32 %t32, ptr %v34, align 4
  br label %L8
L8:
  %t33 = load i32, ptr %v34, align 4
  %t34 = getelementptr inbounds i8, ptr %v33, i64 32
  %t35 = getelementptr inbounds i8, ptr %t34, i64 16
  %t36 = getelementptr inbounds i8, ptr %v32, i64 16
  ret i32 %t33
}

define linkonce_odr dso_local ptr @"??0Style@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 16, i1 false)
  %t2 = sitofp i32 1 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = sitofp i32 2 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = sitofp i32 3 to float
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = sitofp i32 4 to float
  store float %t8, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Style@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Style@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 16, i1 false)
  %t2 = load ptr, ptr %v15, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load float, ptr %t5, align 4
  store float %t6, ptr %t1, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 4
  %t8 = load ptr, ptr %v15, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load float, ptr %t11, align 4
  store float %t12, ptr %t7, align 4
  %t13 = getelementptr inbounds i8, ptr %t1, i64 8
  %t14 = load ptr, ptr %v15, align 8
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load float, ptr %t17, align 4
  store float %t18, ptr %t13, align 4
  %t19 = getelementptr inbounds i8, ptr %t1, i64 12
  %t20 = load ptr, ptr %v15, align 8
  %t21 = sext i32 3 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load float, ptr %t23, align 4
  store float %t24, ptr %t19, align 4
  %t25 = load ptr, ptr %this.addr, align 8
  ret ptr %t25
}

$"??0Style@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Instance@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 24, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load ptr, ptr %v27, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 16, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 16
  %t5 = getelementptr inbounds i8, ptr %t3, i64 16
  %t6 = call ptr @"??0Style@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Instance@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

