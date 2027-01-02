target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr @"?hidden@@3UA@@A", i32 3)
  ret void
}

@"?hidden@@3UA@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?seven@@YAHXZ"()
  store i32 %t0, ptr @"?chosen@@3HA", align 4
  ret void
}

$"?chosen@@3HA" = comdat any

@"?chosen@@3HA" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"?p@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?v@?$S@H@@2HA" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = load i32, ptr @"?hidden@@3UA@@A", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?chosen@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr @"?p@@3PEAHEA", align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load i32, ptr @"?made@@3HA", align 4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?seven@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

$"?seven@@YAHXZ" = comdat any

@llvm.used = appending global [5 x ptr] [ptr @"__cxx_init_fn_ptr.1", ptr @"__cxx_init_fn_ptr.2", ptr @"__cxx_init_fn_ptr.3", ptr @"?chosen@@3HA", ptr @"?v@?$S@H@@2HA"], section "llvm.metadata"

@"__cxx_init_fn_ptr.1" = internal constant ptr @"global.init.0", section ".mine$u"

@"__cxx_init_fn_ptr.2" = internal constant ptr @"global.init.1", section ".mine$u", comdat($"?chosen@@3HA")

@"__cxx_init_fn_ptr.3" = internal constant ptr @"??__E?v@?$S@H@@2HA@@YAXXZ", section ".mine$u", comdat($"?v@?$S@H@@2HA")

define linkonce_odr dso_local void @"??__E?v@?$S@H@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?seven@@YAHXZ"()
  store i32 %t0, ptr @"?v@?$S@H@@2HA", align 4
  ret void
}

$"??__E?v@?$S@H@@2HA@@YAXXZ" = comdat any

$"?v@?$S@H@@2HA" = comdat any

@"?v@?$S@H@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

