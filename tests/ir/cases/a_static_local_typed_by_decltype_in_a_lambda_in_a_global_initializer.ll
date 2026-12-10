target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Total@@3HA" = dso_local global i32 0, align 4

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load atomic i32, ptr @"static.51.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.51.0.guard")
  %t4 = load atomic i32, ptr @"static.51.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v51 = getelementptr inbounds i8, ptr @"static.51.0", i64 0
  %t6 = call ptr @"??0?$Rec@D@@QEAA@PEBDH@Z"(ptr %v51, ptr @.str.1, i32 5)
  call void @_Init_thread_footer(ptr @"static.51.0.guard")
  br label %L3
L3:
  call void @"?Log@@YAXAEBU?$Rec@D@@@Z"(ptr @"static.51.0")
  %t7 = load i32, ptr %v50, align 4
  %t8 = load i32, ptr @"?Total@@3HA", align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr @"?Total@@3HA", align 4
  ret void
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i64 @"??$make@V<lambda_1>@Cmd@@@@YA?AUDelegate@@V<lambda_1>@Cmd@@@Z"(i8 %t0)
  store i64 %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??0Command@@QEAA@PEBDUDelegate@@@Z"(ptr @"?Cmd@@3UCommand@@A", ptr @.str.0, i64 %t2)
  ret void
}

@"?Cmd@@3UCommand@@A" = internal global [8 x i8] zeroinitializer, align 8

define dso_local void @"?Log@@YAXAEBU?$Rec@D@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t2, %t8
  %t10 = load i32, ptr @"?Total@@3HA", align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr @"?Total@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?Cmd@@3UCommand@@A", align 8
  call void %t0(i32 3)
  %t1 = load i32, ptr @"?Total@@3HA", align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0?$Rec@D@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v29, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Rec@D@@QEAA@PEBDH@Z" = comdat any

define internal i64 @"??$make@V<lambda_1>@Cmd@@@@YA?AUDelegate@@V<lambda_1>@Cmd@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca [1 x i8], align 1
  %v42 = alloca [8 x i8], align 8
  store i8 %a0, ptr %v39, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 8, i1 false)
  store ptr @"lambda.0.invoke", ptr %v42, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v42, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  ret i64 %t0
}

define linkonce_odr dso_local ptr @"??0Command@@QEAA@PEBDUDelegate@@@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  store i64 %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v47, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Command@@QEAA@PEBDUDelegate@@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@"static.51.0" = internal global [16 x i8] zeroinitializer, align 8

@"static.51.0.guard" = internal global i32 0, align 4

define internal void @"lambda.0.invoke"(i32 %a0) {
L0:
  call void @"lambda.0"(ptr null, i32 %a0)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

