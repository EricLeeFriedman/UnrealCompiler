target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 7
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0V<lambda_1>@a@?A0x74C3D617@@H@?$Fn@$$A6AHXZ@@QEAA@$$QEAV<lambda_1>@a@?A0x74C3D617@@@Z"(ptr %m0, ptr %m1)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??0H@@QEAA@U?$Fn@$$A6AHXZ@@@Z"(ptr @"?a@@3UH@@B", i64 %t1)
  ret void
}

@"?a@@3UH@@B" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 30
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0V<lambda_1>@b@?A0x74C3D617@@H@?$Fn@$$A6AHXZ@@QEAA@$$QEAV<lambda_1>@b@?A0x74C3D617@@@Z"(ptr %m0, ptr %m1)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??0H@@QEAA@U?$Fn@$$A6AHXZ@@@Z"(ptr @"?b@@3UH@@B", i64 %t1)
  ret void
}

@"?b@@3UH@@B" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?a@@3UH@@B", align 4
  %t1 = load i32, ptr @"?b@@3UH@@B", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal ptr @"??$?0V<lambda_1>@a@?A0x74C3D617@@H@?$Fn@$$A6AHXZ@@QEAA@$$QEAV<lambda_1>@a@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr @"lambda.0.invoke", ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define linkonce_odr dso_local ptr @"??0H@@QEAA@U?$Fn@$$A6AHXZ@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call i32 %t2()
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0H@@QEAA@U?$Fn@$$A6AHXZ@@@Z" = comdat any

define internal ptr @"??$?0V<lambda_1>@b@?A0x74C3D617@@H@?$Fn@$$A6AHXZ@@QEAA@$$QEAV<lambda_1>@b@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr @"lambda.1.invoke", ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

define internal i32 @"lambda.0.invoke"() {
L0:
  %r = call i32 @"lambda.0"(ptr null)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"() {
L0:
  %r = call i32 @"lambda.1"(ptr null)
  ret i32 %r
}

