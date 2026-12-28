target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??2@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v11 = alloca i64, align 8
  %v12 = alloca ptr, align 8
  store i64 %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$made@UOwner@@@@YAHXZ"()
  %t1 = call i32 @"??$made@UQuiet@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$made@ULists@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$made@UMixed@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$made@UOwner@@@@YAHXZ"() comdat {
L0:
  %v50 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Part@Owner@@QEAA@PEAU1@@Z"(ptr %v50, ptr %v50)
  ret i32 2
}

$"??$made@UOwner@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UQuiet@@@@YAHXZ"() comdat {
L0:
  %v50 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Part@Quiet@@QEAA@PEAU1@@Z"(ptr %v50, ptr %v50)
  ret i32 1
}

$"??$made@UQuiet@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@ULists@@@@YAHXZ"() comdat {
L0:
  %v50 = alloca [56 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 56, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  store ptr null, ptr %v50, align 8
  %t0 = getelementptr inbounds i8, ptr %v50, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 16, i1 false)
  store ptr null, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v50, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v50, i64 48
  store i32 4, ptr %t2, align 4
  ret i32 1
}

$"??$made@ULists@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UMixed@@@@YAHXZ"() comdat {
L0:
  %v50 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  store i32 1, ptr %v50, align 4
  %t0 = getelementptr inbounds i8, ptr %v50, i64 8
  %t1 = call ptr @"??0Part@Owner@@QEAA@PEAU1@@Z"(ptr %t0, ptr null)
  ret i32 2
}

$"??$made@UMixed@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Part@Owner@@QEAA@PEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Part@Owner@@QEAA@PEAU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@Quiet@@QEAA@PEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Part@Quiet@@QEAA@PEAU1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

