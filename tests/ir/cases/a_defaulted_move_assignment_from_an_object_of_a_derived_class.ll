target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?make@@YA?AUClassPath@@H@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = load i32, ptr %v46, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0ObjectPath@@QEAA@HH@Z"(ptr %ret, i32 %t0, i32 %t2)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v49 = alloca i32, align 4
  %v50 = alloca [16 x i8], align 8
  store i32 0, ptr %v49, align 4
  %t0 = call ptr @"??0Str@@QEAA@XZ"(ptr %v50)
  %t1 = getelementptr inbounds i8, ptr %v50, i64 8
  %t2 = call ptr @"??0Str@@QEAA@XZ"(ptr %t1)
  call void @"?make@@YA?AUClassPath@@H@Z"(ptr sret([16 x i8]) align 8 %m0, i32 4)
  %t3 = call ptr @"??4Str@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v50, ptr %m0)
  %t4 = getelementptr inbounds i8, ptr %v50, i64 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = call ptr @"??4Str@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t7)
  call void @"??1Str@@QEAA@XZ"(ptr %m0)
  %t8 = load ptr, ptr %v50, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = getelementptr inbounds i8, ptr %v50, i64 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr @"?live@@3HA", align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t14, %t16
  store i32 %t17, ptr %v49, align 4
  %t18 = getelementptr inbounds i8, ptr %v50, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t18)
  call void @"??1Str@@QEAA@XZ"(ptr %v50)
  %t19 = load i32, ptr %v49, align 4
  %t20 = load i32, ptr @"?live@@3HA", align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0ObjectPath@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  %t3 = call ptr @"??0Str@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load i32, ptr %v33, align 4
  %t6 = call ptr @"??0Str@@QEAA@H@Z"(ptr %t4, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0ObjectPath@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Str@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L5, label %L6
L5:
  call void @"??3@YAXPEAX_K@Z"(ptr %t7, i64 4)
  br label %L6
L6:
  %t9 = load i32, ptr @"?live@@3HA", align 4
  %t10 = add nsw i32 %t9, -1
  store i32 %t10, ptr @"?live@@3HA", align 4
  br label %L4
L4:
  %t11 = load ptr, ptr %v24, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  store ptr %t12, ptr %t13, align 8
  %t14 = load ptr, ptr %v24, align 8
  store ptr null, ptr %t14, align 8
  br label %L2
L2:
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??4Str@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L4, label %L5
L4:
  call void @"??3@YAXPEAX_K@Z"(ptr %t4, i64 4)
  br label %L5
L5:
  %t6 = load i32, ptr @"?live@@3HA", align 4
  %t7 = add nsw i32 %t6, -1
  store i32 %t7, ptr @"?live@@3HA", align 4
  br label %L3
L3:
  br label %L1
L1:
  %t8 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t3 = load i32, ptr %v16, align 4
  store i32 %t3, ptr %t2, align 4
  store ptr %t2, ptr %t1, align 8
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Str@@QEAA@H@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

