target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v42, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = load ptr, ptr %v42, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?q1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca [4 x i8], align 4
  store i32 3, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v43, ptr align 4 %m0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t1 = call i32 @"??$Inv@AEAV<lambda_1>@?0??q1@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??q1@@YAHXZ@$$QEAH@Z"(ptr %v43, ptr %m1)
  ret i32 %t1
}

define dso_local i32 @"?q2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 4, ptr %m0, align 4
  %t0 = call i32 @"??$Inv@A6AHH@ZH@@YAHA6AHH@Z$$QEAH@Z"(ptr @"?twice@@YAHH@Z", ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v47 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = load ptr, ptr %v47, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v50, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?q3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca [4 x i8], align 4
  %v51 = alloca i32, align 4
  store i32 3, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m0, i64 4, i1 false)
  store i32 5, ptr %v51, align 4
  %t1 = call i32 @"?Call@?$Caller@V<lambda_1>@?0??q3@@YAHXZ@HHH@@SAHPEAXAEAH1@Z"(ptr %v48, ptr %v51, ptr %v51)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = load ptr, ptr %v53, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?q4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v53 = alloca i32, align 4
  %v54 = alloca [4 x i8], align 4
  store i32 3, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v54, ptr align 4 %m0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t1 = call i32 @"??$Inv1@AEAV<lambda_1>@?0??q4@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??q4@@YAHXZ@$$QEAH@Z"(ptr %v54, ptr %m1)
  ret i32 %t1
}

define dso_local i32 @"?q5@@YAHXZ"() {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr @"?twice@@YAHH@Z", ptr %v58, align 8
  store i32 7, ptr %v59, align 4
  %t0 = call i32 @"?Call@?$Caller@P6AHH@ZHH@@SAHPEAXAEAH@Z"(ptr %v58, ptr %v59)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?q1@@YAHXZ"()
  %t1 = call i32 @"?q2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?q3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?q4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?q5@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$Inv@AEAV<lambda_1>@?0??q1@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??q1@@YAHXZ@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v63, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.0"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$Inv@AEAV<lambda_1>@?0??q1@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??q1@@YAHXZ@$$QEAH@Z" = comdat any

define internal i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Inv@A6AHH@ZH@@YAHA6AHH@Z$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v63, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 %t0(i32 %t2)
  ret i32 %t3
}

$"??$Inv@A6AHH@ZH@@YAHA6AHH@Z$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Call@?$Caller@V<lambda_1>@?0??q3@@YAHXZ@HHH@@SAHPEAXAEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v63, align 8
  store ptr %a2, ptr %v64, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load ptr, ptr %v64, align 8
  %t3 = call i32 @"??$Inv@AEAV<lambda_1>@?0??q3@@YAHXZ@HH@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@$$QEAH1@Z"(ptr %t0, ptr %t1, ptr %t2)
  ret i32 %t3
}

$"?Call@?$Caller@V<lambda_1>@?0??q3@@YAHXZ@HHH@@SAHPEAXAEAH1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Inv1@AEAV<lambda_1>@?0??q4@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??q4@@YAHXZ@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v19 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  store ptr %a1, ptr %v63, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.2"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$Inv1@AEAV<lambda_1>@?0??q4@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??q4@@YAHXZ@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Call@?$Caller@P6AHH@ZHH@@SAHPEAXAEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v63, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = call i32 @"??$Inv@AEAP6AHH@ZH@@YAHAEAP6AHH@Z$$QEAH@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"?Call@?$Caller@P6AHH@ZHH@@SAHPEAXAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Inv@AEAV<lambda_1>@?0??q3@@YAHXZ@HH@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@$$QEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v63, align 8
  store ptr %a2, ptr %v64, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v64, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"lambda.1"(ptr %t0, i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$Inv@AEAV<lambda_1>@?0??q3@@YAHXZ@HH@@YAHAEAV<lambda_1>@?0??q3@@YAHXZ@$$QEAH1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Inv@AEAP6AHH@ZH@@YAHAEAP6AHH@Z$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v63, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v63, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 %t1(i32 %t3)
  ret i32 %t4
}

$"??$Inv@AEAP6AHH@ZH@@YAHAEAP6AHH@Z$$QEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

