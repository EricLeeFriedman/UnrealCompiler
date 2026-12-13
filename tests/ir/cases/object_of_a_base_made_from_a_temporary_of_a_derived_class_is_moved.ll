target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUD@@XZ"(ptr sret([16 x i8]) align 8 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0R@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local void @"?f@@YA?AUB@@XZ"(ptr sret([8 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"?make@@YA?AUD@@XZ"(ptr sret([16 x i8]) align 8 %m0)
  %t0 = call ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %m0)
  call void @"??1R@@QEAA@XZ"(ptr %m0)
  ret void
}

define dso_local void @"?g@@YA?AUB@@XZ"(ptr sret([8 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v34 = alloca [8 x i8], align 8
  call void @"?make@@YA?AUD@@XZ"(ptr sret([16 x i8]) align 8 %m0)
  %t0 = call ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %v34, ptr %m0)
  call void @"??1R@@QEAA@XZ"(ptr %m0)
  %t1 = call ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %v34)
  call void @"??1R@@QEAA@XZ"(ptr %v34)
  ret void
}

define dso_local void @"?h@@YAXUB@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  call void @"??1R@@QEAA@XZ"(ptr %a0)
  ret void
}

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  call void @"?f@@YA?AUB@@XZ"(ptr sret([8 x i8]) align 8 %v38)
  call void @"?g@@YA?AUB@@XZ"(ptr sret([8 x i8]) align 8 %v39)
  call void @"?make@@YA?AUD@@XZ"(ptr sret([16 x i8]) align 8 %m1)
  %t0 = call ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %m1)
  call void @"?h@@YAXUB@@@Z"(ptr %m0)
  call void @"??1R@@QEAA@XZ"(ptr %m1)
  call void @"?make@@YA?AUD@@XZ"(ptr sret([16 x i8]) align 8 %m2)
  %t1 = call ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %v40, ptr %m2)
  call void @"??1R@@QEAA@XZ"(ptr %m2)
  call void @"??1R@@QEAA@XZ"(ptr %v40)
  call void @"??1R@@QEAA@XZ"(ptr %v39)
  call void @"??1R@@QEAA@XZ"(ptr %v38)
  ret i32 0
}

define dso_local void @"?makec@@YA?AUDC@@XZ"(ptr sret([24 x i8]) align 8 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local void @"?fc@@YA?AUC@@XZ"(ptr sret([16 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [24 x i8], align 8
  call void @"?makec@@YA?AUDC@@XZ"(ptr sret([24 x i8]) align 8 %m0)
  %t0 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %m0)
  call void @"??1R@@QEAA@XZ"(ptr %m0)
  ret void
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %v54 = alloca [16 x i8], align 8
  %v55 = alloca [16 x i8], align 8
  %v56 = alloca [8 x i8], align 8
  call void @"?fc@@YA?AUC@@XZ"(ptr sret([16 x i8]) align 8 %v54)
  %t0 = call ptr @"??0R@@QEAA@XZ"(ptr %v55)
  %t1 = call ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %v56, ptr %v55)
  %t2 = getelementptr inbounds i8, ptr %v54, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t3, 1
  call void @"??1R@@QEAA@XZ"(ptr %v56)
  call void @"??1R@@QEAA@XZ"(ptr %v55)
  call void @"??1R@@QEAA@XZ"(ptr %v54)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run1@@YAHXZ"()
  %t1 = call i32 @"?run2@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v17, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0R@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1R@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0R@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v46, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0R@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

