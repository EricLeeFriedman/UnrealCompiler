target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v47 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = load ptr, ptr %v47, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  store i32 %a1, ptr %v52, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = load i32, ptr %v52, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?go@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v47 = alloca i32, align 4
  %v48 = alloca [4 x i8], align 4
  %v50 = alloca [1 x i8], align 1
  store i32 5, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v50, ptr align 1 %m1, i64 1, i1 false)
  %t1 = call i32 @"??$bind@AEAV<lambda_1>@?0??go@@YAHXZ@@@YAHAEAV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %v48)
  %t2 = call i32 @"??$bind@AEAV<lambda_2>@?0??go@@YAHXZ@@@YAHAEAV<lambda_2>@?0??go@@YAHXZ@@Z"(ptr %v50)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?go@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bind@AEAV<lambda_1>@?0??go@@YAHXZ@@@YAHAEAV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = call i32 @"??$count@V<lambda_1>@?0??go@@YAHXZ@H@@YAHP8<lambda_1>@?0??go@@YAHXZ@EBAHH@Z@Z"(ptr @"lambda.0")
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call i32 @"??$expand@V<lambda_1>@?0??go@@YAHXZ@V1?0??2@YAHXZ@@@YAHAEAV<lambda_1>@?0??go@@YAHXZ@P80?0??1@YAHXZ@EBAHH@Z@Z"(ptr %t2, ptr @"lambda.0")
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$bind@AEAV<lambda_1>@?0??go@@YAHXZ@@@YAHAEAV<lambda_1>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bind@AEAV<lambda_2>@?0??go@@YAHXZ@@@YAHAEAV<lambda_2>@?0??go@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = call i32 @"??$count@V<lambda_2>@?0??go@@YAHXZ@HH@@YAHP8<lambda_2>@?0??go@@YAHXZ@EBAHHH@Z@Z"(ptr @"lambda.1")
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call i32 @"??$expand@V<lambda_2>@?0??go@@YAHXZ@V1?0??2@YAHXZ@@@YAHAEAV<lambda_2>@?0??go@@YAHXZ@P80?0??1@YAHXZ@EBAHHH@Z@Z"(ptr %t2, ptr @"lambda.1")
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$bind@AEAV<lambda_2>@?0??go@@YAHXZ@@@YAHAEAV<lambda_2>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@V<lambda_1>@?0??go@@YAHXZ@H@@YAHP8<lambda_1>@?0??go@@YAHXZ@EBAHH@Z@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$count@V<lambda_1>@?0??go@@YAHXZ@H@@YAHP8<lambda_1>@?0??go@@YAHXZ@EBAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$expand@V<lambda_1>@?0??go@@YAHXZ@V1?0??2@YAHXZ@@@YAHAEAV<lambda_1>@?0??go@@YAHXZ@P80?0??1@YAHXZ@EBAHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = call i32 %t1(ptr %t0, i32 3)
  ret i32 %t2
}

$"??$expand@V<lambda_1>@?0??go@@YAHXZ@V1?0??2@YAHXZ@@@YAHAEAV<lambda_1>@?0??go@@YAHXZ@P80?0??1@YAHXZ@EBAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@V<lambda_2>@?0??go@@YAHXZ@HH@@YAHP8<lambda_2>@?0??go@@YAHXZ@EBAHHH@Z@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$count@V<lambda_2>@?0??go@@YAHXZ@HH@@YAHP8<lambda_2>@?0??go@@YAHXZ@EBAHHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$expand@V<lambda_2>@?0??go@@YAHXZ@V1?0??2@YAHXZ@@@YAHAEAV<lambda_2>@?0??go@@YAHXZ@P80?0??1@YAHXZ@EBAHHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v35 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = call i32 %t1(ptr %t0, i32 3, i32 4)
  ret i32 %t2
}

$"??$expand@V<lambda_2>@?0??go@@YAHXZ@V1?0??2@YAHXZ@@@YAHAEAV<lambda_2>@?0??go@@YAHXZ@P80?0??1@YAHXZ@EBAHHH@Z@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

