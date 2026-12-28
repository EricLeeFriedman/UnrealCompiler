target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?P@Statics@@2UParams@@B" = dso_local constant <{ ptr, ptr, [8 x i8] }> <{ ptr @"?TypeInfo@Statics@@2UInfo@@B", ptr @"?Meta@Statics@@2QBUPair@@B", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Channel@@QEAA@XZ"(ptr @"?ChannelObject@@3UChannel@@A")
  ret void
}

@"?ChannelObject@@3UChannel@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?TheChannel@@3AEAUChannel@@EA" = dso_local constant ptr @"?ChannelObject@@3UChannel@@A", align 8

define dso_local ptr @"?get@@YAPEBUInfo@@XZ"() {
L0:
  ret ptr @"?TypeInfo@Statics@@2UInfo@@B"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?P@Statics@@2UParams@@B", i64 16
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?P@Statics@@2UParams@@B", align 8
  %t3 = call ptr @"?get@@YAPEBUInfo@@XZ"()
  %t4 = icmp eq ptr %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr @"?P@Statics@@2UParams@@B", align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t6, %t10
  %t12 = getelementptr inbounds i8, ptr @"?P@Statics@@2UParams@@B", i64 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 16
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = sext i32 0 to i64
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = sext i8 73 to i32
  %t23 = icmp eq i32 %t21, %t22
  br i1 %t23, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t24 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t25 = add nsw i32 %t11, %t24
  %t26 = load ptr, ptr @"?TheChannel@@3AEAUChannel@@EA", align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 10000
  %t29 = add nsw i32 %t25, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0Channel@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Channel@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [8 x i8] c"Comment\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [12 x i8] c"IncludePath\00", align 1

@.str.3 = private unnamed_addr constant [18 x i8] c"Misc/TextBuffer.h\00", align 1

$"?TypeInfo@Statics@@2UInfo@@B" = comdat any

@"?TypeInfo@Statics@@2UInfo@@B" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\07\00\00\00", comdat, align 4

$"?Meta@Statics@@2QBUPair@@B" = comdat any

@"?Meta@Statics@@2QBUPair@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, ptr }> <{ ptr @.str.0, ptr @.str.1, ptr @.str.2, ptr @.str.3 }>, comdat, align 16

