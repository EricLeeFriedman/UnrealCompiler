target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca ptr, align 8
  %t0 = call ptr @"??0?$LeafNode@_N$02@@QEAA@XZ"(ptr %v34)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t2 = call ptr @"??0?$LeafNode@_N$02@@QEAA@XZ"(ptr %t1)
  store ptr %t1, ptr %v36, align 8
  %t3 = load ptr, ptr %v36, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  call void @"??1?$LeafNode@_N$02@@QEAA@XZ"(ptr %t3)
  call void @"??3@YAXPEAX_K@Z"(ptr %t3, i64 4)
  br label %L2
L2:
  %t5 = load i32, ptr %v34, align 4
  %t6 = icmp eq i32 %t5, 1
  br i1 %t6, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t7 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  call void @"??1?$LeafNode@H$02@@QEAA@XZ"(ptr %v35)
  call void @"??1?$LeafNode@_N$02@@QEAA@XZ"(ptr %v34)
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$LeafNode@_N$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$LeafNode@_N$02@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$LeafNode@_N$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$LeafNode@_N$02@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$LeafNode@H$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$LeafNode@H$02@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

