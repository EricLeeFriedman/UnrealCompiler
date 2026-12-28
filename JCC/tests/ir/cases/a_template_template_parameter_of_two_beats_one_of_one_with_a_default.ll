target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0?$Vec@HU?$Al@H@@@@QEAA@XZ"(ptr %v43)
  call void @"??$rebind@JUVec@@HU?$Al@H@@U?$Al@J@@@@YA?AU?$Vec@JU?$Al@J@@@@AEBU?$Vec@HU?$Al@H@@@@@Z"(ptr sret([1 x i8]) align 1 %m0, ptr %v43)
  %t1 = call i32 @"?tag@?$Vec@JU?$Al@J@@@@QEBAHXZ"(ptr %m0)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0?$Vec@HU?$Al@H@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Vec@HU?$Al@H@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$rebind@JUVec@@HU?$Al@H@@U?$Al@J@@@@YA?AU?$Vec@JU?$Al@J@@@@AEBU?$Vec@HU?$Al@H@@@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = call ptr @"??0?$Vec@JU?$Al@J@@@@QEAA@AEBU?$Al@J@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"??$rebind@JUVec@@HU?$Al@H@@U?$Al@J@@@@YA?AU?$Vec@JU?$Al@J@@@@AEBU?$Vec@HU?$Al@H@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?tag@?$Vec@JU?$Al@J@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?tag@?$Vec@JU?$Al@J@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@JU?$Al@J@@@@QEAA@AEBU?$Al@J@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Vec@JU?$Al@J@@@@QEAA@AEBU?$Al@J@@@Z" = comdat any

