target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v58, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i32 3, ptr %v57, align 4
  store i32 2, ptr %v58, align 4
  %t0 = call i32 @"??$all@V<lambda_1>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?1??run@@YAHXZ@PEAH@Z"(ptr %m0, ptr %v57)
  %t1 = call i32 @"??$all@V<lambda_2>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?1??run@@YAHXZ@PEAH@Z"(ptr %m1, ptr %v57)
  %t2 = add nsw i32 %t0, %t1
  store ptr %v58, ptr %m2, align 8
  %t3 = call i32 @"??$all@V<lambda_3>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?1??run@@YAHXZ@PEAH@Z"(ptr %m2, ptr %v57)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$all@V<lambda_1>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?1??run@@YAHXZ@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v55 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call ptr @"??0?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v55, ptr %t0)
  %t2 = load ptr, ptr %v52, align 8
  %t3 = call i32 @"??$by_pointer@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z"(ptr %v55, ptr %t2)
  %t4 = load ptr, ptr %v52, align 8
  %t5 = call i32 @"??$by_reference@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z"(ptr %v55, ptr %t4)
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v52, align 8
  %t9 = call i32 @"??$by_const@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEBAHPEAH@Z"(ptr %v55, ptr %t8)
  %t10 = mul nsw i32 100, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = trunc i64 1 to i32
  %t13 = mul nsw i32 1000, %t12
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"??$all@V<lambda_1>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?1??run@@YAHXZ@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@V<lambda_2>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?1??run@@YAHXZ@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v55 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call ptr @"??0?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v55, ptr %t0)
  %t2 = load ptr, ptr %v52, align 8
  %t3 = call i32 @"??$by_pointer@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z"(ptr %v55, ptr %t2)
  %t4 = load ptr, ptr %v52, align 8
  %t5 = call i32 @"??$by_reference@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z"(ptr %v55, ptr %t4)
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v52, align 8
  %t9 = call i32 @"??$by_const@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEBAHPEAH@Z"(ptr %v55, ptr %t8)
  %t10 = mul nsw i32 100, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = trunc i64 1 to i32
  %t13 = mul nsw i32 1000, %t12
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"??$all@V<lambda_2>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?1??run@@YAHXZ@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@V<lambda_3>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?1??run@@YAHXZ@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v55 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call ptr @"??0?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %v55, ptr %t0)
  %t2 = load ptr, ptr %v52, align 8
  %t3 = call i32 @"??$by_pointer@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAAHPEAH@Z"(ptr %v55, ptr %t2)
  %t4 = load ptr, ptr %v52, align 8
  %t5 = call i32 @"??$by_reference@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAAHPEAH@Z"(ptr %v55, ptr %t4)
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v52, align 8
  %t9 = call i32 @"??$by_const@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEBAHPEAH@Z"(ptr %v55, ptr %t8)
  %t10 = mul nsw i32 100, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = trunc i64 8 to i32
  %t13 = mul nsw i32 1000, %t12
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"??$all@V<lambda_3>@?1??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?1??run@@YAHXZ@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v16, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_pointer@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = call i32 @"lambda.0"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$by_pointer@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 0
  %t2 = load ptr, ptr %v23, align 8
  %t3 = call i32 @"lambda.0"(ptr %t1, ptr %t2)
  ret i32 %t3
}

$"??$by_reference@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_const@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call i32 @"lambda.0"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$by_const@H@?$Holder@V<lambda_1>@?1??run@@YAHXZ@$00@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v16, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$by_pointer@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = call i32 @"lambda.3"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$by_pointer@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 0
  %t2 = load ptr, ptr %v23, align 8
  %t3 = call i32 @"lambda.3"(ptr %t1, ptr %t2)
  ret i32 %t3
}

$"??$by_reference@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_const@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call i32 @"lambda.3"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$by_const@H@?$Holder@V<lambda_2>@?1??run@@YAHXZ@$00@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_pointer@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = call i32 @"lambda.2"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$by_pointer@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = call i32 @"lambda.2"(ptr %t0, ptr %t1)
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"??$by_reference@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_const@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v47, align 8
  %t2 = call i32 @"lambda.2"(ptr %t0, ptr %t1)
  %t3 = mul nsw i32 %t2, 3
  ret i32 %t3
}

$"??$by_const@H@?$Holder@V<lambda_3>@?1??run@@YAHXZ@$0A@@@QEBAHPEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

