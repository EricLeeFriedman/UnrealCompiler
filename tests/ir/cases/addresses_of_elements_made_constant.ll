target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ga@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 4

@"?s@@3US@@A" = dso_local global [8 x i8] c"\05\00\00\00\06\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"?r@@3AEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr @"?m@@3AEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?r@@3AEAHEA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?ga@@3PAHA", i64 8), align 8

@"?m@@3AEAHEA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?s@@3US@@A", i64 4), align 8

define internal void @"global.init.1"() {
L0:
  %t0 = load ptr, ptr @"?a1@@3UA@@A", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr @"?a2@@3UA@@A", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr @"?early2@@3HA", align 4
  ret void
}

@"?early2@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?a1@@3UA@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?ga@@3PAHA", i64 4) }>, align 8

@"?a2@@3UA@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?ga@@3PAHA", i64 12) }>, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?late@@3QEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?early3@@3HA", align 4
  ret void
}

@"?early3@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?late@@3QEBHEB" = dso_local constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?ga@@3PAHA", i64 12) }>, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = load ptr, ptr @"?q@@3UQ@@A", align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?early4@@3HA", align 4
  ret void
}

@"?early4@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?q@@3UQ@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?ga@@3PAHA", i64 4) }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100000
  %t2 = load i32, ptr @"?early2@@3HA", align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?early3@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?early4@@3HA", align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"?k@@3QEAHEA" = external dso_local global ptr, align 8

