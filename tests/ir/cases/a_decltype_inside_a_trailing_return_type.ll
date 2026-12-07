target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 3, ptr %v29, align 4
  store i32 0, ptr %v30, align 4
  %t0 = load i32, ptr %v29, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"??$Run@V<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$Fut@X@@AEAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v30, ptr %m0)
  store i32 %t1, ptr %m1, align 4
  %t2 = load i32, ptr %v30, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$Run@V<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$Fut@X@@AEAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??$Fwd@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t0)
  call void @"lambda.0"(ptr %t1)
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t5 = load i32, ptr %m0, align 4
  ret i32 %t5
}

$"??$Run@V<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$Fut@X@@AEAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Fwd@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Fwd@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

