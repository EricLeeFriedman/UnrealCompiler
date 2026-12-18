target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  store i32 7, ptr %v46, align 4
  %t0 = call i32 @"?Write@Buffer@@QEAAH_N@Z"(ptr %v46, i1 zeroext true)
  ret i32 %t0
}

define internal void @"lambda.0"(ptr %closure, ptr sret([24 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %m0, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t4, ptr %t5, align 8
  call void @"??$make_continuable@PEAUBuffer@@V<lambda_1>@?0???R2?0??Write@1@QEAAH_N@Z@QEBA?A?<auto>@@XZ@@@YA?A_P$$QEAV<lambda_1>@?0???R0?0??Write@Buffer@@QEAAH_N@Z@QEBA?A?<auto>@@XZ@@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %m0)
  ret void
}

define linkonce_odr dso_local i32 @"?Write@Buffer@@QEAAH_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v40 = alloca i8, align 1
  %v42 = alloca [16 x i8], align 8
  %v44 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v40, align 1
  %t1 = load i8, ptr %v40, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %m0, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t4, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v42, ptr align 8 %m0, i64 16, i1 false)
  call void @"??$then@V<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@@YA?AUErased@@AEAV<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@Z"(ptr sret([16 x i8]) align 8 %v44, ptr %v42)
  %t6 = getelementptr inbounds i8, ptr %v44, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load ptr, ptr %v44, align 8
  %t9 = call i32 %t7(ptr %t8)
  ret i32 %t9
}

$"?Write@Buffer@@QEAAH_N@Z" = comdat any

define linkonce_odr dso_local void @"??$make_continuable@PEAUBuffer@@V<lambda_1>@?0???R2?0??Write@1@QEAAH_N@Z@QEBA?A?<auto>@@XZ@@@YA?A_P$$QEAV<lambda_1>@?0???R0?0??Write@Buffer@@QEAAH_N@Z@QEBA?A?<auto>@@XZ@@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %ret, i64 16
  store i32 1, ptr %t1, align 4
  ret void
}

$"??$make_continuable@PEAUBuffer@@V<lambda_1>@?0???R2?0??Write@1@QEAAH_N@Z@QEBA?A?<auto>@@XZ@@@YA?A_P$$QEAV<lambda_1>@?0???R0?0??Write@Buffer@@QEAAH_N@Z@QEBA?A?<auto>@@XZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$then@V<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@@YA?AUErased@@AEAV<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v34, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  store ptr @"??$call_erased@V<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@@YAHPEAX@Z", ptr %t1, align 8
  ret void
}

$"??$then@V<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@@YA?AUErased@@AEAV<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v40, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t7 = add nsw i32 %t2, %t6
  %t8 = call i32 @"lambda.2"(ptr %t0, i32 %t7)
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$call_erased@V<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@@YAHPEAX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v23 = alloca ptr, align 8
  %v26 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  call void @"lambda.0"(ptr %t0, ptr sret([24 x i8]) align 8 %v26)
  %t1 = call i32 @"lambda.3"(ptr %v26, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v26, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$call_erased@V<lambda_1>@?0??Write@Buffer@@QEAAH_N@Z@@@YAHPEAX@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

