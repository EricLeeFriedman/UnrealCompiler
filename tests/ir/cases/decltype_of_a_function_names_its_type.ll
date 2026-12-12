target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0?$Function@$$A6AJPEAX@Z@WI@@QEAA@PEBD0@Z"(ptr @"?NtSuspend@WI@@3U?$Function@$$A6AJPEAX@Z@1@A", ptr @.str.0, ptr @.str.1)
  ret void
}

@"?NtSuspend@WI@@3U?$Function@$$A6AJPEAX@Z@1@A" = dso_local global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?NtSuspend@WI@@3U?$Function@$$A6AJPEAX@Z@1@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = sext i8 78 to i32
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$Function@$$A6AJPEAX@Z@WI@@QEAA@PEBD0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v19, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Function@$$A6AJPEAX@Z@WI@@QEAA@PEBD0@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

@.str.0 = private unnamed_addr constant [10 x i8] c"ntdll.dll\00", align 1

@.str.1 = private unnamed_addr constant [10 x i8] c"NtSuspend\00", align 1

