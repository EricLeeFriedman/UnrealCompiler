target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v21 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v19 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?Get@Tex@@QEBAHXZ"(ptr %t1)
  store i32 %t2, ptr %m0, align 4
  %t3 = call i32 @"??$call@V<lambda_1>@?0???R<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@@YAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?f1@@YAHPEAUTex@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"??$call@V<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@@@YAH$$QEAV<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v22 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %m0, align 4
  %t3 = call i32 @"??$call@V<lambda_1>@?0???R<lambda_1>@?0??f2@@YAHH@Z@QEBA?A?<auto>@@XZ@@@YAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0??f2@@YAHH@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?f2@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store ptr %v22, ptr %m0, align 8
  %t0 = call i32 @"??$call@V<lambda_1>@?0??f2@@YAHH@Z@@@YAH$$QEAV<lambda_1>@?0??f2@@YAHH@Z@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  store i32 5, ptr %v26, align 4
  %t0 = call i32 @"?f1@@YAHPEAUTex@@@Z"(ptr %v26)
  %t1 = call i32 @"?f2@@YAHH@Z"(i32 4)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?Get@Tex@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?Get@Tex@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0???R<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@@YAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 @"lambda.1"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0???R<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@@YAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@@@YAH$$QEAV<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@@@YAH$$QEAV<lambda_1>@?0??f1@@YAHPEAUTex@@@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0???R<lambda_1>@?0??f2@@YAHH@Z@QEBA?A?<auto>@@XZ@@@YAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0??f2@@YAHH@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0???R<lambda_1>@?0??f2@@YAHH@Z@QEBA?A?<auto>@@XZ@@@YAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0??f2@@YAHH@Z@QEBA?A?<auto>@@XZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??f2@@YAHH@Z@@@YAH$$QEAV<lambda_1>@?0??f2@@YAHH@Z@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0??f2@@YAHH@Z@@@YAH$$QEAV<lambda_1>@?0??f2@@YAHH@Z@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

