target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 2
  ret i1 %t2
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call zeroext i1 @"??$Contains@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@?$Arr@PEBUPx@@@@QEBA_NV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@Z"(ptr %t0, i8 %t1)
  ret i1 %t2
}

define internal zeroext i1 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 2
  ret i1 %t2
}

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call zeroext i1 @"??$Contains@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@?$Arr@PEBUPy@@@@QEBA_NV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@Z"(ptr %t0, i8 %t1)
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v40 = alloca [1 x i8], align 1
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [2 x ptr], align 8
  %v48 = alloca [1 x ptr], align 8
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca [16 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 1, ptr %v44, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 2, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  store i32 2, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 16, i1 false)
  store ptr %v44, ptr %v47, align 8
  %t0 = getelementptr inbounds i8, ptr %v47, i64 8
  store ptr %v45, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 8, i1 false)
  store ptr %v46, ptr %v48, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 16, i1 false)
  store ptr %v47, ptr %v49, align 8
  %t1 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 2, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  store ptr %v48, ptr %v50, align 8
  %t2 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 1, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v49, i64 16, i1 false)
  %t3 = call zeroext i1 @"lambda.1"(ptr %v40, ptr %m1)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 7, %L1 ], [ 3, %L2 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v50, i64 16, i1 false)
  %t5 = call zeroext i1 @"lambda.3"(ptr %v40, ptr %m2)
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 10, %L4 ], [ 20, %L5 ]
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local zeroext i1 @"??$Contains@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@?$Arr@PEBUPx@@@@QEBA_NV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v28 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v28, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v28, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"??$Find@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@?$Arr@PEBUPx@@@@QEAAPEAPEBUPx@@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@Z"(ptr %t0, i8 %t1)
  %t3 = icmp ne ptr %t2, null
  ret i1 %t3
}

$"??$Contains@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@?$Arr@PEBUPx@@@@QEBA_NV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Contains@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@?$Arr@PEBUPy@@@@QEBA_NV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v28 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v28, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v28, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"??$Find@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@?$Arr@PEBUPy@@@@QEAAPEAPEBUPy@@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@Z"(ptr %t0, i8 %t1)
  %t3 = icmp ne ptr %t2, null
  ret i1 %t3
}

$"??$Contains@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@?$Arr@PEBUPy@@@@QEBA_NV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Find@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@?$Arr@PEBUPx@@@@QEAAPEAPEBUPx@@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [1 x i8], align 1
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v24, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v31, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t3, i64 %t8
  store ptr %t9, ptr %v32, align 8
  br label %L1
L1:
  %t10 = load ptr, ptr %v31, align 8
  %t11 = load ptr, ptr %v32, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v31, align 8
  %t14 = call zeroext i1 @"??$Invoke@AEAV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@AEAPEBUPx@@@@YA_NAEAV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@AEAPEBUPx@@@Z"(ptr %v24, ptr %t13)
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = load ptr, ptr %v31, align 8
  ret ptr %t15
L6:
  br label %L3
L3:
  %t16 = load ptr, ptr %v31, align 8
  %t17 = mul i64 1, 8
  %t18 = getelementptr inbounds i8, ptr %t16, i64 %t17
  store ptr %t18, ptr %v31, align 8
  br label %L1
L4:
  ret ptr null
}

$"??$Find@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@?$Arr@PEBUPx@@@@QEAAPEAPEBUPx@@V<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Find@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@?$Arr@PEBUPy@@@@QEAAPEAPEBUPy@@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [1 x i8], align 1
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v24, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v31, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t3, i64 %t8
  store ptr %t9, ptr %v32, align 8
  br label %L1
L1:
  %t10 = load ptr, ptr %v31, align 8
  %t11 = load ptr, ptr %v32, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %v31, align 8
  %t14 = call zeroext i1 @"??$Invoke@AEAV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@AEAPEBUPy@@@@YA_NAEAV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@AEAPEBUPy@@@Z"(ptr %v24, ptr %t13)
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = load ptr, ptr %v31, align 8
  ret ptr %t15
L6:
  br label %L3
L3:
  %t16 = load ptr, ptr %v31, align 8
  %t17 = mul i64 1, 8
  %t18 = getelementptr inbounds i8, ptr %t16, i64 %t17
  store ptr %t18, ptr %v31, align 8
  br label %L1
L4:
  ret ptr null
}

$"??$Find@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@?$Arr@PEBUPy@@@@QEAAPEAPEBUPy@@V<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Invoke@AEAV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@AEAPEBUPx@@@@YA_NAEAV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@AEAPEBUPx@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call zeroext i1 @"lambda.2"(ptr %t0, ptr %t2)
  ret i1 %t3
}

$"??$Invoke@AEAV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@AEAPEBUPx@@@@YA_NAEAV<lambda_2_b45cfd8808d7a5c9>@?1??run@@YAHXZ@AEAPEBUPx@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Invoke@AEAV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@AEAPEBUPy@@@@YA_NAEAV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@AEAPEBUPy@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call zeroext i1 @"lambda.4"(ptr %t0, ptr %t2)
  ret i1 %t3
}

$"??$Invoke@AEAV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@AEAPEBUPy@@@@YA_NAEAV<lambda_2_3d533783d1ce4de5>@?1??run@@YAHXZ@AEAPEBUPy@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

