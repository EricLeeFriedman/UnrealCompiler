target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Early@@QEAA@XZ"(ptr @"?early@@3UEarly@@A")
  ret void
}

@"?early@@3UEarly@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?other@@3HA" = dso_local global i32 11, align 4

@"?late@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?v@?$A@H@@2HA" }>, align 8

@"?lref@@3AEAHEA" = dso_local constant ptr getelementptr (i8, ptr @"?w@?$A@H@@2PAHA", i64 8), align 8

@"?larr@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?w@?$A@H@@2PAHA", i64 4) }>, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = load ptr, ptr @"?ref@?$A@H@@2AEAHEA", align 8
  store ptr %t0, ptr @"?pr@@3PEAHEA", align 8
  ret void
}

@"?pr@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?obj@@3U?$A@H@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?via@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?i@?$A@H@@2HA" }>, align 8

@"?r2@@3AEAHEA" = dso_local constant ptr getelementptr (i8, ptr @"?w@?$A@H@@2PAHA", i64 4), align 8

@"?r3@@3AEAHEA" = dso_local constant ptr getelementptr (i8, ptr @"?w@?$A@H@@2PAHA", i64 8), align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3UEarly@@A", align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = load ptr, ptr @"?lref@@3AEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t3, 9
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = load ptr, ptr @"?larr@@3PEAHEA", align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp ne i32 %t6, 8
  br label %L4
L4:
  %t8 = phi i1 [ true, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L6, label %L5
L5:
  %t9 = load ptr, ptr @"?pr@@3PEAHEA", align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp ne i32 %t10, 11
  br label %L6
L6:
  %t12 = phi i1 [ true, %L4 ], [ %t11, %L5 ]
  br i1 %t12, label %L8, label %L7
L7:
  %t13 = load ptr, ptr @"?pr@@3PEAHEA", align 8
  %t14 = icmp ne ptr %t13, @"?other@@3HA"
  br label %L8
L8:
  %t15 = phi i1 [ true, %L6 ], [ %t14, %L7 ]
  br i1 %t15, label %L10, label %L9
L9:
  %t16 = load ptr, ptr @"?via@@3PEAHEA", align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 3
  br label %L10
L10:
  %t19 = phi i1 [ true, %L8 ], [ %t18, %L9 ]
  br i1 %t19, label %L12, label %L11
L11:
  %t20 = load ptr, ptr @"?r2@@3AEAHEA", align 8
  %t21 = load ptr, ptr @"?larr@@3PEAHEA", align 8
  %t22 = icmp ne ptr %t20, %t21
  br label %L12
L12:
  %t23 = phi i1 [ true, %L10 ], [ %t22, %L11 ]
  br i1 %t23, label %L13, label %L14
L13:
  ret i32 2
L14:
  %t24 = load ptr, ptr @"?r3@@3AEAHEA", align 8
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr @"?w@?$A@H@@2PAHA", i64 %t26
  %t28 = icmp ne ptr %t24, %t27
  %t29 = zext i1 %t28 to i32
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0Early@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr @"?late@@3PEAHEA", align 8
  %t3 = icmp eq ptr %t2, null
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = load ptr, ptr @"?late@@3PEAHEA", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t5, 4
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L4, label %L3
L3:
  %t8 = load ptr, ptr @"?larr@@3PEAHEA", align 8
  %t9 = icmp eq ptr %t8, null
  br label %L4
L4:
  %t10 = phi i1 [ true, %L2 ], [ %t9, %L3 ]
  %t11 = zext i1 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Early@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?v@?$A@H@@2HA" = comdat any

@"?v@?$A@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

$"?w@?$A@H@@2PAHA" = comdat any

@"?w@?$A@H@@2PAHA" = linkonce_odr dso_local global [12 x i8] c"\07\00\00\00\08\00\00\00\09\00\00\00", comdat, align 4

$"?ref@?$A@H@@2AEAHEA" = comdat any

@"?ref@?$A@H@@2AEAHEA" = linkonce_odr dso_local constant ptr @"?other@@3HA", comdat, align 8

$"?i@?$A@H@@2HA" = comdat any

@"?i@?$A@H@@2HA" = linkonce_odr dso_local global i32 3, comdat, align 4

