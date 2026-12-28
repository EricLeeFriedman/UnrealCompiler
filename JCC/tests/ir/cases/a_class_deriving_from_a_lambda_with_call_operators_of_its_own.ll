target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = trunc i64 8 to i32
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  %v37 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  store i32 4, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$make@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %v37, i32 %t1)
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  call void @"??$make@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %v39, i32 %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %v37, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v42, ptr align 4 %v39, i64 4, i1 false)
  %t4 = call i32 @"lambda.0"(ptr %v41, i32 1)
  %t5 = mul nsw i32 %t4, 1000000
  store i32 2, ptr %m4, align 4
  %t6 = call i32 @"lambda.2"(ptr %v42, ptr %m4)
  %t7 = mul nsw i32 %t6, 10000000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"lambda.0"(ptr %v37, i32 3)
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i8, ptr %m5, align 1
  %t12 = call zeroext i1 @"??R?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEBA_NUis_ready_arg_t@@@Z"(ptr %v37, i8 %t11)
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i8, ptr %m6, align 1
  %t16 = call i32 @"??R?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHUunpack_arg_t@@@Z"(ptr %v37, i8 %t15)
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t14, %t17
  store double 0x3FF0000000000000, ptr %m7, align 8
  %t19 = call i32 @"lambda.3"(ptr %v39, ptr %m7)
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t18, %t20
  %t22 = load i8, ptr %m8, align 1
  %t23 = call zeroext i1 @"??R?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEBA_NUis_ready_arg_t@@@Z"(ptr %v39, i8 %t22)
  br i1 %t23, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t24 = phi i32 [ 10000, %L4 ], [ 0, %L5 ]
  %t25 = add nsw i32 %t21, %t24
  %t26 = load i8, ptr %m9, align 1
  %t27 = call i32 @"??R?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAAHUunpack_arg_t@@@Z"(ptr %v39, i8 %t26)
  %t28 = mul nsw i32 %t27, 100000
  %t29 = add nsw i32 %t25, %t28
  ret i32 %t29
}

define linkonce_odr dso_local void @"??$make@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = call ptr @"??$move@V<lambda_1>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %v32)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %ret, i32 %t1)
  ret void
}

$"??$make@V<lambda_1>@?1??run@@YAHXZ@@@YA?AU?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$make@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = call ptr @"??$move@V<lambda_2>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %v32)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %ret, i32 %t1)
  ret void
}

$"??$make@V<lambda_2>@?1??run@@YAHXZ@@@YA?AU?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??R?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEBA_NUis_ready_arg_t@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  ret i1 false
}

$"??R?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEBA_NUis_ready_arg_t@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHUunpack_arg_t@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v29, align 1
  ret i32 7
}

$"??R?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHUunpack_arg_t@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??R?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEBA_NUis_ready_arg_t@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  ret i1 false
}

$"??R?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEBA_NUis_ready_arg_t@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAAHUunpack_arg_t@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v29, align 1
  ret i32 7
}

$"??R?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAAHUunpack_arg_t@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@V<lambda_1>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$move@V<lambda_1>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$move@V<lambda_1>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %v24)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$proxy@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@V<lambda_2>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$move@V<lambda_2>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$move@V<lambda_2>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %v24)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$proxy@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

