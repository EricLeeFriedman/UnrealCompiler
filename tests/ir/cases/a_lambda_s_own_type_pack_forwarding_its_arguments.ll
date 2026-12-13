target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?add@@YAXH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = load i32, ptr @"?total@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?total@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v55 = alloca [16 x i8], align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 8, i1 false)
  store ptr @"?add@@YAXH@Z", ptr %v55, align 8
  %t0 = getelementptr inbounds i8, ptr %v55, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 8, i1 false)
  store ptr null, ptr %t0, align 8
  store ptr %v55, ptr %v56, align 8
  store i32 0, ptr %v57, align 4
  %t1 = load ptr, ptr %v56, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load i32, ptr %v57, align 4
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v58, ptr align 8 %m0, i64 16, i1 false)
  call void @"??$call@V<lambda_1>@?0??run@@YAHXZ@@@YAXAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v58)
  %t4 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t4
}

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v57, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v57, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = load ptr, ptr %v62, align 8
  %t7 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t6)
  call void @"??$inv@AEAUFn@@H@@YAXAEAUFn@@$$QEAH@Z"(ptr %t5, ptr %t7)
  %t8 = load ptr, ptr %v62, align 8
  %t9 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t8)
  call void @"??$inv2@A6AXH@ZH@@YAXA6AXH@Z$$QEAH@Z"(ptr @"?add@@YAXH@Z", ptr %t9)
  ret void
}

define linkonce_odr dso_local void @"??$call@V<lambda_1>@?0??run@@YAHXZ@@@YAXAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  store i32 4, ptr %m0, align 4
  call void @"lambda.1"(ptr %t0, ptr %m0)
  ret void
}

$"??$call@V<lambda_1>@?0??run@@YAHXZ@@@YAXAEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$inv@AEAUFn@@H@@YAXAEAUFn@@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v62, align 8
  %t2 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  call void @"??RFn@@QEBAXH@Z"(ptr %t0, i32 %t3)
  ret void
}

$"??$inv@AEAUFn@@H@@YAXAEAUFn@@$$QEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$inv2@A6AXH@ZH@@YAXA6AXH@Z$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v62, align 8
  %t2 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  call void %t0(i32 %t3)
  ret void
}

$"??$inv2@A6AXH@ZH@@YAXA6AXH@Z$$QEAH@Z" = comdat any

define linkonce_odr dso_local void @"??RFn@@QEBAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v41, align 4
  call void %t1(i32 %t2)
  ret void
}

$"??RFn@@QEBAXH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

