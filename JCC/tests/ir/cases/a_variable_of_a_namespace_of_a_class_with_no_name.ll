target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0L@@QEAA@XZ"(ptr @"?GCache@@3U<unnamed-type-GCache>@?A0x74C3D617@@A")
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?GCache@@3U<unnamed-type-GCache>@?A0x74C3D617@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?Inner@N@@3U<unnamed-type-Inner>@?A0x74C3D617@1@A" = internal global [4 x i8] c"\04\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?GCache@@3U<unnamed-type-GCache>@?A0x74C3D617@@A", i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"?Get@<unnamed-type-GCache>@?A0x74C3D617@@QEBAHXZ"(ptr @"?GCache@@3U<unnamed-type-GCache>@?A0x74C3D617@@A")
  %t2 = call i32 @"?Twice@<unnamed-type-Inner>@?A0x74C3D617@N@@QEAAHXZ"(ptr @"?Inner@N@@3U<unnamed-type-Inner>@?A0x74C3D617@1@A")
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal void @"static.end.0"() {
L0:
  call void @"??1L@@QEAA@XZ"(ptr @"?GCache@@3U<unnamed-type-GCache>@?A0x74C3D617@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@@QEAA@XZ" = comdat any

define internal i32 @"?Get@<unnamed-type-GCache>@?A0x74C3D617@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define internal i32 @"?Twice@<unnamed-type-Inner>@?A0x74C3D617@N@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

