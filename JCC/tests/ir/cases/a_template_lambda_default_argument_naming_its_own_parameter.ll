target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca [8 x i8], align 8
  store i32 0, ptr %v25, align 4
  store ptr %v25, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v26, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"?StaticClass@A@@SAHXZ"()
  %t1 = call ptr @"??0?$Sub@UA@@@@QEAA@H@Z"(ptr %m1, i32 %t0)
  %t2 = load i32, ptr %m1, align 4
  call void @"lambda.1"(ptr %v26, i32 1, i32 %t2)
  %t3 = call i32 @"?StaticClass@B@@SAHXZ"()
  %t4 = call ptr @"??0?$Sub@UB@@@@QEAA@H@Z"(ptr %m2, i32 %t3)
  %t5 = load i32, ptr %m2, align 4
  call void @"lambda.2"(ptr %v26, i32 2, i32 %t5)
  %t6 = call ptr @"??0?$Sub@UA@@@@QEAA@H@Z"(ptr %m3, i32 5)
  %t7 = load i32, ptr %m3, align 4
  call void @"lambda.1"(ptr %v26, i32 3, i32 %t7)
  %t8 = load i32, ptr %v25, align 4
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?StaticClass@A@@SAHXZ"() comdat {
L0:
  ret i32 7
}

$"?StaticClass@A@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Sub@UA@@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Sub@UA@@@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?StaticClass@B@@SAHXZ"() comdat {
L0:
  ret i32 11
}

$"?StaticClass@B@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Sub@UB@@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Sub@UB@@@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

