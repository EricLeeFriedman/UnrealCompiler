target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [48 x i8], align 8
  %v53 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$Box@U?$Vec3@N@Im@@@Im@@QEAA@XZ"(ptr %v52)
  %t1 = call ptr @"??0?$Box@H@Im@@QEAA@XZ"(ptr %v53)
  %t2 = call i32 @"?count@?$Box@U?$Vec3@N@Im@@@Im@@QEBAHXZ"(ptr %v52)
  %t3 = load i32, ptr %v53, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0?$Box@U?$Vec3@N@Im@@@Im@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?makeEmpty@?$Box@U?$Vec3@N@Im@@@Im@@QEAAXXZ"(ptr %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Box@U?$Vec3@N@Im@@@Im@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@H@Im@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?makeEmpty@?$Box@H@Im@@QEAAXXZ"(ptr %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@Im@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$Box@U?$Vec3@N@Im@@@Im@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load double, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = fsub double %t2, %t4
  %t6 = fptosi double %t5 to i32
  ret i32 %t6
}

$"?count@?$Box@U?$Vec3@N@Im@@@Im@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?makeEmpty@?$Box@U?$Vec3@N@Im@@@Im@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sitofp i32 1 to double
  store double %t1, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  ret void
}

$"?makeEmpty@?$Box@U?$Vec3@N@Im@@@Im@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?makeEmpty@?$Box@H@Im@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  ret void
}

$"?makeEmpty@?$Box@H@Im@@QEAAXXZ" = comdat any

