target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?r@@3Uresource@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local ptr @"?pd@@YAAEAU?$deq@HU?$palloc@H@@@@XZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.78.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.78.0.guard")
  %t4 = load atomic i32, ptr @"static.78.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v78 = getelementptr inbounds i8, ptr @"static.78.0", i64 0
  %t6 = call ptr @"??0?$deq@HU?$palloc@H@@@@QEAA@XZ"(ptr %v78)
  call void @_Init_thread_footer(ptr @"static.78.0.guard")
  br label %L3
L3:
  ret ptr @"static.78.0"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$deq@HU?$palloc@H@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$deq@HU?$palloc@H@@@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.78.0" = internal global [8 x i8] zeroinitializer, align 8

@"static.78.0.guard" = internal global i32 0, align 4

