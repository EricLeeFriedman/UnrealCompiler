target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 4
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %v59 = alloca ptr, align 8
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 30)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %t1, i32 31)
  store ptr %m0, ptr %v56, align 8
  %t2 = getelementptr inbounds i8, ptr %v56, i64 8
  store i64 2, ptr %t2, align 8
  %t3 = call i64 @"?size@?$initializer_list@UT@@@std@@QEBA_KXZ"(ptr %v56)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 100, %t4
  call void @"?put@@YAXH@Z"(i32 %t5)
  %t6 = call ptr @"?begin@?$initializer_list@UT@@@std@@QEBAPEBUT@@XZ"(ptr %v56)
  store ptr %t6, ptr %m1, align 8
  %t7 = call ptr @"?end@?$initializer_list@UT@@@std@@QEBAPEBUT@@XZ"(ptr %v56)
  store ptr %t7, ptr %m2, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m1, align 8
  %t9 = load ptr, ptr %m2, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m1, align 8
  store ptr %t11, ptr %v57, align 8
  %t12 = load ptr, ptr %v57, align 8
  %t13 = load i32, ptr %t12, align 4
  call void @"?put@@YAXH@Z"(i32 %t13)
  br label %L3
L3:
  %t14 = load ptr, ptr %m1, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store ptr %t15, ptr %m1, align 8
  br label %L1
L4:
  call void @"??1T@@QEAA@XZ"(ptr %t1)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  %t16 = call ptr @"??0T@@QEAA@H@Z"(ptr %m4, i32 20)
  %t17 = getelementptr inbounds i8, ptr %m4, i64 4
  %t18 = call ptr @"??0T@@QEAA@H@Z"(ptr %t17, i32 21)
  store ptr %m4, ptr %m3, align 8
  %t19 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 2, ptr %t19, align 8
  %t20 = call i32 @"?sum@@YAHV?$initializer_list@UT@@@std@@@Z"(ptr %m3)
  call void @"?put@@YAXH@Z"(i32 %t20)
  %t21 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t21)
  call void @"??1T@@QEAA@XZ"(ptr %m4)
  call void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %m6, i32 40)
  %t22 = load i32, ptr %m6, align 4
  store i32 %t22, ptr %m5, align 4
  %t23 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %m7, i32 41)
  %t24 = load i32, ptr %m7, align 4
  store i32 %t24, ptr %t23, align 4
  call void @"??1T@@QEAA@XZ"(ptr %m7)
  call void @"??1T@@QEAA@XZ"(ptr %m6)
  store ptr %m5, ptr %m8, align 8
  %t25 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr %t25, ptr %m9, align 8
  br label %L5
L5:
  %t26 = load ptr, ptr %m8, align 8
  %t27 = load ptr, ptr %m9, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L6, label %L8
L6:
  %t29 = load ptr, ptr %m8, align 8
  %t30 = load i32, ptr %t29, align 4
  store i32 %t30, ptr %v58, align 4
  %t31 = load i32, ptr %v58, align 4
  call void @"?put@@YAXH@Z"(i32 %t31)
  br label %L7
L7:
  %t32 = load ptr, ptr %m8, align 8
  %t33 = getelementptr inbounds i8, ptr %t32, i64 4
  store ptr %t33, ptr %m8, align 8
  br label %L5
L8:
  %t34 = call ptr @"??0T@@QEAA@H@Z"(ptr %m10, i32 50)
  %t35 = getelementptr inbounds i8, ptr %m10, i64 4
  %t36 = call ptr @"??0T@@QEAA@H@Z"(ptr %t35, i32 51)
  store ptr %m10, ptr %m11, align 8
  %t37 = getelementptr inbounds i8, ptr %m10, i64 8
  store ptr %t37, ptr %m12, align 8
  br label %L9
L9:
  %t38 = load ptr, ptr %m11, align 8
  %t39 = load ptr, ptr %m12, align 8
  %t40 = icmp ne ptr %t38, %t39
  br i1 %t40, label %L10, label %L12
L10:
  %t41 = load ptr, ptr %m11, align 8
  store ptr %t41, ptr %v59, align 8
  %t42 = load ptr, ptr %v59, align 8
  %t43 = load i32, ptr %t42, align 4
  call void @"?put@@YAXH@Z"(i32 %t43)
  br label %L11
L11:
  %t44 = load ptr, ptr %m11, align 8
  %t45 = getelementptr inbounds i8, ptr %t44, i64 4
  store ptr %t45, ptr %m11, align 8
  br label %L9
L12:
  call void @"??1T@@QEAA@XZ"(ptr %t35)
  call void @"??1T@@QEAA@XZ"(ptr %m10)
  call void @"?put@@YAXH@Z"(i32 999)
  %t46 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t46
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v35, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v35, align 4
  call void @"?put@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@H@Z" = comdat any

define internal void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UT@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UT@@@std@@QEBA_KXZ" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v27, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UT@@@std@@QEBAPEBUT@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UT@@@std@@QEBAPEBUT@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UT@@@std@@QEBAPEBUT@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@UT@@@std@@QEBAPEBUT@@XZ" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  call void @"?put@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define internal i32 @"?sum@@YAHV?$initializer_list@UT@@@std@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v51 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  store i32 0, ptr %v53, align 4
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call ptr @"?begin@?$initializer_list@UT@@@std@@QEBAPEBUT@@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@UT@@@std@@QEBAPEBUT@@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v54, align 8
  %t7 = load ptr, ptr %v54, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v53, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v53, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store ptr %t12, ptr %m0, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v53, align 4
  ret i32 %t13
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 0, ptr %v30, align 4
  store i32 0, ptr %v31, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v30, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v31, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v30, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v31, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v31, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v30, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

