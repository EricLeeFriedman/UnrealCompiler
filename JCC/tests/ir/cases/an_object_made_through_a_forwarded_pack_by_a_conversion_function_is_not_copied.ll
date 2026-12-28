target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0U@@QEAA@XZ"(ptr %v37)
  %t1 = call ptr @"??$make_at@US@@UE@@@@YAPEAUS@@PEAU0@$$QEAUE@@@Z"(ptr %v37, ptr %m0)
  call void @"??BE@@QEBA?AUS@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %v38)
  %t2 = load i32, ptr %v37, align 4
  %t3 = load i32, ptr %v38, align 4
  %t4 = add nsw i32 %t2, %t3
  call void @"??1U@@QEAA@XZ"(ptr %v37)
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i8 0, ptr %t1, align 1
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0U@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$make_at@US@@UE@@@@YAPEAUS@@PEAU0@$$QEAUE@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v40, align 8
  call void @"??BE@@QEBA?AUS@@XZ"(ptr %t1, ptr sret([4 x i8]) align 4 %t0)
  ret ptr %t0
}

$"??$make_at@US@@UE@@@@YAPEAUS@@PEAU0@$$QEAUE@@@Z" = comdat any

define linkonce_odr dso_local void @"??BE@@QEBA?AUS@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %ret, i32 42)
  ret void
}

$"??BE@@QEBA?AUS@@XZ" = comdat any

define linkonce_odr dso_local void @"??1U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1U@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

