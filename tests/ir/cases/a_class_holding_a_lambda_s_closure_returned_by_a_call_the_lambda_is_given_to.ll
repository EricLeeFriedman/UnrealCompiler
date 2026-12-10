target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?returned@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?Return@@YAXPEAUFEvent@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?returned@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?returned@@3HA", align 4
  ret void
}

define internal void @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  call void @"?Return@@YAXPEAUFEvent@@@Z"(ptr %t0)
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?returned@@3HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?returned@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [8 x i8], align 8
  %v43 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 3, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 8, i1 false)
  store i32 4, ptr %v43, align 4
  call void @"??$MakeShareable@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@PEAUFEvent@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %v41, ptr %m0)
  %t0 = call ptr @"??$?4V<lambda_1>@?0??run@@YAHXZ@@Ptr@@QEAAAEAU0@$$QEAU?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@@Z"(ptr %v42, ptr %m1)
  %t1 = load i32, ptr %v43, align 4
  store i32 %t1, ptr %m2, align 4
  call void @"??$MakeShareable@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@YA?AU?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@PEAUFEvent@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %m3, ptr %v41, ptr %m2)
  %t2 = call ptr @"??$?4V<lambda_2>@?0??run@@YAHXZ@@Ptr@@QEAAAEAU0@$$QEAU?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@@Z"(ptr %v42, ptr %m3)
  %t3 = load ptr, ptr %v42, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr @"?returned@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$MakeShareable@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@PEAUFEvent@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??0?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@PEAUFEvent@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %ret, ptr %t0, ptr %t1)
  ret void
}

$"??$MakeShareable@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@PEAUFEvent@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4V<lambda_1>@?0??run@@YAHXZ@@Ptr@@QEAAAEAU0@$$QEAU?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v34, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  call void @"lambda.0"(ptr %t4, ptr %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?4V<lambda_1>@?0??run@@YAHXZ@@Ptr@@QEAAAEAU0@$$QEAU?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$MakeShareable@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@YA?AU?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@PEAUFEvent@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??0?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@QEAA@PEAUFEvent@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %ret, ptr %t0, ptr %t1)
  ret void
}

$"??$MakeShareable@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@YA?AU?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@PEAUFEvent@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4V<lambda_2>@?0??run@@YAHXZ@@Ptr@@QEAAAEAU0@$$QEAU?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v34, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  call void @"lambda.1"(ptr %t4, ptr %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?4V<lambda_2>@?0??run@@YAHXZ@@Ptr@@QEAAAEAU0@$$QEAU?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@PEAUFEvent@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 %t4, i64 1, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Proxy@UFEvent@@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@PEAUFEvent@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@QEAA@PEAUFEvent@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 %t4, i64 4, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Proxy@UFEvent@@V<lambda_2>@?0??run@@YAHXZ@@@QEAA@PEAUFEvent@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

