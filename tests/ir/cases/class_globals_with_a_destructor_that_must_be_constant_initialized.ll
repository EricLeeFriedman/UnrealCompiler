target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?destroyed@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?g1@@3UL@@A" = dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @.str.0 }>, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?g2@@3UL@@A" = dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\06\00\00\00\00\00\00\00", ptr @.str.1 }>, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?g3@@3UL@@A" = internal global [16 x i8] c"\08\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.4"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.3")
  ret void
}

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?g1@@3UL@@A", align 4
  %t1 = load i32, ptr @"?g2@@3UL@@A", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?h@H@@2UL@@A", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"?g3@@3UL@@A", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = getelementptr inbounds i8, ptr @"?g1@@3UL@@A", i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = getelementptr inbounds i8, ptr @"?g1@@3UL@@A", i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = sext i32 1 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = sext i8 98 to i32
  %t17 = icmp eq i32 %t15, %t16
  br label %L2
L2:
  %t18 = phi i1 [ false, %L0 ], [ %t17, %L1 ]
  br i1 %t18, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t19 = phi i32 [ 100, %L3 ], [ 0, %L4 ]
  %t20 = add nsw i32 %t6, %t19
  ret i32 %t20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = icmp eq i32 %t0, 126
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t3 = call i32 @"?read_early@@YAHXZ"()
  %t4 = icmp eq i32 %t3, 126
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr @"?destroyed@@3HA", align 4
  %t8 = icmp eq i32 %t7, 0
  br i1 %t8, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define internal void @"static.end.0"() {
L0:
  call void @"??1L@@QEAA@XZ"(ptr @"?g1@@3UL@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1L@@QEAA@XZ"(ptr @"?g2@@3UL@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1L@@QEAA@XZ"(ptr @"?h@H@@2UL@@A")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1L@@QEAA@XZ"(ptr @"?g3@@3UL@@A")
  ret void
}

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?destroyed@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?destroyed@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.4"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?h@H@@2UL@@A@@YAXXZ", ptr @"?h@H@@2UL@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?h@H@@2UL@@A"], section "llvm.metadata"

declare dso_local i32 @atexit(ptr)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"ef\00", align 1

$"?h@H@@2UL@@A" = comdat any

@"?h@H@@2UL@@A" = linkonce_odr dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @.str.2 }>, comdat, align 8

define linkonce_odr dso_local void @"??__E?h@H@@2UL@@A@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

$"??__E?h@H@@2UL@@A@@YAXXZ" = comdat any

