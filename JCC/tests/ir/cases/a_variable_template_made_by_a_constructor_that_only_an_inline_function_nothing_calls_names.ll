target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?id@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@@3HA", align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?n@@3HA", align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr @"?n@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [6 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$vt@H@@3UC@@A@@YAXXZ", ptr @"??$vt@H@@3UC@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$vu@H@@3UC@@A@@YAXXZ", ptr @"??$vu@H@@3UC@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$b@H@@3HA@@YAXXZ", ptr @"??$b@H@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$r@H@@3AEAHEA@@YAXXZ", ptr @"??$r@H@@3AEAHEA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$braced@H@@3UC@@A@@YAXXZ", ptr @"??$braced@H@@3UC@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$lam@H@@3HA@@YAXXZ", ptr @"??$lam@H@@3HA" }]

@llvm.used = appending global [6 x ptr] [ptr @"??$vt@H@@3UC@@A", ptr @"??$vu@H@@3UC@@A", ptr @"??$b@H@@3HA", ptr @"??$r@H@@3AEAHEA", ptr @"??$braced@H@@3UC@@A", ptr @"??$lam@H@@3HA"], section "llvm.metadata"

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

define linkonce_odr dso_local void @"??__E?$vt@H@@3UC@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr @"??$vt@H@@3UC@@A")
  ret void
}

$"??__E?$vt@H@@3UC@@A@@YAXXZ" = comdat any

$"??$vt@H@@3UC@@A" = comdat any

@"??$vt@H@@3UC@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?$vu@H@@3UC@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr @"??$vu@H@@3UC@@A")
  ret void
}

$"??__E?$vu@H@@3UC@@A@@YAXXZ" = comdat any

$"??$vu@H@@3UC@@A" = comdat any

@"??$vu@H@@3UC@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?$b@H@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$a@H@@3HA", align 4
  %t1 = call i32 @"?id@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr @"??$b@H@@3HA", align 4
  ret void
}

$"??__E?$b@H@@3HA@@YAXXZ" = comdat any

$"??$b@H@@3HA" = comdat any

@"??$b@H@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$r@H@@3AEAHEA@@YAXXZ"() comdat {
L0:
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call i32 @"?id@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  store i32 %t2, ptr %t0, align 4
  store ptr %t0, ptr @"??$r@H@@3AEAHEA", align 8
  ret void
}

$"??__E?$r@H@@3AEAHEA@@YAXXZ" = comdat any

$"??$r@H@@3AEAHEA" = comdat any

@"??$r@H@@3AEAHEA" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

define linkonce_odr dso_local void @"??__E?$braced@H@@3UC@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr @"??$braced@H@@3UC@@A")
  ret void
}

$"??__E?$braced@H@@3UC@@A@@YAXXZ" = comdat any

$"??$braced@H@@3UC@@A" = comdat any

@"??$braced@H@@3UC@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?$lam@H@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?id@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  store i32 %t1, ptr @"??$lam@H@@3HA", align 4
  ret void
}

$"??__E?$lam@H@@3HA@@YAXXZ" = comdat any

$"??$lam@H@@3HA" = comdat any

@"??$lam@H@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??$a@H@@3HA" = comdat any

@"??$a@H@@3HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

