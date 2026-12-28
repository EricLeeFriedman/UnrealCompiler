target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB", align 8
  %t1 = icmp eq ptr %t0, @"?c@?$D@H@@2QBDB"
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = load ptr, ptr @"?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB", align 8
  %t5 = icmp eq ptr %t4, @"?c@?$D@M@@2QBDB"
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t3, %t7
  %t9 = load ptr, ptr @"?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB", align 8
  %t10 = icmp ne ptr %t9, @"?c@?$D@H@@2QBDB"
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB@@YAXXZ", ptr @"?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB@@YAXXZ", ptr @"?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB" }]

@llvm.used = appending global [2 x ptr] [ptr @"?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB", ptr @"?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB"], section "llvm.metadata"

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

$"?c@?$D@H@@2QBDB" = comdat any

@"?c@?$D@H@@2QBDB" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define linkonce_odr dso_local void @"??__E?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB@@YAXXZ"() comdat {
L0:
  store ptr @"?c@?$D@H@@2QBDB", ptr @"?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB", align 8
  ret void
}

$"??__E?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB@@YAXXZ" = comdat any

$"?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB" = comdat any

@"?p@?$A@$1?c@?$D@H@@2QBDB@@2PEBDEB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"?c@?$D@M@@2QBDB" = comdat any

@"?c@?$D@M@@2QBDB" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define linkonce_odr dso_local void @"??__E?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB@@YAXXZ"() comdat {
L0:
  store ptr @"?c@?$D@M@@2QBDB", ptr @"?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB", align 8
  ret void
}

$"??__E?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB@@YAXXZ" = comdat any

$"?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB" = comdat any

@"?p@?$A@$1?c@?$D@M@@2QBDB@@2PEBDEB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

