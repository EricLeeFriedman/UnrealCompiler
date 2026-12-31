target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [12 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [12 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [12 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [12 x i8], align 4
  %v35 = alloca [12 x i8], align 4
  %v36 = alloca [12 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 8
  %v41 = alloca [8 x i8], align 8
  %v42 = alloca [4 x i8], align 4
  store i32 0, ptr @"?h@@3IA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v35, i64 12, i1 false)
  %t0 = call ptr @"??$?0UC1@@@C0@@QEAA@UC1@@@Z"(ptr %m0, ptr %m1)
  store ptr %m0, ptr %v37, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v36, i64 12, i1 false)
  %t3 = call ptr @"??$?0UC1@@@C0@@QEAA@UC1@@@Z"(ptr %m2, ptr %m3)
  store ptr %m2, ptr %v38, align 8
  %t4 = load ptr, ptr %v38, align 8
  %t5 = load i32, ptr %t4, align 4
  call void @"?note@@YAXH@Z"(i32 %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v35, i64 12, i1 false)
  %t6 = call ptr @"??$?0UC1@@@C0@@QEAA@UC1@@@Z"(ptr %m4, ptr %m5)
  store ptr %m4, ptr %v39, align 8
  %t7 = load ptr, ptr %v39, align 8
  %t8 = load i32, ptr %t7, align 4
  call void @"?note@@YAXH@Z"(i32 %t8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m7, ptr align 4 %v35, i64 12, i1 false)
  %t9 = call ptr @"??$?0UC1@@@C0@@QEAA@UC1@@@Z"(ptr %m6, ptr %m7)
  %t10 = load i32, ptr %m6, align 4
  call void @"?note@@YAXH@Z"(i32 %t10)
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 %v35, i64 12, i1 false)
  %t11 = call ptr @"??$?0UC1@@@C0@@QEAA@UC1@@@Z"(ptr %m8, ptr %m9)
  store ptr %m8, ptr %v40, align 8
  %t12 = load ptr, ptr %v40, align 8
  %t13 = load i32, ptr %t12, align 4
  call void @"?note@@YAXH@Z"(i32 %t13)
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 %v36, i64 12, i1 false)
  %t14 = call ptr @"??$?0UC1@@@C0@@QEAA@UC1@@@Z"(ptr %m10, ptr %m11)
  store ptr %m10, ptr %v41, align 8
  %t15 = load ptr, ptr %v41, align 8
  %t16 = load i32, ptr %t15, align 4
  call void @"?note@@YAXH@Z"(i32 %t16)
  %t17 = call ptr @"??BC1@@QEBAAEAUC0@@XZ"(ptr %v35)
  %t18 = call ptr @"??0C0@@QEAA@AEBU0@@Z"(ptr %v42, ptr %t17)
  %t19 = load i32, ptr %v42, align 4
  call void @"?note@@YAXH@Z"(i32 %t19)
  %t20 = load i32, ptr @"?h@@3IA", align 4
  %t21 = urem i32 %t20, 100000007
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??$?0UC1@@@C0@@QEAA@UC1@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 40 to i64
  %t3 = add i64 12, %t2
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UC1@@@C0@@QEAA@UC1@@@Z" = comdat any

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 131
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  %t4 = add i32 %t3, 1
  store i32 %t4, ptr @"?h@@3IA", align 4
  ret void
}

define linkonce_odr dso_local ptr @"??BC1@@QEBAAEAUC0@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 9)
  %t0 = load atomic i32, ptr @"?$TSS0@?1???BC1@@QEBAAEAUC0@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???BC1@@QEBAAEAUC0@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???BC1@@QEBAAEAUC0@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v30 = getelementptr inbounds i8, ptr @"?s@?1???BC1@@QEBAAEAUC0@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0C0@@QEAA@XZ"(ptr %v30)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???BC1@@QEBAAEAUC0@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?s@?1???BC1@@QEBAAEAUC0@@XZ@4U2@A"
}

$"??BC1@@QEBAAEAUC0@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C0@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C0@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C0@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?s@?1???BC1@@QEBAAEAUC0@@XZ@4U2@A" = comdat any

@"?s@?1???BC1@@QEBAAEAUC0@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???BC1@@QEBAAEAUC0@@XZ@4HA" = comdat any

@"?$TSS0@?1???BC1@@QEBAAEAUC0@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

