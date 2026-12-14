target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

@"?hold@@3UInfo@@A" = dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @.str.0 }>, align 8

define dso_local i32 @"?decide@@YAHHHPEBDNAEBUInfo@@@Z"(i32 %a0, i32 %a1, ptr %a2, double %a3, ptr %a4) {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca double, align 8
  %v23 = alloca ptr, align 8
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  store ptr %a2, ptr %v21, align 8
  store double %a3, ptr %v22, align 8
  store ptr %a4, ptr %v23, align 8
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v21, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = sext i8 120 to i32
  %t8 = icmp eq i32 %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t1, %t9
  %t11 = load double, ptr %v22, align 8
  %t12 = fcmp ogt double %t11, 0x3FF0000000000000
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v23, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t14, %t17
  %t19 = load i32, ptr @"?seen@@3HA", align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr @"?seen@@3HA", align 4
  %t21 = load i32, ptr %v19, align 4
  %t22 = icmp eq i32 %t21, 3221225477
  br i1 %t22, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t23 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  ret i32 %t23
}

define dso_local void @"?boom@@YAXH@Z"(i32 %a0) noinline {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = inttoptr i64 %t1 to ptr
  store atomic volatile i32 1, ptr %t2 release, align 4
  ret void
}

define dso_local i32 @"?calm@@YAHH@Z"(i32 %a0) noinline {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal noundef i32 @"?filt$0@0@guarded@@"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %t0 = load ptr, ptr %seh.info, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @llvm.eh.recoverfp(ptr @"?guarded@@YAHHPEBDAEBUInfo@@@Z", ptr %seh.frame)
  %t3 = call ptr @llvm.localrecover(ptr @"?guarded@@YAHHPEBDAEBUInfo@@@Z", ptr %t2, i32 0)
  %t4 = load i32, ptr %t3, align 4
  %t5 = call ptr @llvm.localrecover(ptr @"?guarded@@YAHHPEBDAEBUInfo@@@Z", ptr %t2, i32 1)
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call ptr @llvm.localrecover(ptr @"?guarded@@YAHHPEBDAEBUInfo@@@Z", ptr %t2, i32 2)
  %t8 = load double, ptr %t7, align 8
  %t9 = call ptr @llvm.localrecover(ptr @"?guarded@@YAHHPEBDAEBUInfo@@@Z", ptr %t2, i32 3)
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 @"?decide@@YAHHHPEBDNAEBUInfo@@@Z"(i32 %t1, i32 %t4, ptr %t6, double %t8, ptr %t10)
  ret i32 %t11
}

define dso_local i32 @"?guarded@@YAHHPEBDAEBUInfo@@@Z"(i32 %a0, ptr %a1, ptr %a2) personality ptr @__C_specific_handler {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca double, align 8
  %v34 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v29, ptr %v30, ptr %v33, ptr %v31)
  store i32 %a0, ptr %v29, align 4
  store ptr %a1, ptr %v30, align 8
  store ptr %a2, ptr %v31, align 8
  store double 0x4004000000000000, ptr %v33, align 8
  store i32 0, ptr %v34, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = invoke i32 @"?calm@@YAHH@Z"(i32 %t0)
          to label %L3 unwind label %L1
L3:
  store i32 %t1, ptr %v34, align 4
  %t2 = load i32, ptr %v29, align 4
  invoke void @"?boom@@YAXH@Z"(i32 %t2)
          to label %L4 unwind label %L1
L4:
  %t3 = load i32, ptr %v34, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %v34, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr @"?filt$0@0@guarded@@"]
  catchret from %cp5 to label %L6
L6:
  %t5 = load i32, ptr %v34, align 4
  %t6 = add nsw i32 %t5, 7
  ret i32 %t6
L2:
  %t7 = load i32, ptr %v34, align 4
  ret i32 %t7
}

define dso_local i32 @"?quiet@@YAHHPEBD@Z"(i32 %a0, ptr %a1) personality ptr @__C_specific_handler {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v35, ptr %v36)
  store i32 %a0, ptr %v35, align 4
  store ptr %a1, ptr %v36, align 8
  store i32 3, ptr %v38, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr %v38, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  %t2 = sub nsw i32 0, 1
  store i32 %t2, ptr %v38, align 4
  br label %L2
L2:
  %t3 = load i32, ptr %v38, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?guarded@@YAHHPEBDAEBUInfo@@@Z"(i32 0, ptr @.str.1, ptr @"?hold@@3UInfo@@A")
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"?quiet@@YAHHPEBD@Z"(i32 2, ptr @.str.2)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?seen@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

declare ptr @llvm.eh.recoverfp(ptr, ptr)

declare ptr @llvm.localrecover(ptr, ptr, i32 immarg)

declare i32 @__C_specific_handler(...)

declare void @llvm.localescape(...)

@.str.0 = private unnamed_addr constant [2 x i8] c"z\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"q\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

