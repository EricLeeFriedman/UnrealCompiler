target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

define dso_local zeroext i1 @"??8@YA_NAEBUE@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %a0, ptr %v60, align 8
  store i32 %a1, ptr %v61, align 4
  call void @"?note@@YAXH@Z"(i32 51)
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v61, align 4
  %t3 = icmp eq i32 %t1, %t2
  ret i1 %t3
}

define dso_local i32 @"?q@@YAHAEBUK@@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  call void @"?note@@YAXH@Z"(i32 700)
  ret i32 1
}

define dso_local i32 @"?q@@YAH$$QEAUL@@@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  call void @"?note@@YAXH@Z"(i32 701)
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v79 = alloca [8 x i8], align 4
  %v80 = alloca [8 x i8], align 4
  %v81 = alloca [1 x i8], align 1
  store i32 0, ptr @"?h@@3IA", align 4
  %t0 = call ptr @"??0B@@QEAA@XZ"(ptr %v79)
  %t1 = call ptr @"??0B@@QEAA@AEBUA@@@Z"(ptr %v80, ptr %v79)
  %t2 = getelementptr inbounds i8, ptr %v80, i64 4
  %t3 = load i32, ptr %t2, align 4
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = call ptr @"??BC1@@QEBAAEBUV@@XZ"(ptr %v81)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t4, i64 4, i1 false)
  %t5 = load i32, ptr %m0, align 4
  call void @"?note@@YAXH@Z"(i32 %t5)
  %t6 = call ptr @"??0F@@QEAA@H@Z"(ptr %m1, i32 3)
  %t7 = call zeroext i1 @"??8@YA_NAEBUE@@H@Z"(ptr %m1, i32 3)
  %t8 = zext i1 %t7 to i32
  call void @"?note@@YAXH@Z"(i32 %t8)
  %t9 = call ptr @"??0K@@QEAA@H@Z"(ptr %m2, i32 1)
  %t10 = call i32 @"?q@@YAHAEBUK@@@Z"(ptr %m2)
  call void @"?note@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr @"?h@@3IA", align 4
  %t12 = urem i32 %t11, 100000007
  ret i32 %t12
}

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

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 5, ptr %t2, align 4
  call void @"?note@@YAXH@Z"(i32 4)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@@QEAA@AEBUA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BC1@@QEBAAEBUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???BC1@@QEBAAEBUV@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???BC1@@QEBAAEBUV@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???BC1@@QEBAAEBUV@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v43 = getelementptr inbounds i8, ptr @"?c@?1???BC1@@QEBAAEBUV@@XZ@4U2@A", i64 0
  %t6 = call ptr @"??0V@@QEAA@HH@Z"(ptr %v43, i32 2, i32 1)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???BC1@@QEBAAEBUV@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?c@?1???BC1@@QEBAAEBUV@@XZ@4U2@A"
}

$"??BC1@@QEBAAEBUV@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0E@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v56, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  call void @"?note@@YAXH@Z"(i32 105)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0F@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v72, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 9)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0K@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v37, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 6)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0V@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0E@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?c@?1???BC1@@QEBAAEBUV@@XZ@4U2@A" = comdat any

@"?c@?1???BC1@@QEBAAEBUV@@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???BC1@@QEBAAEBUV@@XZ@4HA" = comdat any

@"?$TSS0@?1???BC1@@QEBAAEBUV@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

