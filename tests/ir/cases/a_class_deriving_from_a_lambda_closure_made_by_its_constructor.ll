target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

define linkonce_odr dso_local void @"?invoker_of@@YA@U?$identity@X@@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v35, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @"??$make_invoker@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@@YA?A_P$$QEAV<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %m1, i8 %t0)
  ret void
}

$"?invoker_of@@YA@U?$identity@X@@@Z" = comdat any

define linkonce_odr dso_local void @"??$make_invoker@V<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@@YA?A_P$$QEAV<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v31, align 8
  store i8 %a1, ptr %v32, align 1
  %t0 = load ptr, ptr %v31, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call ptr @"??0?$invoker@V<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %ret, i64 %t1)
  ret void
}

$"??$make_invoker@V<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@@YA?A_P$$QEAV<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@Z" = comdat any

define linkonce_odr dso_local void @"??$make_invoker@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@@YA?A_P$$QEAV<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v31 = alloca ptr, align 8
  %v32 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v31, align 8
  store i8 %a1, ptr %v32, align 1
  %t0 = load ptr, ptr %v31, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"??0?$invoker@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@@QEAA@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@@Z"(ptr %ret, i8 %t1)
  ret void
}

$"??$make_invoker@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@@YA?A_P$$QEAV<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$invoker@V<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$move@V<lambda_1>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %v25)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$invoker@V<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$invoker@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@@QEAA@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v25, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$move@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@@std@@YA$$QEAV<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@AEAV1?1??2@YA@0@Z@@Z"(ptr %v25)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$invoker@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@U?$identity@$$V@@@@QEAA@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@V<lambda_1>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$move@V<lambda_1>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@@std@@YA$$QEAV<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@AEAV1?1??2@YA@0@Z@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$move@V<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@@std@@YA$$QEAV<lambda_1>@?1??invoker_of@@YA@U?$identity@X@@@Z@AEAV1?1??2@YA@0@Z@@Z" = comdat any

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v44, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v44, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v46, align 4
  %t5 = mul nsw i32 %t3, %t4
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v48, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 %t0(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v45 = alloca [8 x i8], align 4
  %t0 = load i8, ptr %m0, align 1
  call void @"?invoker_of@@YA@U?$identity@X@@@Z"(ptr sret([1 x i8]) align 1 %v42, i8 %t0)
  store i32 5, ptr %v43, align 4
  store i32 3, ptr %v44, align 4
  %t1 = load i8, ptr %m1, align 1
  %t2 = load i32, ptr %v43, align 4
  store i32 %t2, ptr %m2, align 4
  %t3 = getelementptr inbounds i8, ptr %m2, i64 4
  %t4 = load i32, ptr %v44, align 4
  store i32 %t4, ptr %t3, align 4
  call void @"??$make_invoker@V<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@@YA?A_P$$QEAV<lambda_1>@?1??run@@YAHXZ@U?$identity@H@@@Z"(ptr sret([8 x i8]) align 4 %v45, ptr %m2, i8 %t1)
  store i32 4, ptr %m3, align 4
  %t5 = call i32 @"lambda.2"(ptr %v42, ptr @"?twice@@YAHH@Z", ptr %m3)
  %t6 = mul nsw i32 %t5, 100
  %t7 = call i32 @"lambda.0"(ptr %v45, i32 7)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

