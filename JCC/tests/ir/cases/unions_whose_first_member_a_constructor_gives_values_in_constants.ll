target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?offsets@@3QBUIndex2@@B" = dso_local constant [32 x i8] c"\FF\FF\FF\FF\00\00\00\00\01\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\01\00\00\00", align 16

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?InvalidEdge@Mesh@@2UIndex2@@B", align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr @"?offsets@@3QBUIndex2@@B", i64 %t3
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t1, %t7
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr @"?offsets@@3QBUIndex2@@B", i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = icmp ne ptr @"?InvalidEdge@Mesh@@2UIndex2@@B", null
  %t2 = zext i1 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?InvalidEdge@Mesh@@2UIndex2@@B" = comdat any

@"?InvalidEdge@Mesh@@2UIndex2@@B" = linkonce_odr dso_local constant [8 x i8] c"\F9\FF\FF\FF\F8\FF\FF\FF", comdat, align 4

