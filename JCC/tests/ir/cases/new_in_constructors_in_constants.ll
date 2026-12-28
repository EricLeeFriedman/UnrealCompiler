target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?t@@3UT@@B" = internal constant [4 x i8] c"\04\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr @"?s@@3US@@A", i32 4)
  ret void
}

@"?s@@3US@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  store i32 5, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr @"?s@@3US@@A", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %v34, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?t@@3UT@@B", align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = trunc i32 0 to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = call ptr @"??2@YAPEAX_KPEAXH@Z"(i64 4, ptr %t7, i32 1)
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load i32, ptr %v21, align 4
  %t11 = mul nsw i32 %t10, 2
  store i32 %t11, ptr %t8, align 4
  br label %L2
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??2@YAPEAX_KPEAXH@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v11 = alloca i64, align 8
  %v12 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store i64 %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  store i32 %a2, ptr %v13, align 4
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??2@YAPEAX_KPEAXH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

