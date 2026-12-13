target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Start@@3UV@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?arr@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 4

@"?Null@@3UW@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00", align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0W@@QEAA@PEBDH@Z"(ptr @"?Text@@3UW@@B", ptr @.str.0, i32 3)
  ret void
}

@"?Text@@3UW@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 5, %t0
  %t2 = add i64 16, %t1
  %t3 = load ptr, ptr @"?Text@@3UW@@B", align 8
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i64
  %t8 = add i64 %t2, %t7
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v22, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0W@@QEAA@PEBDH@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

