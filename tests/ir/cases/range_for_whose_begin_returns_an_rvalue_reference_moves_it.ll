target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUIt@@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  %v34 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0It@@QEAA@XZ"(ptr %v34)
  %t1 = load i32, ptr %v34, align 4
  store i32 %t1, ptr %ret, align 4
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %v34, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 0, ptr %v36, align 4
  call void @"?make@@YA?AUIt@@XZ"(ptr sret([8 x i8]) align 4 %m0)
  %t0 = call ptr @"?begin@It@@QEAA$$QEAU1@XZ"(ptr %m0)
  %t1 = call ptr @"??0It@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %t0, i32 1)
  call void @"?end@It@@QEBA?AU1@XZ"(ptr %m0, ptr sret([8 x i8]) align 4 %m2)
  br label %L1
L1:
  %t2 = call zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %m1, ptr %m2)
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = call i32 @"??DIt@@QEBAHXZ"(ptr %m1)
  store i32 %t3, ptr %v37, align 4
  %t4 = load i32, ptr %v37, align 4
  %t5 = load i32, ptr %v36, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v36, align 4
  br label %L3
L3:
  %t7 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  %t8 = load i32, ptr %v36, align 4
  %t9 = icmp eq i32 %t8, 3
  br i1 %t9, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t10 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0It@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  ret ptr %this
}

$"??0It@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0It@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0It@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@It@@QEAA$$QEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$MoveTemp@UIt@@@@YA$$QEAUIt@@AEAU0@@Z"(ptr %t0)
  ret ptr %t1
}

$"?begin@It@@QEAA$$QEAU1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@It@@QEBA?AU1@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0It@@QEAA@XZ"(ptr %v32)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v32, align 4
  %t4 = load i32, ptr %v32, align 4
  store i32 %t4, ptr %ret, align 4
  %t5 = getelementptr inbounds i8, ptr %ret, i64 4
  %t6 = getelementptr inbounds i8, ptr %v32, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  ret void
}

$"?end@It@@QEBA?AU1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t1, %t3
  ret i1 %t4
}

$"??9It@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??DIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??DIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$MoveTemp@UIt@@@@YA$$QEAUIt@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$MoveTemp@UIt@@@@YA$$QEAUIt@@AEAU0@@Z" = comdat any

