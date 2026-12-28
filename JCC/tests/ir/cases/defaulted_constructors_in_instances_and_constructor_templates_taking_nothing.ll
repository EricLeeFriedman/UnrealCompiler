target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?use_cont@@YAMXZ"() {
L0:
  %v38 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 12, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v38, i64 12
  store i32 0, ptr %t0, align 4
  %t1 = load float, ptr %v38, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 12
  %t3 = load i32, ptr %t2, align 4
  %t4 = sitofp i32 %t3 to float
  %t5 = fadd float %t1, %t4
  ret float %t5
}

define dso_local i32 @"?holder@@YAHXZ"() {
L0:
  %v62 = alloca [8 x i8], align 8
  %t0 = call ptr @"??$?0$$V@?$Obj@UInfo@@@@QEAA@XZ"(ptr %v62)
  %t1 = load ptr, ptr %v62, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  call void @"??1?$Obj@UInfo@@@@QEAA@XZ"(ptr %v62)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call float @"?use_cont@@YAMXZ"()
  %t1 = fptosi float %t0 to i32
  %t2 = call i32 @"?holder@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 100, %L1 ], [ 200, %L2 ]
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??$?0$$V@?$Obj@UInfo@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$$V@?$Obj@UInfo@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Obj@UInfo@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 8)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Obj@UInfo@@@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

