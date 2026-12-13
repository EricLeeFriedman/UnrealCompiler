target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v124 = alloca ptr, align 8
  store ptr %a0, ptr %v124, align 8
  %t0 = load ptr, ptr %v124, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v123 = alloca [1 x i8], align 1
  %v125 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v123, ptr align 1 %m0, i64 1, i1 false)
  store i32 0, ptr %v125, align 4
  %t0 = call i32 @"??$f@AEAV<lambda_1>@?0??a1@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??a1@@YAHXZ@AEAH@Z"(ptr %v123, ptr %v125)
  ret i32 %t0
}

define dso_local i32 @"?b1@@YAHXZ"() {
L0:
  %v127 = alloca [4 x i8], align 4
  %v128 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v127, i8 0, i64 4, i1 false)
  store i32 0, ptr %v128, align 4
  %t0 = call i32 @"??$f@AEAUS@@AEAH@@YAHAEAUS@@AEAH@Z"(ptr %v127, ptr %v128)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v132 = alloca ptr, align 8
  store ptr %a0, ptr %v132, align 8
  %t0 = load ptr, ptr %v132, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v130 = alloca [8 x i8], align 4
  %v131 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v130, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v130, i8 0, i64 8, i1 false)
  store i32 3, ptr %v130, align 4
  %t0 = getelementptr inbounds i8, ptr %v130, i64 4
  store i32 0, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v131, ptr align 1 %m0, i64 1, i1 false)
  %t1 = call i32 @"??$ApplyAfter@AEAV<lambda_1>@?0??run@@YAHXZ@$$V@?$TB@U?$Seq@$0A@@@H@@QEGAA?A_TAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v130, ptr %v131)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?a1@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?b1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$f@AEAV<lambda_1>@?0??a1@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??a1@@YAHXZ@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v115 = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  store ptr %a0, ptr %v115, align 8
  store ptr %a1, ptr %v116, align 8
  ret i32 2
}

$"??$f@AEAV<lambda_1>@?0??a1@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??a1@@YAHXZ@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUS@@AEAH@@YAHAEAUS@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v115 = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  store ptr %a0, ptr %v115, align 8
  store ptr %a1, ptr %v116, align 8
  ret i32 2
}

$"??$f@AEAUS@@AEAH@@YAHAEAUS@@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ApplyAfter@AEAV<lambda_1>@?0??run@@YAHXZ@$$V@?$TB@U?$Seq@$0A@@@H@@QEGAA?A_TAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$Get@$0A@@?$TB@U?$Seq@$0A@@@H@@QEAAAEAHXZ"(ptr %t1)
  %t3 = call i32 @"??$Invoke@AEAV<lambda_1>@?0??run@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH@Z"(ptr %t0, ptr %t2)
  ret i32 %t3
}

$"??$ApplyAfter@AEAV<lambda_1>@?0??run@@YAHXZ@$$V@?$TB@U?$Seq@$0A@@@H@@QEGAA?A_TAEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$0A@@?$TB@U?$Seq@$0A@@@H@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = zext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$Get@$0A@@?$TB@U?$Seq@$0A@@@H@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Invoke@AEAV<lambda_1>@?0??run@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v134, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v134, align 8
  %t2 = call i32 @"lambda.1"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$Invoke@AEAV<lambda_1>@?0??run@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

