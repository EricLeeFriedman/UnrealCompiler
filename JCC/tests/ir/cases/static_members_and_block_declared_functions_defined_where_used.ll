target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Buckets@FP@?A0x74C3D617@@2PAEA" = internal global [2 x i8] zeroinitializer, align 1

@"?N@FP@?A0x74C3D617@@2PAHA" = internal global [2 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca i32, align 4
  call void @"?defrag@@YAXXZ"()
  %t0 = zext i8 1 to i64
  %t1 = getelementptr inbounds i8, ptr @"?Buckets@FP@?A0x74C3D617@@2PAEA", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = add i8 %t2, 1
  store i8 %t3, ptr %t1, align 1
  %t4 = load i8, ptr %t1, align 1
  %t5 = zext i8 %t4 to i32
  store i32 %t5, ptr %v35, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?N@FP@?A0x74C3D617@@2PAHA", i64 %t7
  store i32 4, ptr %t8, align 4
  %t9 = load i32, ptr %v35, align 4
  %t10 = icmp eq i32 %t9, 1
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr @"?N@FP@?A0x74C3D617@@2PAHA", i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp eq i32 %t14, 4
  br label %L2
L2:
  %t16 = phi i1 [ false, %L0 ], [ %t15, %L1 ]
  br i1 %t16, label %L3, label %L4
L3:
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr @"?Cfgs@FSer@@2PAPEBUFCfg@@A", i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp eq i32 %t21, 3
  br label %L4
L4:
  %t23 = phi i1 [ false, %L2 ], [ %t22, %L3 ]
  br i1 %t23, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t24 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t24
}

define linkonce_odr dso_local void @"?defrag@@YAXXZ"() comdat {
L0:
  ret void
}

$"?defrag@@YAXXZ" = comdat any

$"?Q@FSer@@2UFCfg@@B" = comdat any

@"?Q@FSer@@2UFCfg@@B" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"?Q10@FSer@@2UFCfg@@B" = comdat any

@"?Q10@FSer@@2UFCfg@@B" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"?Cfgs@FSer@@2PAPEBUFCfg@@A" = comdat any

@"?Cfgs@FSer@@2PAPEBUFCfg@@A" = linkonce_odr dso_local global <{ ptr, ptr, [8 x i8] }> <{ ptr @"?Q@FSer@@2UFCfg@@B", ptr @"?Q10@FSer@@2UFCfg@@B", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, comdat, align 16

