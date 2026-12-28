target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 3, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 4, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 1, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 0, ptr %v40, align 4
  call void @"??$setc@UX@@@R@@QEAAXPEBUX@@@Z"(ptr %v40, ptr %v37)
  call void @"??$setc@UX@@U1@@R@@QEAAXPEBUX@@0@Z"(ptr %v40, ptr %v37, ptr %v38)
  call void @"??$setp@UX@@@R@@QEAAXPEBUX@@@Z"(ptr %v40, ptr %v37)
  call void @"??$setc@UX@@@R@@QEAAXPEBUX@@@Z"(ptr %v40, ptr %v39)
  %t0 = call i32 @"??$one@UX@@@@YAHPEBUX@@@Z"(ptr %v37)
  %t1 = call i32 @"??$many@UX@@U1@@@YAHPEBUX@@0@Z"(ptr %v37, ptr %v38)
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v40, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$setc@UX@@@R@@QEAAXPEBUX@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call i32 @"?v0@X@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$setc@UX@@@R@@QEAAXPEBUX@@@Z" = comdat any

define linkonce_odr dso_local void @"??$setc@UX@@U1@@R@@QEAAXPEBUX@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call i32 @"?v0@X@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v43, align 8
  %t6 = call i32 @"?v0@X@@QEBAHXZ"(ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t6
  store i32 %t9, ptr %t7, align 4
  ret void
}

$"??$setc@UX@@U1@@R@@QEAAXPEBUX@@0@Z" = comdat any

define linkonce_odr dso_local void @"??$setp@UX@@@R@@QEAAXPEBUX@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"??$setp@UX@@@R@@QEAAXPEBUX@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$one@UX@@@@YAHPEBUX@@@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$one@UX@@@@YAHPEBUX@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$many@UX@@U1@@@YAHPEBUX@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$many@UX@@U1@@@YAHPEBUX@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?v0@X@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?v0@X@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

