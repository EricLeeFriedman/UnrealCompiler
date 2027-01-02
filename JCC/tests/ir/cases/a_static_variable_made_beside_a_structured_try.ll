target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?makes@@YAHH@Z"(i32 %a0) noinline {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  store atomic volatile i32 1, ptr null release, align 4
  br label %L2
L2:
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?in_the_try@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load atomic i32, ptr @"static.22.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  invoke void @_Init_thread_header(ptr @"static.22.0.guard") noinline
          to label %L13 unwind label %L1
L13:
  %t4 = load atomic i32, ptr @"static.22.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L4, label %L5
L4:
  %v22 = getelementptr inbounds i8, ptr @"static.22.0", i64 0
  %t6 = load i32, ptr %v20, align 4
  %t7 = invoke i32 @"?makes@@YAHH@Z"(i32 %t6) noinline
          to label %L14 unwind label %L6
L14:
  store i32 %t7, ptr %v22, align 4
  invoke void @_Init_thread_footer(ptr @"static.22.0.guard") noinline
          to label %L15 unwind label %L1
L15:
  br label %L5
L5:
  %t8 = load i32, ptr @"static.22.0", align 4
  ret i32 %t8
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr null]
  catchret from %cp7 to label %L8
L8:
  %t9 = load atomic i32, ptr @"static.23.1.guard" unordered, align 4
  %t10 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp sgt i32 %t9, %t11
  br i1 %t12, label %L9, label %L11, !prof !{!"branch_weights", i32 1, i32 2000}
L9:
  call void @_Init_thread_header(ptr @"static.23.1.guard")
  %t13 = load atomic i32, ptr @"static.23.1.guard" unordered, align 4
  %t14 = icmp eq i32 %t13, -1
  br i1 %t14, label %L10, label %L11
L10:
  %v23 = getelementptr inbounds i8, ptr @"static.23.1", i64 0
  %t15 = load i32, ptr %v20, align 4
  %t16 = add nsw i32 %t15, 20
  %t17 = invoke i32 @"?makes@@YAHH@Z"(i32 %t16)
          to label %L16 unwind label %L12
L16:
  store i32 %t17, ptr %v23, align 4
  call void @_Init_thread_footer(ptr @"static.23.1.guard")
  br label %L11
L11:
  %t18 = load i32, ptr @"static.23.1", align 4
  %t19 = mul nsw i32 %t18, 100
  ret i32 %t19
L2:
  unreachable
L6:
  %cl6 = cleanuppad within none []
  invoke void @_Init_thread_abort(ptr @"static.22.0.guard") noinline [ "funclet"(token %cl6) ]
          to label %L17 unwind label %L1
L17:
  cleanupret from %cl6 unwind label %L1
L12:
  %cl12 = cleanuppad within none []
  call void @_Init_thread_abort(ptr @"static.23.1.guard") [ "funclet"(token %cl12) ]
  cleanupret from %cl12 unwind to caller
}

define dso_local i32 @"?beside_the_try@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v24 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load atomic i32, ptr @"static.26.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.26.2.guard")
  %t4 = load atomic i32, ptr @"static.26.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v26 = getelementptr inbounds i8, ptr @"static.26.2", i64 0
  %t6 = load i32, ptr %v24, align 4
  %t7 = invoke i32 @"?makes@@YAHH@Z"(i32 %t6)
          to label %L9 unwind label %L4
L9:
  store i32 %t7, ptr %v26, align 4
  call void @_Init_thread_footer(ptr @"static.26.2.guard")
  br label %L3
L3:
  %t8 = load i32, ptr @"static.26.2", align 4
  store i32 %t8, ptr %v27, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t9 = load i32, ptr %v24, align 4
  %t10 = invoke i32 @"?makes@@YAHH@Z"(i32 %t9) noinline
          to label %L10 unwind label %L5
L10:
  %t11 = load i32, ptr %v27, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v27, align 4
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr null]
  catchret from %cp7 to label %L8
L8:
  %t13 = sub nsw i32 0, 1
  store i32 %t13, ptr %v27, align 4
  br label %L6
L6:
  %t14 = load i32, ptr %v27, align 4
  ret i32 %t14
L4:
  %cl4 = cleanuppad within none []
  call void @_Init_thread_abort(ptr @"static.26.2.guard") [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind to caller
}

define dso_local i32 @"?with_objects@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v28 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v30, i32 1)
  store i32 0, ptr %v31, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = invoke ptr @"??0Counted@@QEAA@H@Z"(ptr %v32, i32 2) noinline
          to label %L7 unwind label %L2
L7:
  %t2 = load i32, ptr %v28, align 4
  %t3 = invoke i32 @"?makes@@YAHH@Z"(i32 %t2) noinline
          to label %L8 unwind label %L4
L8:
  store i32 %t3, ptr %v31, align 4
  invoke void @"??1Counted@@QEAA@XZ"(ptr %v32) noinline
          to label %L9 unwind label %L2
L9:
  br label %L3
L2:
  %cs2 = catchswitch within none [label %L5] unwind label %L1
L5:
  %cp5 = catchpad within %cs2 [ptr null]
  catchret from %cp5 to label %L6
L6:
  store i32 40, ptr %v31, align 4
  br label %L3
L3:
  %t4 = load i32, ptr %v31, align 4
  %t5 = load i32, ptr %v30, align 4
  %t6 = add nsw i32 %t4, %t5
  call void @"??1Counted@@QEAA@XZ"(ptr %v30)
  ret i32 %t6
L1:
  %cl1 = cleanuppad within none []
  call void @"??1Counted@@QEAA@XZ"(ptr %v30) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
L4:
  %cl4 = cleanuppad within none []
  invoke void @"??1Counted@@QEAA@XZ"(ptr %v32) noinline [ "funclet"(token %cl4) ]
          to label %L10 unwind label %L2
L10:
  cleanupret from %cl4 unwind label %L2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  %t0 = sub nsw i32 0, 5
  %t1 = call i32 @"?in_the_try@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr %v34, align 4
  %t2 = call i32 @"?in_the_try@@YAHH@Z"(i32 3)
  %t3 = load i32, ptr %v34, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v34, align 4
  %t5 = call i32 @"?beside_the_try@@YAHH@Z"(i32 2)
  %t6 = load i32, ptr %v34, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v34, align 4
  %t8 = call i32 @"?with_objects@@YAHH@Z"(i32 0)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = load i32, ptr %v34, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v34, align 4
  %t12 = sub nsw i32 0, 1
  %t13 = call i32 @"?with_objects@@YAHH@Z"(i32 %t12)
  %t14 = mul nsw i32 %t13, 1000
  %t15 = load i32, ptr %v34, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v34, align 4
  %t17 = load i32, ptr %v34, align 4
  %t18 = load i32, ptr @"?ended@@3HA", align 4
  %t19 = mul nsw i32 %t18, 100000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  %t3 = call i32 @"?makes@@YAHH@Z"(i32 %t2)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local void @_Init_thread_abort(ptr)

declare i32 @__C_specific_handler(...)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.22.0" = internal global i32 0, align 4

@"static.22.0.guard" = internal global i32 0, align 4

@"static.23.1" = internal global i32 0, align 4

@"static.23.1.guard" = internal global i32 0, align 4

@"static.26.2" = internal global i32 0, align 4

@"static.26.2.guard" = internal global i32 0, align 4

