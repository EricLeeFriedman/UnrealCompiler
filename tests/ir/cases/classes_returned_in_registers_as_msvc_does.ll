target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YA?AUA1@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca i32, align 4
  %v84 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  store i32 %t0, ptr %v84, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v84, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f2@@YA?AUA2@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v85, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f3@@YA?AUA3@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v87, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local void @"?f4@@YA?AUA4@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v89, align 4
  store i32 %t0, ptr %ret, align 4
  ret void
}

define dso_local void @"?f5@@YA?AUA5@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v91 = alloca i32, align 4
  store i32 %a0, ptr %v91, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v91, align 4
  store i32 %t0, ptr %ret, align 4
  ret void
}

define dso_local void @"?f6@@YA?AUA6@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v93 = alloca i32, align 4
  %v95 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v93, align 4
  %t0 = load i32, ptr %v93, align 4
  store i32 %t0, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v95, i64 4, i1 false)
  ret void
}

define dso_local void @"?f7@@YA?AUA7@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v96, align 4
  store i32 %t0, ptr %ret, align 4
  ret void
}

define dso_local void @"?f8@@YA?AUA8@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v98 = alloca i32, align 4
  store i32 %a0, ptr %v98, align 4
  %t0 = load i32, ptr %v98, align 4
  %t1 = call ptr @"??$?0H@A8@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local void @"?f9@@YA?AUA9@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v100 = alloca i32, align 4
  store i32 %a0, ptr %v100, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v100, align 4
  store i32 %t0, ptr %ret, align 4
  ret void
}

define dso_local void @"?f10@@YA?AUA10@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v102 = alloca i32, align 4
  store i32 %a0, ptr %v102, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v102, align 4
  store i32 %t0, ptr %ret, align 4
  ret void
}

define dso_local void @"?f11@@YA?AUA11@@AEAH@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v104 = alloca ptr, align 8
  store ptr %a0, ptr %v104, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v104, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

define dso_local void @"?f12@@YA?AUA12@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v106 = alloca i32, align 4
  store i32 %a0, ptr %v106, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v106, align 4
  store i32 %t0, ptr %ret, align 4
  ret void
}

define dso_local void @"?f13@@YA?AUA13@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v108 = alloca i32, align 4
  store i32 %a0, ptr %v108, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v108, align 4
  store i32 %t0, ptr %ret, align 4
  ret void
}

