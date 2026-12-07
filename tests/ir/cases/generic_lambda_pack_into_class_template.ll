target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0?$tup@$$V@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v26 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.1"(ptr %v26, ptr sret([4 x i8]) align 4 %m1)
  %t0 = load i32, ptr %m1, align 4
  ret i32 %t0
}

define internal void @"lambda.3"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?fwd@?$traits@$$QEAH@@SAHH@Z"(i32 %t1)
  store i32 %t2, ptr %m0, align 4
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"?fwd@?$traits@$$QEAH@@SAHH@Z"(i32 %t4)
  store i32 %t5, ptr %m1, align 4
  %t6 = call ptr @"??0?$tup@$$QEAH$$QEAH@@QEAA@$$QEAH0@Z"(ptr %ret, ptr %m0, ptr %m1)
  ret void
}

define dso_local i32 @"?b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v29 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m0, i64 1, i1 false)
  store i32 4, ptr %m1, align 4
  store i32 5, ptr %m2, align 4
  call void @"lambda.3"(ptr %v29, ptr sret([4 x i8]) align 4 %m3, ptr %m1, ptr %m2)
  %t0 = load i32, ptr %m3, align 4
  ret i32 %t0
}

define internal void @"lambda.5"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?fwd@?$traits@$$QEAH@@SAHH@Z"(i32 %t1)
  %t3 = call ptr @"??0?$tup@H@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

define dso_local i32 @"?c@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v32 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  store i32 7, ptr %m1, align 4
  call void @"lambda.5"(ptr %v32, ptr sret([4 x i8]) align 4 %m2, ptr %m1)
  %t0 = load i32, ptr %m2, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?b@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?c@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$d@$$V@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0?$tup@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 0 to i32
  %t3 = add nsw i32 %t2, 0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$tup@$$V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?fwd@?$traits@$$QEAH@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  ret i32 %t0
}

$"?fwd@?$traits@$$QEAH@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@$$QEAH$$QEAH@@QEAA@$$QEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 2 to i32
  %t3 = load ptr, ptr %v40, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 0, %t4
  %t6 = load ptr, ptr %v41, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = add nsw i32 %t2, %t8
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$tup@$$QEAH$$QEAH@@QEAA@$$QEAH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 1 to i32
  %t3 = load i32, ptr %v40, align 4
  %t4 = add nsw i32 0, %t3
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$tup@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$d@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$tup@$$V@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$d@$$V@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

