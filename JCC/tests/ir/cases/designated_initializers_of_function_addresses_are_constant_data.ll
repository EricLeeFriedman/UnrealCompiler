target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 24
  %t2 = getelementptr inbounds i8, ptr @"?Funcs@St@@2QBUF@CG@@B", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = zext i8 %t6 to i32
  %t8 = sext i8 66 to i32
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 24
  %t12 = getelementptr inbounds i8, ptr @"?Funcs@St@@2QBUF@CG@@B", i64 %t11
  %t13 = load ptr, ptr %t12, align 8
  %t14 = icmp eq ptr %t13, null
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  br i1 %t15, label %L3, label %L4
L3:
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 24
  %t18 = getelementptr inbounds i8, ptr @"?Funcs@St@@2QBUF@CG@@B", i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp eq i32 %t20, 3
  br label %L4
L4:
  %t22 = phi i1 [ false, %L2 ], [ %t21, %L3 ]
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 24
  %t25 = getelementptr inbounds i8, ptr @"?Funcs@St@@2QBUF@CG@@B", i64 %t24
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  %t27 = load ptr, ptr %t26, align 8
  %t28 = icmp eq ptr %t27, @"?execA@L@@SAXPEAUO@@AEAUFr@@QEAX@Z"
  br label %L6
L6:
  %t29 = phi i1 [ false, %L4 ], [ %t28, %L5 ]
  br i1 %t29, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t30 = phi i32 [ 0, %L7 ], [ 1, %L8 ]
  ret i32 %t30
}

define linkonce_odr dso_local void @"?execA@L@@SAXPEAUO@@AEAUFr@@QEAX@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  store ptr %a2, ptr %v26, align 8
  ret void
}

$"?execA@L@@SAXPEAUO@@AEAUFr@@QEAX@Z" = comdat any

define linkonce_odr dso_local void @"?execB@L@@SAXPEAUO@@AEAUFr@@QEAX@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  store ptr %a2, ptr %v30, align 8
  ret void
}

$"?execB@L@@SAXPEAUO@@AEAUFr@@QEAX@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"B\00", align 1

$"?Funcs@St@@2QBUF@CG@@B" = comdat any

@"?Funcs@St@@2QBUF@CG@@B" = linkonce_odr dso_local constant <{ ptr, ptr, [8 x i8], ptr, ptr, [16 x i8], ptr, [8 x i8] }> <{ ptr @.str.0, ptr @"?execA@L@@SAXPEAUO@@AEAUFr@@QEAX@Z", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @.str.1, ptr @"?execB@L@@SAXPEAUO@@AEAUFr@@QEAX@Z", [16 x i8] c"\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"?execA@L@@SAXPEAUO@@AEAUFr@@QEAX@Z", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, comdat, align 16

