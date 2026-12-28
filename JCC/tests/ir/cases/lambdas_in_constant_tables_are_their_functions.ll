target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Params@@3UFPartialClass@@A" = dso_local global [4 x i8] c"\05\00\00\00", align 4

@"?Other@@3UFPartialClass@@A" = dso_local global [4 x i8] c"(\00\00\00", align 4

@"?Info1@@3UFInfo@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

@"?s1@@3US@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"lambda.0.invoke", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Reg@@QEAA@PEBUFPartialRegisterCompiledInInfo@@@Z"(ptr @"?R@@3UReg@@A", ptr @"?PartialInfo@Statics@@2QBUFPartialRegisterCompiledInInfo@@B")
  ret void
}

@"?R@@3UReg@@A" = internal global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?R@@3UReg@@A", align 8
  %t1 = call ptr %t0(i32 0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 32
  %t5 = getelementptr inbounds i8, ptr @"?PartialInfo@Statics@@2QBUFPartialRegisterCompiledInInfo@@B", i64 %t4
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call ptr %t6(i32 1)
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t2, %t8
  %t10 = load ptr, ptr @"?s1@@3US@@A", align 8
  %t11 = call i32 %t10(i32 1)
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr @"?s1@@3US@@A", i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Reg@@QEAA@PEBUFPartialRegisterCompiledInInfo@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Reg@@QEAA@PEBUFPartialRegisterCompiledInInfo@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"P\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"Q\00", align 1

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal ptr @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call ptr @"lambda.1"(ptr null, i32 %a0)
  ret ptr %r
}

define internal ptr @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call ptr @"lambda.2"(ptr null, i32 %a0)
  ret ptr %r
}

define internal ptr @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  ret ptr @"?Params@@3UFPartialClass@@A"
}

define internal ptr @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ @"?Other@@3UFPartialClass@@A", %L1 ], [ @"?Params@@3UFPartialClass@@A", %L2 ]
  ret ptr %t2
}

$"?PartialInfo@Statics@@2QBUFPartialRegisterCompiledInInfo@@B" = comdat any

@"?PartialInfo@Statics@@2QBUFPartialRegisterCompiledInInfo@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, [8 x i8], ptr, ptr, ptr, [8 x i8] }> <{ ptr @"lambda.1.invoke", ptr @.str.0, ptr @"?Info1@@3UFInfo@@A", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"lambda.2.invoke", ptr @.str.1, ptr @"?Info1@@3UFInfo@@A", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, comdat, align 16

