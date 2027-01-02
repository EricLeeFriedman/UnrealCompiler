target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = internal global i32 0, align 4

@"?reg@@3U?$Reg@PEAUS@@@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?in@@3UIn@?$Around@F@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t0
}

define weak_odr dso_local void @"?force@?$Reg@PEAUS@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?force@?$Reg@PEAUS@@@@QEAAXXZ" = comdat any

define weak_odr dso_local void @"?force@In@?$Around@F@@SAXXZ"() comdat {
L0:
  ret void
}

$"?force@In@?$Around@F@@SAXXZ" = comdat any

define internal i32 @"?count@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3HA", align 4
  %t4 = load i32, ptr %v12, align 4
  ret i32 %t4
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?made@?$Made@US@@@@2HA@@YAXXZ", ptr @"?made@?$Made@US@@@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?made@?$Made@F@@2HA@@YAXXZ", ptr @"?made@?$Made@F@@2HA" }]

@llvm.used = appending global [4 x ptr] [ptr @"?force@?$Reg@PEAUS@@@@QEAAXXZ", ptr @"?force@In@?$Around@F@@SAXXZ", ptr @"?made@?$Made@US@@@@2HA", ptr @"?made@?$Made@F@@2HA"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?made@?$Made@US@@@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 3 to i32
  %t1 = call i32 @"?count@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr @"?made@?$Made@US@@@@2HA", align 4
  ret void
}

$"??__E?made@?$Made@US@@@@2HA@@YAXXZ" = comdat any

$"?made@?$Made@US@@@@2HA" = comdat any

@"?made@?$Made@US@@@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?made@?$Made@F@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  %t1 = call i32 @"?count@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr @"?made@?$Made@F@@2HA", align 4
  ret void
}

$"??__E?made@?$Made@F@@2HA@@YAXXZ" = comdat any

$"?made@?$Made@F@@2HA" = comdat any

@"?made@?$Made@F@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

