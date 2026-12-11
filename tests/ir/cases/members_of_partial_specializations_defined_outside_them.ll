target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  %v93 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v91, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v91, i8 0, i64 1, i1 false)
  store i32 1, ptr %v91, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v92, i8 0, i64 1, i1 false)
  store i32 2, ptr %v92, align 4
  store i32 3, ptr %v93, align 4
  call void @"??$Then@AEAH@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA?A_PAEAHH@Z"(ptr %v91, ptr sret([4 x i8]) align 4 %m0, ptr %v93, i32 0)
  %t0 = call i32 @"?Enqueue@?$Chain@UL@@X@@QEAAHXZ"(ptr %m0)
  call void @"??$Then@AEAH@?$Base@U?$Op@UL@@H@@UL@@H@@QEAA?A_PAEAHH@Z"(ptr %v92, ptr sret([4 x i8]) align 4 %m1, ptr %v93, i32 0)
  %t1 = call i32 @"?Enqueue@?$Chain@UL@@H@@QEAAHXZ"(ptr %m1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?Count@?$Base@U?$Op@UL@@X@@UL@@X@@QEAAHH@Z"(ptr %v91, i32 1)
  %t5 = mul nsw i32 %t4, 100000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?Count@?$Base@U?$Op@UL@@H@@UL@@H@@QEAAHH@Z"(ptr %v92, i32 1)
  %t8 = mul nsw i32 %t7, 1000000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?Twice@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA@H@Z"(ptr %v91, i32 5)
  %t11 = add nsw i32 %t9, %t10
  store i32 4, ptr %m2, align 4
  call void @"??$Then@H@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA?A_P$$QEAHH@Z"(ptr %v91, ptr sret([4 x i8]) align 4 %m3, ptr %m2, i32 0)
  %t12 = call i32 @"?Enqueue@?$Chain@UL@@H@@QEAAHXZ"(ptr %m3)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local void @"??$Then@AEAH@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA?A_PAEAHH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  store i32 %a1, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v71, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = add nsw i32 %t4, 1000
  store i32 %t5, ptr %ret, align 4
  ret void
}

$"??$Then@AEAH@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA?A_PAEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Enqueue@?$Chain@UL@@X@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Enqueue@?$Chain@UL@@X@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??$Then@AEAH@?$Base@U?$Op@UL@@H@@UL@@H@@QEAA?A_PAEAHH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  store i32 %a1, ptr %v65, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v64, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %ret, align 4
  ret void
}

$"??$Then@AEAH@?$Base@U?$Op@UL@@H@@UL@@H@@QEAA?A_PAEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Enqueue@?$Chain@UL@@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Enqueue@?$Chain@UL@@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Count@?$Base@U?$Op@UL@@X@@UL@@X@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"?Count@?$Base@U?$Op@UL@@X@@UL@@X@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Count@?$Base@U?$Op@UL@@H@@UL@@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Count@?$Base@U?$Op@UL@@H@@UL@@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Twice@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?Twice@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$Then@H@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA?A_P$$QEAHH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  store i32 %a1, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"??$Then@H@?$Base@U?$Op@UL@@X@@UL@@X@@QEAA?A_P$$QEAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

