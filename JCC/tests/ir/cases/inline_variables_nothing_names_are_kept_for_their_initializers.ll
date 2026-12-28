target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define linkonce_odr dso_local void @"??__E?computed@Exported@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?computed@Exported@@2HA", align 4
  ret void
}

$"??__E?computed@Exported@@2HA@@YAXXZ" = comdat any

$"?computed@Exported@@2HA" = comdat any

@"?computed@Exported@@2HA" = weak_odr dso_local dllexport global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__Efirst@@3HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?first@@3HA", align 4
  ret void
}

$"??__Efirst@@3HA@@YAXXZ" = comdat any

$"?first@@3HA" = comdat any

@"?first@@3HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__Eobject@@3UN@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0N@@QEAA@XZ"(ptr @"?object@@3UN@@A")
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

$"??__Eobject@@3UN@@A@@YAXXZ" = comdat any

$"?object@@3UN@@A" = comdat any

@"?object@@3UN@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define internal void @"global.init.4"() {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?any@@3HA", align 4
  ret void
}

$"?any@@3HA" = comdat any

@"?any@@3HA" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?next@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = icmp ne i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define weak_odr dso_local dllexport ptr @"??4Exported@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4Exported@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Exported@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4Exported@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define internal void @"static.end.0"() {
L0:
  call void @"??1N@@QEAA@XZ"(ptr @"?object@@3UN@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?next@@YAHH@Z"(i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr @"?made@@3HA", align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1N@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [7 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?computed@Holder@@2HA@@YAXXZ", ptr @"?computed@Holder@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?computed@Exported@@2HA@@YAXXZ", ptr @"?computed@Exported@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__Efirst@@3HA@@YAXXZ", ptr @"?first@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__Eobject@@3UN@@A@@YAXXZ", ptr @"?object@@3UN@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.4", ptr @"?any@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?defined@?$Of@H@@2HA@@YAXXZ", ptr @"?defined@?$Of@H@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?value@?$Of@H@@2HA@@YAXXZ", ptr @"?value@?$Of@H@@2HA" }]

@llvm.used = appending global [7 x ptr] [ptr @"?computed@Holder@@2HA", ptr @"?computed@Exported@@2HA", ptr @"?first@@3HA", ptr @"?object@@3UN@@A", ptr @"?any@@3HA", ptr @"?defined@?$Of@H@@2HA", ptr @"?value@?$Of@H@@2HA"], section "llvm.metadata"

declare dso_local i32 @atexit(ptr)

define linkonce_odr dso_local void @"??__E?computed@Holder@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?computed@Holder@@2HA", align 4
  ret void
}

$"??__E?computed@Holder@@2HA@@YAXXZ" = comdat any

$"?computed@Holder@@2HA" = comdat any

@"?computed@Holder@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?defined@?$Of@H@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?defined@?$Of@H@@2HA", align 4
  ret void
}

$"??__E?defined@?$Of@H@@2HA@@YAXXZ" = comdat any

$"?defined@?$Of@H@@2HA" = comdat any

@"?defined@?$Of@H@@2HA" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?value@?$Of@H@@2HA@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?value@?$Of@H@@2HA", align 4
  ret void
}

$"??__E?value@?$Of@H@@2HA@@YAXXZ" = comdat any

$"?value@?$Of@H@@2HA" = comdat any

@"?value@?$Of@H@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

