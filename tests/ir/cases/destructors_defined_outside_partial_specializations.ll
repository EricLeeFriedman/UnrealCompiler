target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr @"??0?$Leaf@_N$02@@QEAA@XZ"(ptr %t0)
  store ptr %t0, ptr %v29, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v30, align 4
  %t4 = load ptr, ptr %v29, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  call void @"??1?$Leaf@_N$02@@QEAA@XZ"(ptr %t4)
  call void @"??3@YAXPEAX_K@Z"(ptr %t4, i64 4)
  br label %L2
L2:
  %t6 = load i32, ptr %v30, align 4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$Leaf@_N$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Leaf@_N$02@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Leaf@_N$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Leaf@_N$02@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

