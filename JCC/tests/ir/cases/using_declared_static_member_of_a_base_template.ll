target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"??$f@H@?$InClass@$02@@QEBAHAEBH@Z"(ptr %v41, ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?g@?$Other@$01@@QEBAHXZ"(ptr %v42)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@H@?$InClass@$02@@QEBAHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load i32, ptr @"?dX@?$Deltas@$02@@2UD@@B", align 4
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$f@H@?$InClass@$02@@QEBAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$Other@$01@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?dY@?$Deltas@$01@@2UD@@B", align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

$"?g@?$Other@$01@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0D@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?dX@?$Deltas@$02@@2UD@@B@@YAXXZ", ptr @"?dX@?$Deltas@$02@@2UD@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?dY@?$Deltas@$01@@2UD@@B@@YAXXZ", ptr @"?dY@?$Deltas@$01@@2UD@@B" }]

@llvm.used = appending global [2 x ptr] [ptr @"?dX@?$Deltas@$02@@2UD@@B", ptr @"?dY@?$Deltas@$01@@2UD@@B"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?dX@?$Deltas@$02@@2UD@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?dX@?$Deltas@$02@@2UD@@B")
  ret void
}

$"??__E?dX@?$Deltas@$02@@2UD@@B@@YAXXZ" = comdat any

$"?dX@?$Deltas@$02@@2UD@@B" = comdat any

@"?dX@?$Deltas@$02@@2UD@@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?dY@?$Deltas@$01@@2UD@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?dY@?$Deltas@$01@@2UD@@B")
  ret void
}

$"??__E?dY@?$Deltas@$01@@2UD@@B@@YAXXZ" = comdat any

$"?dY@?$Deltas@$01@@2UD@@B" = comdat any

@"?dY@?$Deltas@$01@@2UD@@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

