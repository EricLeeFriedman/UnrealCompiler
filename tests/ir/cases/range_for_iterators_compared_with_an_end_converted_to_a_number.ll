target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUIt@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = call ptr @"??0It@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store i32 0, ptr %v32, align 4
  call void @"?make@@YA?AUIt@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 4)
  %t0 = call ptr @"?begin@It@@QEAA$$QEAU1@XZ"(ptr %m0)
  %t1 = call ptr @"??0It@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %t0)
  call void @"?end@It@@QEBA?AU1@XZ"(ptr %m0, ptr sret([8 x i8]) align 4 %m2)
  br label %L1
L1:
  %t2 = call i32 @"??BIt@@QEBAHXZ"(ptr %m2)
  store i32 %t2, ptr %m3, align 4
  %t3 = call zeroext i1 @"??9It@@QEBA_NAEBH@Z"(ptr %m1, ptr %m3)
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = call i32 @"??DIt@@QEBAHXZ"(ptr %m1)
  store i32 %t4, ptr %v33, align 4
  %t5 = load i32, ptr %v33, align 4
  %t6 = load i32, ptr %v32, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v32, align 4
  br label %L3
L3:
  %t8 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  %t9 = load i32, ptr %v32, align 4
  ret i32 %t9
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

define linkonce_odr dso_local ptr @"??0It@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0It@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@It@@QEAA$$QEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@It@@QEAA$$QEAU1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@It@@QEBA?AU1@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 7
  %t1 = call ptr @"??0It@@QEAA@H@Z"(ptr %v28, i32 %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v28, align 4
  store i32 %t5, ptr %ret, align 4
  %t6 = getelementptr inbounds i8, ptr %ret, i64 4
  %t7 = getelementptr inbounds i8, ptr %v28, i64 4
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  ret void
}

$"?end@It@@QEBA?AU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??BIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@@QEBA_NAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v23, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t2, %t4
  ret i1 %t5
}

$"??9It@@QEBA_NAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??DIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

$"??DIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

