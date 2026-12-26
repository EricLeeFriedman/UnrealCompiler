target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  store i32 0, ptr @"?h@@3IA", align 4
  call void @"??$go@UA@@@@YAXXZ"()
  call void @"??$go@UC@@@@YAXXZ"()
  call void @"??$go@UD@@@@YAXXZ"()
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = urem i32 %t0, 100000007
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$go@UA@@@@YAXXZ"() comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %v55 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0L0@@QEAA@XZ"(ptr %v55)
  %t1 = getelementptr inbounds i8, ptr %v55, i64 4
  %t2 = call ptr @"??0N@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 3, ptr %t3, align 4
  %t4 = call ptr @"??0L0@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v55)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  %t6 = getelementptr inbounds i8, ptr %v55, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t6, i64 8, i1 false)
  call void @"??$back@UA@@@@YA?AUA@@U0@@Z"(ptr sret([12 x i8]) align 4 %m1, ptr %m0)
  %t7 = zext i1 false to i32
  call void @"?note@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  call void @"?note@@YAXH@Z"(i32 %t8)
  %t9 = zext i1 true to i32
  call void @"?note@@YAXH@Z"(i32 %t9)
  ret void
}

$"??$go@UA@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@UC@@@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0L0@@QEAA@XZ"(ptr %v55)
  %t1 = getelementptr inbounds i8, ptr %v55, i64 4
  %t2 = call ptr @"??0N@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0L0@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v55)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = getelementptr inbounds i8, ptr %v55, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t4, ptr align 4 %t5, i64 4, i1 false)
  call void @"??$back@UC@@@@YA?AUC@@U0@@Z"(ptr sret([8 x i8]) align 4 %m1, ptr %m0)
  %t6 = zext i1 false to i32
  call void @"?note@@YAXH@Z"(i32 %t6)
  %t7 = zext i1 false to i32
  call void @"?note@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 true to i32
  call void @"?note@@YAXH@Z"(i32 %t8)
  ret void
}

$"??$go@UC@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@UD@@@@YAXXZ"() comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %v55 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0L0@@QEAA@XZ"(ptr %v55)
  %t1 = getelementptr inbounds i8, ptr %v55, i64 4
  %t2 = call ptr @"??0N@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 3, ptr %t3, align 4
  %t4 = call ptr @"??0L0@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v55)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  %t6 = getelementptr inbounds i8, ptr %v55, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t6, i64 8, i1 false)
  call void @"??$back@UD@@@@YA?AUD@@U0@@Z"(ptr sret([12 x i8]) align 4 %m1, ptr %m0)
  %t7 = zext i1 false to i32
  call void @"?note@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  call void @"?note@@YAXH@Z"(i32 %t8)
  %t9 = zext i1 true to i32
  call void @"?note@@YAXH@Z"(i32 %t9)
  ret void
}

$"??$go@UD@@@@YAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0L0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L0@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 110)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L0@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$back@UA@@@@YA?AUA@@U0@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??0L0@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t3, i64 8, i1 false)
  ret void
}

$"??$back@UA@@@@YA?AUA@@U0@@Z" = comdat any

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

define linkonce_odr dso_local void @"??$back@UC@@@@YA?AUC@@U0@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??0L0@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t3, i64 4, i1 false)
  ret void
}

$"??$back@UC@@@@YA?AUC@@U0@@Z" = comdat any

define linkonce_odr dso_local void @"??$back@UD@@@@YA?AUD@@U0@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??0L0@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t3, i64 8, i1 false)
  ret void
}

$"??$back@UD@@@@YA?AUD@@U0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

