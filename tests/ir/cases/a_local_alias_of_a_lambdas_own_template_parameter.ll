target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %v50 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [16 x i8], align 8
  %v57 = alloca [24 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  store ptr %a0, ptr %v52, align 8
  store i32 %a1, ptr %v53, align 4
  %t0 = load ptr, ptr %v52, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v50, align 8
  %t3 = load double, ptr %t2, align 8
  store double %t3, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v54, ptr align 8 %m0, i64 16, i1 false)
  %t4 = load ptr, ptr %v52, align 8
  store ptr %t4, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t5, ptr align 1 %v54, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v57, ptr align 8 %m1, i64 24, i1 false)
  %t6 = load i32, ptr %v53, align 4
  %t7 = trunc i32 %t6 to i16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v57, i64 24, i1 false)
  %t8 = call zeroext i1 @"??$CallbackWithRightType@V<lambda_2>@?0???R<lambda_1>@?0??run@@YAHXZ@QEBA?A?<auto>@@AEAUState@@I@Z@$$V@@YA?A_TGV<lambda_2>@?0???R<lambda_1>@?0??run@@YAHXZ@QEBA?A?<auto>@@AEAUState@@I@Z@@Z"(i16 %t7, ptr %m2)
  ret i1 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v50 = alloca double, align 8
  %v51 = alloca i8, align 1
  store double 0x3FF8000000000000, ptr %v50, align 8
  %t0 = load double, ptr %v50, align 8
  store double %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call zeroext i1 @"??$Slice@V<lambda_1>@?0??run@@YAHXZ@@@YA_NV<lambda_1>@?0??run@@YAHXZ@@Z"(i64 %t1)
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v51, align 1
  %t4 = load i8, ptr %v51, align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 7, %L1 ], [ 1, %L2 ]
  ret i32 %t6
}

define internal zeroext i1 @"lambda.4"(ptr %closure, double %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v56 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v50, align 8
  store double %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 8, %t3
  %t5 = load ptr, ptr %v52, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, %t4
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %t5, align 4
  ret i1 true
}

define internal zeroext i1 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v54, align 8
  store i32 %a0, ptr %v59, align 4
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call zeroext i1 @"lambda.4"(ptr %t0, double 0.0)
  ret i1 %t1
}

define internal zeroext i1 @"lambda.5"(ptr %closure, double %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v59 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v54, align 8
  store double %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call zeroext i1 @"lambda.4"(ptr %t0, double 0.0)
  ret i1 %t1
}

define linkonce_odr dso_local zeroext i1 @"??$CallbackWithRightType@V<lambda_2>@?0???R<lambda_1>@?0??run@@YAHXZ@QEBA?A?<auto>@@AEAUState@@I@Z@$$V@@YA?A_TGV<lambda_2>@?0???R<lambda_1>@?0??run@@YAHXZ@QEBA?A?<auto>@@AEAUState@@I@Z@@Z"(i16 %a0, ptr %a1) comdat {
L0:
  %v35 = alloca i16, align 2
  %v36 = alloca ptr, align 8
  store i16 %a0, ptr %v35, align 2
  store ptr %a1, ptr %v36, align 8
  %t0 = load i16, ptr %v35, align 2
  %t1 = zext i16 %t0 to i32
  switch i32 %t1, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t2 = load ptr, ptr %v36, align 8
  %t3 = call zeroext i1 @"lambda.3"(ptr %t2, i32 0)
  ret i1 %t3
L3:
  %t4 = load ptr, ptr %v36, align 8
  %t5 = call zeroext i1 @"lambda.5"(ptr %t4, double 0.0)
  ret i1 %t5
L4:
  ret i1 false
L1:
  unreachable
}

$"??$CallbackWithRightType@V<lambda_2>@?0???R<lambda_1>@?0??run@@YAHXZ@QEBA?A?<auto>@@AEAUState@@I@Z@$$V@@YA?A_TGV<lambda_2>@?0???R<lambda_1>@?0??run@@YAHXZ@QEBA?A?<auto>@@AEAUState@@I@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Slice@V<lambda_1>@?0??run@@YAHXZ@@@YA_NV<lambda_1>@?0??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v45 = alloca [8 x i8], align 8
  %v48 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 3, ptr %v48, align 4
  %t0 = call zeroext i1 @"lambda.0"(ptr %v45, ptr %v48, i32 2)
  ret i1 %t0
}

$"??$Slice@V<lambda_1>@?0??run@@YAHXZ@@@YA_NV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

