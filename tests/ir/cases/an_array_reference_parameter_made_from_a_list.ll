target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??$?0D$03@Set@@QEAA@AEAY03$$CBD@Z"(ptr @"?A@@3USet@@B", ptr @.str.0)
  ret void
}

@"?A@@3USet@@B" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 4, i1 false)
  store i8 47, ptr %m1, align 1
  %t0 = getelementptr inbounds i8, ptr %m1, i64 1
  store i8 91, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %m1, i64 2
  store i8 93, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %m1, i64 3
  store i8 0, ptr %t2, align 1
  %t3 = call ptr @"??$?0D$03@Set@@QEAA@AEAY03$$CBD@Z"(ptr %m0, ptr %m1)
  %t4 = load i64, ptr %m0, align 8
  call void @"??USet@@QEBA?AU0@U0@@Z"(ptr @"?A@@3USet@@B", ptr sret([8 x i8]) align 8 @"?B@@3USet@@B", i64 %t4)
  ret void
}

@"?B@@3USet@@B" = internal global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i64, ptr @"?B@@3USet@@B", align 8
  %t1 = sext i32 1000 to i64
  %t2 = urem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??$?0D$03@Set@@QEAA@AEAY03$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v23, align 4
  %t4 = icmp slt i32 %t3, 4
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v16, align 8
  %t6 = load i32, ptr %v23, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = and i32 %t10, 63
  %t12 = sext i32 %t11 to i64
  %t13 = shl i64 1, %t12
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = or i64 %t15, %t13
  store i64 %t16, ptr %t14, align 8
  br label %L3
L3:
  %t17 = load i32, ptr %v23, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v23, align 4
  br label %L1
L4:
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??$?0D$03@Set@@QEAA@AEAY03$$CBD@Z" = comdat any

define linkonce_odr dso_local void @"??USet@@QEBA?AU0@U0@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load i64, ptr %v21, align 8
  %t3 = or i64 %t1, %t2
  %t4 = call ptr @"??0Set@@QEAA@_K@Z"(ptr %ret, i64 %t3)
  ret void
}

$"??USet@@QEBA?AU0@U0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Set@@QEAA@_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v19, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Set@@QEAA@_K@Z" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr null }]

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

