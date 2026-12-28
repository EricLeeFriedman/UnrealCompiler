target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?count@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 8, i1 false)
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  store ptr %t0, ptr %v24, align 8
  %t1 = call ptr @"??B?$smart_pointer@UContext@@@@QEBAPEAUContext@@XZ"(ptr %v24)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  call void @"??1Context@@QEAA@XZ"(ptr %t1)
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 1)
  br label %L2
L2:
  %t3 = load i32, ptr @"?count@@3HA", align 4
  %t4 = add nsw i32 %t3, 4
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??B?$smart_pointer@UContext@@@@QEBAPEAUContext@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$smart_pointer@UContext@@@@QEBAPEAUContext@@XZ" = comdat any

define linkonce_odr dso_local void @"??1Context@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?count@@3HA", align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr @"?count@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Context@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

