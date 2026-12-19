target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %t0 = call ptr @"??0X@@QEAA@XZ"(ptr %v29)
  call void @"??BX@@QEAA?AUB@@XZ"(ptr %v29, ptr sret([8 x i8]) align 4 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store ptr %t1, ptr %v30, align 8
  call void @"??BX@@QEAA?AUB@@XZ"(ptr %v29, ptr sret([8 x i8]) align 4 %m1)
  store ptr %m1, ptr %v31, align 8
  %t2 = load i32, ptr %v29, align 4
  %t3 = icmp ne i32 %t2, 2
  br i1 %t3, label %L1, label %L2
L1:
  ret i32 0
L2:
  %t4 = load ptr, ptr %v30, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v31, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = sub nsw i32 %t8, 4
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??BX@@QEAA?AUB@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"??0B@@QEAA@XZ"(ptr %ret)
  ret void
}

$"??BX@@QEAA?AUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??0A@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 6, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

