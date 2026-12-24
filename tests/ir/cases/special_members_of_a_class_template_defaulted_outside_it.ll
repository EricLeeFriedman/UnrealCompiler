target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$AT@H@@QEAA@XZ"(ptr %v50)
  store i32 3, ptr %v50, align 4
  %t1 = call ptr @"??0?$AT@H@@QEAA@AEBU0@@Z"(ptr %v51, ptr %v50)
  %t2 = call ptr @"??0?$AT@H@@QEAA@$$QEAU0@@Z"(ptr %v52, ptr %v51)
  %t3 = call ptr @"??4?$AT@H@@QEAAAEAU0@AEBU0@@Z"(ptr %v50, ptr %v52)
  %t4 = load i32, ptr %v50, align 4
  %t5 = getelementptr inbounds i8, ptr %v50, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  call void @"??1?$AT@H@@QEAA@XZ"(ptr %v52)
  call void @"??1?$AT@H@@QEAA@XZ"(ptr %v51)
  call void @"??1?$AT@H@@QEAA@XZ"(ptr %v50)
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$AT@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0S@@QEAA@XZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$AT@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$AT@H@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0?$AT@H@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$AT@H@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0?$AT@H@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$AT@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t0, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  ret ptr %t1
}

$"??4?$AT@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$AT@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$AT@H@@QEAA@XZ" = comdat any

define weak_odr dso_local ptr @"??0?$AT@D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0S@@QEAA@XZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$AT@D@@QEAA@XZ" = comdat any

define weak_odr dso_local ptr @"??0?$AT@D@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0?$AT@D@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local ptr @"??0?$AT@D@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0?$AT@D@@QEAA@$$QEAU0@@Z" = comdat any

define weak_odr dso_local void @"??1?$AT@D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$AT@D@@QEAA@XZ" = comdat any

define weak_odr dso_local ptr @"??4?$AT@D@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t0, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  ret ptr %t1
}

$"??4?$AT@D@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@@QEAA@$$QEAU0@@Z" = comdat any

