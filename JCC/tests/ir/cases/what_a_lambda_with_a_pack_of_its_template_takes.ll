target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r1@@YAHXZ"() {
L0:
  %v84 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v84, i8 0, i64 4, i1 false)
  store i32 7, ptr %v84, align 4
  %t0 = call i32 @"??$go@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z"(ptr %v84, ptr @"?go@RO@@QEAAXPEAHHI@Z")
  ret i32 %t0
}

define dso_local i32 @"?r2@@YAHXZ"() {
L0:
  %v86 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v86, i8 0, i64 4, i1 false)
  store i32 7, ptr %v86, align 4
  %t0 = call i32 @"??$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z"(ptr %v86, ptr @"?go@RO@@QEAAXPEAHHI@Z")
  ret i32 %t0
}

define dso_local i32 @"?r3@@YAHXZ"() {
L0:
  %v88 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 4, i1 false)
  store i32 7, ptr %v88, align 4
  %t0 = call i32 @"??$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z"(ptr %v88, ptr @"?go@RO@@QEAAXPEAHHI@Z")
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?r1@@YAHXZ"()
  %t1 = call i32 @"?r2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?r3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"?go@RO@@QEAAXPEAHHI@Z"(ptr %this, ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  store i32 %a1, ptr %v80, align 4
  store i32 %a2, ptr %v81, align 4
  ret void
}

$"?go@RO@@QEAAXPEAHHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$go@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v51 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v70 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %v51, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v53, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v70, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call i32 @"??$wrap@V<lambda_1>@?1???$go@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z"(ptr %v70)
  ret i32 %t3
}

$"??$go@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v58 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v72 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v58, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v60, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v72, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call i32 @"??$wrap1@V<lambda_1>@?1???$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z"(ptr %v72)
  ret i32 %t3
}

$"??$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v65 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v74 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v67, align 8
  %t0 = load ptr, ptr %v65, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v67, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v74, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call i32 @"??$wrap2@V<lambda_1>@?1???$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z"(ptr %v74)
  ret i32 %t3
}

$"??$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P81@EAAXPEAHHI@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$wrap@V<lambda_1>@?1???$go@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 3
}

$"??$wrap@V<lambda_1>@?1???$go@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$wrap1@V<lambda_1>@?1???$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  ret i32 12
}

$"??$wrap1@V<lambda_1>@?1???$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go1@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v42, align 8
  store i32 %a0, ptr %v46, align 4
  ret i32 12
}

define linkonce_odr dso_local i32 @"??$wrap2@V<lambda_1>@?1???$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %v45 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.3"(ptr %v45, i32 1)
  ret i32 %t1
}

$"??$wrap2@V<lambda_1>@?1???$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P83@EAAXPEAHHI@Z@Z@@@YAHAEAV<lambda_1>@?1???$go2@URO@@PEAHHI@ES@@SAHPEAURO@@P82@EAAXPEAHHI@Z@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

