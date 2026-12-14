target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?a@@3HB" = dso_local constant i32 5, align 4

@"?b@@3HB" = dso_local constant i32 3, align 4

@"?c@@3HB" = dso_local constant i32 195, align 4

@"?d@@3HB" = dso_local constant i32 199, align 4

@"?event@@3QEBUUid@@EB" = dso_local constant <{ ptr }> <{ ptr @"?type@Event@@2UUid@@B" }>, align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?a@@3HB", align 4
  %t1 = load i32, ptr @"?b@@3HB", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?c@@3HB", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"?d@@3HB", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr @"?event@@3QEBUUid@@EB", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp eq i32 %t9, 0
  br i1 %t10, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?type@Event@@2UUid@@B", align 4
  %t3 = call ptr @"??0?$View@_W@@QEAA@PEB_W@Z"(ptr %m0, ptr @.str.1)
  %t4 = call i32 @"??$hash@_W@@YAIU?$View@_W@@@Z"(ptr %m0)
  %t5 = icmp eq i32 %t2, %t4
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t7 = add nsw i32 %t1, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$View@_W@@QEAA@PEB_W@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v22, align 8
  %t5 = call i32 @"??$length@_W@@YAHPEB_W@Z"(ptr %t4)
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$View@_W@@QEAA@PEB_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$hash@_W@@YAIU?$View@_W@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i16, align 2
  store ptr %a0, ptr %v37, align 8
  store i32 2166136261, ptr %v40, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @"?begin@?$View@_W@@QEBAPEB_WXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$View@_W@@QEBAPEB_WXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i16, ptr %t6, align 2
  store i16 %t7, ptr %v41, align 2
  %t8 = load i16, ptr %v41, align 2
  %t9 = zext i16 %t8 to i32
  %t10 = and i32 %t9, 255
  %t11 = load i32, ptr %v40, align 4
  %t12 = xor i32 %t11, %t10
  store i32 %t12, ptr %v40, align 4
  %t13 = load i32, ptr %v40, align 4
  %t14 = mul i32 %t13, 16777619
  store i32 %t14, ptr %v40, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 2
  store ptr %t16, ptr %m0, align 8
  br label %L1
L4:
  %t17 = load i32, ptr %v40, align 4
  ret i32 %t17
}

$"??$hash@_W@@YAIU?$View@_W@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$length@_W@@YAHPEB_W@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v12, align 8
  store i32 0, ptr %v15, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v12, align 8
  %t1 = mul i64 1, 2
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  store ptr %t2, ptr %v12, align 8
  %t3 = load i16, ptr %t0, align 2
  %t4 = icmp ne i16 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load i32, ptr %v15, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v15, align 4
  br label %L1
L3:
  %t7 = load i32, ptr %v15, align 4
  ret i32 %t7
}

$"??$length@_W@@YAHPEB_W@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$View@_W@@QEBAPEB_WXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$View@_W@@QEBAPEB_WXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$View@_W@@QEBAPEB_WXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  ret ptr %t7
}

$"?end@?$View@_W@@QEBAPEB_WXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [9 x i16] [i16 68, i16 105, i16 115, i16 112, i16 97, i16 116, i16 99, i16 104, i16 0], align 2

@.str.1 = private unnamed_addr constant [9 x i16] [i16 68, i16 105, i16 115, i16 112, i16 97, i16 116, i16 99, i16 104, i16 0], align 2

$"?type@Event@@2UUid@@B" = comdat any

@"?type@Event@@2UUid@@B" = linkonce_odr dso_local constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\8B\D6mb\00\00\00\00", ptr @.str.0 }>, comdat, align 8

