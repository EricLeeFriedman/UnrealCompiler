target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 4, ptr %t0, align 4
  %t1 = call ptr @"??0N@@QEAA@UV@@@Z"(ptr %v25, ptr %m0)
  call void @"?Get@@YA?AUN@@XZ"(ptr sret([4 x i8]) align 4 %m1)
  %t2 = load i32, ptr %m1, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@UV@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@@QEAA@UV@@@Z" = comdat any

define internal void @"?Get@@YA?AUN@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = load atomic i32, ptr @"static.23.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.23.0.guard")
  %t4 = load atomic i32, ptr @"static.23.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v23 = getelementptr inbounds i8, ptr @"static.23.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.1, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t6, align 4
  %t7 = call ptr @"??0N@@QEAA@UV@@@Z"(ptr %v23, ptr %m0)
  call void @_Init_thread_footer(ptr @"static.23.0.guard")
  br label %L3
L3:
  %t8 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %ret, ptr @"static.23.0")
  ret void
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@@QEAA@AEBU0@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@"static.23.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.23.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

