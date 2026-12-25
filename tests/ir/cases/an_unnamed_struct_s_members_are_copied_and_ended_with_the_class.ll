target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@n0@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?lg@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?g@n0@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v13, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?g@n0@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca i32, align 4
  store i32 7, ptr %v51, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v51, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v51, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v51, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v51, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v51, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v51, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v51, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v51, align 4
  %t12 = load i32, ptr %v51, align 4
  %t13 = and i32 %t12, 2147483647
  ret i32 %t13
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v38 = alloca [12 x i8], align 4
  %v39 = alloca [12 x i8], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %v38)
  %t1 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = call ptr @"??0L@n0@@QEAA@AEBU01@@Z"(ptr %v39, ptr %v38)
  %t4 = getelementptr inbounds i8, ptr %v39, i64 4
  %t5 = getelementptr inbounds i8, ptr %v38, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr %v39, i64 8
  %t8 = getelementptr inbounds i8, ptr %v38, i64 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  %t10 = call ptr @"??4L@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %v39, ptr %v38)
  %t11 = getelementptr inbounds i8, ptr %v39, i64 4
  %t12 = getelementptr inbounds i8, ptr %v38, i64 4
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %t11, align 4
  %t14 = getelementptr inbounds i8, ptr %v39, i64 8
  %t15 = getelementptr inbounds i8, ptr %v38, i64 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  call void @"??1L@n0@@QEAA@XZ"(ptr %v39)
  call void @"??1L@n0@@QEAA@XZ"(ptr %v38)
  %t17 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t17
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v48, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v41 = alloca [2 x [8 x i8]], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0B@n0@@QEAA@XZ"(ptr %v41)
  %t1 = getelementptr inbounds i8, ptr %v41, i64 8
  %t2 = call ptr @"??0B@n0@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v41, i64 8
  call void @"??1B@n0@@QEAA@XZ"(ptr %t3)
  call void @"??1B@n0@@QEAA@XZ"(ptr %v41)
  %t4 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  ret i32 1
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v43 = alloca [12 x i8], align 4
  %v44 = alloca [12 x i8], align 4
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %v43)
  %t1 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v43, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = call ptr @"??0L@n0@@QEAA@AEBU01@@Z"(ptr %v44, ptr %v43)
  %t4 = getelementptr inbounds i8, ptr %v44, i64 4
  %t5 = getelementptr inbounds i8, ptr %v43, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr %v44, i64 8
  %t8 = getelementptr inbounds i8, ptr %v43, i64 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  %t10 = call i32 @"lambda.0"(ptr %v44)
  call void @"??1L@n0@@QEAA@XZ"(ptr %v44)
  call void @"??1L@n0@@QEAA@XZ"(ptr %v43)
  %t11 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t11
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  store i32 0, ptr @"?g@n0@@3HA", align 4
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 12
  %t2 = add i64 %t1, 8
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  store i64 %t0, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t5 = load i64, ptr %m0, align 8
  %t6 = icmp ult i64 %t5, %t0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = getelementptr inbounds [12 x i8], ptr %t4, i64 %t5
  %t8 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 1, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 0, ptr %t10, align 4
  %t11 = add i64 %t5, 1
  store i64 %t11, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t4, ptr %v46, align 8
  %t12 = load ptr, ptr %v46, align 8
  %t13 = icmp ne ptr %t12, null
  br i1 %t13, label %L4, label %L5
L4:
  %t14 = getelementptr inbounds i8, ptr %t12, i64 -8
  %t15 = load i64, ptr %t14, align 8
  store i64 %t15, ptr %m1, align 8
  br label %L6
L6:
  %t16 = load i64, ptr %m1, align 8
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %L7, label %L8
L7:
  %t18 = sub i64 %t16, 1
  store i64 %t18, ptr %m1, align 8
  %t19 = getelementptr inbounds [12 x i8], ptr %t12, i64 %t18
  call void @"??1L@n0@@QEAA@XZ"(ptr %t19)
  br label %L6
L8:
  %t20 = mul i64 %t15, 12
  %t21 = add i64 %t20, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t14, i64 %t21)
  br label %L5
L5:
  %t22 = load i32, ptr @"?g@n0@@3HA", align 4
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0L@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?lg@n0@@YAXH@Z"(i32 2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0L@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4L@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  call void @"?lg@n0@@YAXH@Z"(i32 3)
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??4L@n0@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local void @"??1L@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?lg@n0@@YAXH@Z"(i32 4)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?lg@n0@@YAXH@Z"(i32 5)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??1L@n0@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1B@n0@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

