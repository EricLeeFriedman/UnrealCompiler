target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Pairs@@3PAUPair@@A" = internal global <{ ptr, ptr, ptr, ptr }> <{ ptr @.str.0, ptr @.str.1, ptr @.str.2, ptr @.str.3 }>, align 16

@"?Ints@@3PAHA" = internal global [3 x i32] [i32 1, i32 2, i32 3], align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??$?0UPair@@$01@?$View@$$CBUPair@@@@QEAA@AEAY01UPair@@@Z"(ptr @"?PairView@@3U?$View@$$CBUPair@@@@A", ptr @"?Pairs@@3PAUPair@@A")
  ret void
}

@"?PairView@@3U?$View@$$CBUPair@@@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??$?0H$02@?$View@H@@QEAA@AEAY02H@Z"(ptr @"?IntView@@3U?$View@H@@A", ptr @"?Ints@@3PAHA")
  ret void
}

@"?IntView@@3U?$View@H@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  store i32 0, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr @"?PairView@@3U?$View@$$CBUPair@@@@A", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 2
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr @"?PairView@@3U?$View@$$CBUPair@@@@A", align 8
  %t4 = icmp eq ptr %t3, @"?Pairs@@3PAUPair@@A"
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load ptr, ptr @"?PairView@@3U?$View@$$CBUPair@@@@A", align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 16
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = sext i32 0 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = sext i8 100 to i32
  %t17 = icmp eq i32 %t15, %t16
  br label %L4
L4:
  %t18 = phi i1 [ false, %L2 ], [ %t17, %L3 ]
  br i1 %t18, label %L5, label %L6
L5:
  %t19 = load i32, ptr %v31, align 4
  %t20 = or i32 %t19, 1
  store i32 %t20, ptr %v31, align 4
  br label %L6
L6:
  %t21 = sext i32 2 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr @"?Ints@@3PAHA", i64 %t22
  store i32 7, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr @"?IntView@@3U?$View@H@@A", i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = icmp eq i32 %t25, 3
  br i1 %t26, label %L7, label %L8
L7:
  %t27 = load ptr, ptr @"?IntView@@3U?$View@H@@A", align 8
  %t28 = sext i32 2 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = icmp eq i32 %t31, 7
  br label %L8
L8:
  %t33 = phi i1 [ false, %L6 ], [ %t32, %L7 ]
  br i1 %t33, label %L9, label %L10
L9:
  %t34 = load i32, ptr %v31, align 4
  %t35 = or i32 %t34, 2
  store i32 %t35, ptr %v31, align 4
  br label %L10
L10:
  %t36 = load i32, ptr %v31, align 4
  ret i32 %t36
}

define linkonce_odr dso_local ptr @"??$?0UPair@@$01@?$View@$$CBUPair@@@@QEAA@AEAY01UPair@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UPair@@$01@?$View@$$CBUPair@@@@QEAA@AEAY01UPair@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H$02@?$View@H@@QEAA@AEAY02H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0H$02@?$View@H@@QEAA@AEAY02H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"c\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"d\00", align 1

