target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?count@@3HA" = dso_local global i32 0, align 4

define linkonce_odr dso_local void @"??__Ethird@@3UT@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0T@@QEAA@XZ"(ptr @"?third@@3UT@@A")
  ret void
}

$"??__Ethird@@3UT@@A@@YAXXZ" = comdat any

$"?third@@3UT@@A" = comdat any

@"?third@@3UT@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?third@@3UT@@A", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr @"?second@S@@2UT@@A", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?first@S@@2UT@@A", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?count@@3HA", align 4
  %t4 = load i32, ptr @"?count@@3HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0T@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?first@S@@2UT@@A@@YAXXZ", ptr @"?first@S@@2UT@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?second@S@@2UT@@A@@YAXXZ", ptr @"?second@S@@2UT@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__Ethird@@3UT@@A@@YAXXZ", ptr @"?third@@3UT@@A" }]

@llvm.used = appending global [3 x ptr] [ptr @"?first@S@@2UT@@A", ptr @"?second@S@@2UT@@A", ptr @"?third@@3UT@@A"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?first@S@@2UT@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0T@@QEAA@XZ"(ptr @"?first@S@@2UT@@A")
  ret void
}

$"??__E?first@S@@2UT@@A@@YAXXZ" = comdat any

$"?first@S@@2UT@@A" = comdat any

@"?first@S@@2UT@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?second@S@@2UT@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0T@@QEAA@XZ"(ptr @"?second@S@@2UT@@A")
  ret void
}

$"??__E?second@S@@2UT@@A@@YAXXZ" = comdat any

$"?second@S@@2UT@@A" = comdat any

@"?second@S@@2UT@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

