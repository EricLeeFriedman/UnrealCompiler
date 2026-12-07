target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?Static@?$SLayout@$0A@@@SAAEAUDesc@@XZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.25.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.25.2.guard")
  %t4 = load atomic i32, ptr @"static.25.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v25 = getelementptr inbounds i8, ptr @"static.25.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 1, ptr %v25, align 4
  call void @_Init_thread_footer(ptr @"static.25.2.guard")
  br label %L3
L3:
  ret ptr @"static.25.2"
}

define dso_local ptr @"?Get@?$SLayout@$0A@@@UEBAAEBUDesc@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?Static@?$SLayout@$0A@@@SAAEAUDesc@@XZ"()
  ret ptr %t0
}

define dso_local ptr @"?Static@?$SLayout@$00@@SAAEAUDesc@@XZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.28.10.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.28.10.guard")
  %t4 = load atomic i32, ptr @"static.28.10.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v28 = getelementptr inbounds i8, ptr @"static.28.10", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 2, ptr %v28, align 4
  call void @_Init_thread_footer(ptr @"static.28.10.guard")
  br label %L3
L3:
  ret ptr @"static.28.10"
}

define dso_local ptr @"?Get@?$SLayout@$00@@UEBAAEBUDesc@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?Static@?$SLayout@$00@@SAAEAUDesc@@XZ"()
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?Static@?$SLayout@$00@@SAAEAUDesc@@XZ"()
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.25.2" = internal global [4 x i8] zeroinitializer, align 4

@"static.25.2.guard" = internal global i32 0, align 4

@"static.28.10" = internal global [4 x i8] zeroinitializer, align 4

@"static.28.10.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

