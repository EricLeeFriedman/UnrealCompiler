target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store i32 4, ptr @"?mp1@@3PEQM@N@@HEQ12@", align 4
  ret void
}

@"?mp1@@3PEQM@N@@HEQ12@" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  store i32 0, ptr @"?mp2@@3PERM@N@@HER12@", align 4
  ret void
}

@"?mp2@@3PERM@N@@HER12@" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  store ptr @"?f@M@N@@QEAAHXZ", ptr @"?mf@@3P8M@N@@EAAHXZEQ12@", align 8
  ret void
}

@"?mf@@3P8M@N@@EAAHXZEQ12@" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  store i32 0, ptr @"?sm@K@@2PEQM@N@@HEQ23@", align 4
  ret void
}

@"?sm@K@@2PEQM@N@@HEQ23@" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 8, i1 false)
  store i32 3, ptr %v25, align 4
  %t0 = getelementptr inbounds i8, ptr %v25, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = load i32, ptr @"?mp1@@3PEQM@N@@HEQ12@", align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v25, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr @"?mp2@@3PERM@N@@HER12@", align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %v25, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr @"?mf@@3P8M@N@@EAAHXZEQ12@", align 8
  %t12 = call i32 %t11(ptr %v25)
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr @"?sm@K@@2PEQM@N@@HEQ23@", align 4
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %v25, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t14, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"?f@M@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?f@M@N@@QEAAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

