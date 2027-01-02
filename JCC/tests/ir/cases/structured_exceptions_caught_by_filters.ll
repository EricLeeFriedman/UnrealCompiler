target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?count_record@@YAHPEAU_EXCEPTION_POINTERS@@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 10, %L1 ], [ 1000, %L2 ]
  %t3 = load i32, ptr @"?seen@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?seen@@3HA", align 4
  ret i32 1
}

define dso_local void @"?boom@@YAXH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = inttoptr i64 %t1 to ptr
  store atomic volatile i32 1, ptr %t2 release, align 4
  ret void
}

define dso_local i32 @"?calm@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal noundef i32 @"?filt$0@0@guarded@@YAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %t0 = load ptr, ptr %seh.info, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 3221225477
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i32 @"?count_record@@YAHPEAU_EXCEPTION_POINTERS@@@Z"(ptr %seh.info)
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 0, %L2 ]
  ret i32 %t4
}

define dso_local i32 @"?guarded@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v21 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  store i32 0, ptr %v23, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v21, align 4
  %t1 = invoke i32 @"?calm@@YAHH@Z"(i32 %t0) noinline
          to label %L5 unwind label %L1
L5:
  store i32 %t1, ptr %v23, align 4
  %t2 = load i32, ptr %v21, align 4
  invoke void @"?boom@@YAXH@Z"(i32 %t2) noinline
          to label %L6 unwind label %L1
L6:
  %t3 = load i32, ptr %v23, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %v23, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$0@0@guarded@@YAHH@Z"]
  catchret from %cp3 to label %L4
L4:
  %t5 = load i32, ptr %v23, align 4
  %t6 = add nsw i32 %t5, 7
  ret i32 %t6
L2:
  %t7 = load i32, ptr %v23, align 4
  ret i32 %t7
}

define dso_local i32 @"?leaves@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v24 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  store i32 0, ptr %v26, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v24, align 4
  %t1 = invoke i32 @"?calm@@YAHH@Z"(i32 %t0) noinline
          to label %L7 unwind label %L1
L7:
  store i32 %t1, ptr %v26, align 4
  %t2 = load i32, ptr %v26, align 4
  %t3 = icmp sgt i32 %t2, 5
  br i1 %t3, label %L3, label %L4
L3:
  br label %L2
L4:
  %t4 = load i32, ptr %v26, align 4
  %t5 = invoke i32 @"?calm@@YAHH@Z"(i32 %t4) noinline
          to label %L8 unwind label %L1
L8:
  %t6 = load i32, ptr %v26, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v26, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr null]
  catchret from %cp5 to label %L6
L6:
  %t8 = sub nsw i32 0, 1
  store i32 %t8, ptr %v26, align 4
  br label %L2
L2:
  %t9 = load i32, ptr %v26, align 4
  ret i32 %t9
}

define dso_local i32 @"?caught_by_any@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v27, align 4
  invoke void @"?boom@@YAXH@Z"(i32 %t0) noinline
          to label %L5 unwind label %L1
L5:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  ret i32 3
L2:
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?guarded@@YAHH@Z"(i32 0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?leaves@@YAHH@Z"(i32 10)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?leaves@@YAHH@Z"(i32 1)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?caught_by_any@@YAHH@Z"(i32 0)
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr @"?seen@@3HA", align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

declare i32 @__C_specific_handler(...)