define dso_local i32 @"?f14@@YA?AUA14@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v110 = alloca i32, align 4
  %v112 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  store i32 %t0, ptr %v112, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v112, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v113 = alloca ptr, align 8
  %v116 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v113, align 8
  store i32 %a0, ptr %v116, align 4
  %t0 = load i32, ptr %v116, align 4
  %t1 = load ptr, ptr %v113, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?with_capture@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v113 = alloca i32, align 4
  %v115 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v113, align 4
  %t0 = load i32, ptr %v113, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v115, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v115, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$hold@V<lambda_1>@?0??with_capture@@YAHH@Z@@@YA?AU?$Holder@V<lambda_1>@?0??with_capture@@YAHH@Z@@@V<lambda_1>@?0??with_capture@@YAHH@Z@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t1)
  %t2 = call i32 @"lambda.0"(ptr %m2, i32 1)
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v119 = alloca i32, align 4
  store i32 %a0, ptr %v119, align 4
  %t0 = load i32, ptr %v119, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?without_capture@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v118 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v118, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v118, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i8 @"??$hold@V<lambda_1>@?0??without_capture@@YAHXZ@@@YA?AU?$Holder@V<lambda_1>@?0??without_capture@@YAHXZ@@@V<lambda_1>@?0??without_capture@@YAHXZ@@Z"(i8 %t0)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i32 @"lambda.1"(ptr %m2, i32 2)
  ret i32 %t2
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
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %v121 = alloca i32, align 4
  store i32 3, ptr %v121, align 4
  %t0 = call i32 @"?f1@@YA?AUA1@@H@Z"(i32 1)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?f2@@YA?AUA2@@H@Z"(i32 2)
  store i32 %t2, ptr %m1, align 4
  %t3 = load i32, ptr %m1, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f3@@YA?AUA3@@H@Z"(i32 3)
  store i32 %t5, ptr %m2, align 4
  %t6 = load i32, ptr %m2, align 4
  %t7 = add nsw i32 %t4, %t6
  call void @"?f4@@YA?AUA4@@H@Z"(ptr sret([4 x i8]) align 4 %m3, i32 4)
  %t8 = load i32, ptr %m3, align 4
  %t9 = add nsw i32 %t7, %t8
  call void @"?f5@@YA?AUA5@@H@Z"(ptr sret([4 x i8]) align 4 %m4, i32 5)
  %t10 = load i32, ptr %m4, align 4
  %t11 = add nsw i32 %t9, %t10
  call void @"?f6@@YA?AUA6@@H@Z"(ptr sret([4 x i8]) align 4 %m5, i32 6)
  %t12 = load i32, ptr %m5, align 4
  %t13 = add nsw i32 %t11, %t12
  call void @"?f7@@YA?AUA7@@H@Z"(ptr sret([4 x i8]) align 4 %m6, i32 7)
  %t14 = load i32, ptr %m6, align 4
  %t15 = add nsw i32 %t13, %t14
  call void @"?f8@@YA?AUA8@@H@Z"(ptr sret([4 x i8]) align 4 %m7, i32 8)
  %t16 = load i32, ptr %m7, align 4
  %t17 = add nsw i32 %t15, %t16
  call void @"?f9@@YA?AUA9@@H@Z"(ptr sret([4 x i8]) align 4 %m8, i32 9)
  %t18 = load i32, ptr %m8, align 4
  %t19 = add nsw i32 %t17, %t18
  call void @"?f10@@YA?AUA10@@H@Z"(ptr sret([4 x i8]) align 4 %m9, i32 10)
  %t20 = load i32, ptr %m9, align 4
  %t21 = add nsw i32 %t19, %t20
  call void @"?f11@@YA?AUA11@@AEAH@Z"(ptr sret([8 x i8]) align 8 %m10, ptr %v121)
  %t22 = load ptr, ptr %m10, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  call void @"?f12@@YA?AUA12@@H@Z"(ptr sret([4 x i8]) align 4 %m11, i32 12)
  %t25 = load i32, ptr %m11, align 4
  %t26 = add nsw i32 %t24, %t25
  call void @"?f13@@YA?AUA13@@H@Z"(ptr sret([4 x i8]) align 4 %m12, i32 13)
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %m12, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t26, %t30
  %t32 = call i32 @"?f14@@YA?AUA14@@H@Z"(i32 14)
  store i32 %t32, ptr %m13, align 4
  %t33 = load i32, ptr %m13, align 4
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v121, align 4
  %t36 = call i32 @"?with_capture@@YAHH@Z"(i32 %t35)
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t34, %t37
  %t39 = call i32 @"?without_capture@@YAHXZ"()
  %t40 = mul nsw i32 %t39, 1000
  %t41 = add nsw i32 %t38, %t40
  ret i32 %t41
}

define linkonce_odr dso_local ptr @"??$?0H@A8@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v48, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0H@A8@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$hold@V<lambda_1>@?0??with_capture@@YAHH@Z@@@YA?AU?$Holder@V<lambda_1>@?0??with_capture@@YAHH@Z@@@V<lambda_1>@?0??with_capture@@YAHH@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v79 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v79, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v79, i64 4, i1 false)
  ret void
}

$"??$hold@V<lambda_1>@?0??with_capture@@YAHH@Z@@@YA?AU?$Holder@V<lambda_1>@?0??with_capture@@YAHH@Z@@@V<lambda_1>@?0??with_capture@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$hold@V<lambda_1>@?0??without_capture@@YAHXZ@@@YA?AU?$Holder@V<lambda_1>@?0??without_capture@@YAHXZ@@@V<lambda_1>@?0??without_capture@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v79 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v79, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v79, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$hold@V<lambda_1>@?0??without_capture@@YAHXZ@@@YA?AU?$Holder@V<lambda_1>@?0??without_capture@@YAHXZ@@@V<lambda_1>@?0??without_capture@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

