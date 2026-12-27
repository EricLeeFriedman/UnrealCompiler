target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

@"?p@@3PEAUD@@EA" = dso_local global <{ ptr }> <{ ptr @"??$vt@H@@3UD@@A" }>, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?last@@3UD@@A")
  ret void
}

@"?last@@3UD@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?bump@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@@3HA", align 4
  %t2 = load i32, ptr @"?n@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load ptr, ptr @"?p@@3PEAUD@@EA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr @"?last@@3UD@@A", align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?bump@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [4 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?x@S@@2HA@@YAXXZ", ptr @"?x@S@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?d@S@@2UD@@A@@YAXXZ", ptr @"?d@S@@2UD@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$vt@H@@3UD@@A@@YAXXZ", ptr @"??$vt@H@@3UD@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [3 x ptr] [ptr @"?x@S@@2HA", ptr @"?d@S@@2UD@@A", ptr @"??$vt@H@@3UD@@A"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?x@S@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?bump@@YAHXZ"()
  store i32 %t0, ptr @"?x@S@@2HA", align 4
  ret void
}

$"??__E?x@S@@2HA@@YAXXZ" = comdat any

$"?x@S@@2HA" = comdat any

@"?x@S@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?d@S@@2UD@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?d@S@@2UD@@A")
  ret void
}

$"??__E?d@S@@2UD@@A@@YAXXZ" = comdat any

$"?d@S@@2UD@@A" = comdat any

@"?d@S@@2UD@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$vt@H@@3UD@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"??$vt@H@@3UD@@A")
  ret void
}

$"??__E?$vt@H@@3UD@@A@@YAXXZ" = comdat any

$"??$vt@H@@3UD@@A" = comdat any

@"??$vt@H@@3UD@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

