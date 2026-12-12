target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define internal void @"lambda.0"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = call ptr @"??0Node@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call ptr @"??0?$ValueOrError@UNode@@H@@QEAA@$$QEAUNode@@@Z"(ptr %ret, ptr %m0)
  call void @"??1Node@@QEAA@XZ"(ptr %m0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca [1 x i8], align 1
  %v40 = alloca [4 x i8], align 4
  store i32 0, ptr %v37, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v38, ptr align 1 %m0, i64 1, i1 false)
  store i32 3, ptr %m1, align 4
  call void @"??$Invoke@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YA?AU?$ValueOrError@UNode@@H@@AEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z"(ptr sret([4 x i8]) align 4 %v40, ptr %v38, ptr %m1)
  %t0 = load i32, ptr %v40, align 4
  store i32 %t0, ptr %v37, align 4
  call void @"??1Node@@QEAA@XZ"(ptr %v40)
  %t1 = load i32, ptr %v37, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr @"?ended@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Node@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Node@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ValueOrError@UNode@@H@@QEAA@$$QEAUNode@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call ptr @"??0Node@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$ValueOrError@UNode@@H@@QEAA@$$QEAUNode@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Node@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Node@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$Invoke@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YA?AU?$ValueOrError@UNode@@H@@AEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"lambda.0"(ptr %t0, ptr sret([4 x i8]) align 4 %ret, i32 %t2)
  ret void
}

$"??$Invoke@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YA?AU?$ValueOrError@UNode@@H@@AEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Node@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v17, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Node@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

