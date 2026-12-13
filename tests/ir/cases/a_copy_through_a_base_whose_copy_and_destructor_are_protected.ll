target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v57 = alloca [24 x i8], align 8
  %v58 = alloca [32 x i8], align 8
  %t0 = call ptr @"??0Args@@QEAA@XZ"(ptr %v57)
  store i32 3, ptr %m0, align 4
  %t1 = call ptr @"??$?0HUArgs@@@?$Tup@HUArgs@@@@QEAA@AEBHAEBUArgs@@@Z"(ptr %v58, ptr %m0, ptr %v57)
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = getelementptr inbounds i8, ptr %v58, i64 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t3, %t8
  %t10 = getelementptr inbounds i8, ptr %v58, i64 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 16
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i32, ptr %v58, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t13, %t15
  %t17 = getelementptr inbounds i8, ptr %v58, i64 8
  %t18 = call i32 @"?Live@?$SFT@UArgs@@@@QEBAHXZ"(ptr %t17)
  %t19 = add nsw i32 %t16, %t18
  %t20 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @"??1?$SFT@UArgs@@@@IEAA@XZ"(ptr %t20)
  call void @"??1?$SFT@UArgs@@@@IEAA@XZ"(ptr %v57)
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0Args@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$SFT@UArgs@@@@IEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = call ptr @"??0Attr@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 5, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Args@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0HUArgs@@@?$Tup@HUArgs@@@@QEAA@AEBHAEBUArgs@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v53, align 8
  %t6 = call ptr @"??0?$SFT@UArgs@@@@IEAA@AEBV0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t4, i64 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 8
  %t9 = call ptr @"??0Attr@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t4, i64 16
  %t11 = getelementptr inbounds i8, ptr %t5, i64 16
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??$?0HUArgs@@@?$Tup@HUArgs@@@@QEAA@AEBHAEBUArgs@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Live@?$SFT@UArgs@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"?Live@?$SFT@UArgs@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1?$SFT@UArgs@@@@IEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$SFT@UArgs@@@@IEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$SFT@UArgs@@@@IEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$SFT@UArgs@@@@IEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Attr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Inner@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Attr@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$SFT@UArgs@@@@IEAA@AEBV0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$SFT@UArgs@@@@IEAA@AEBV0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Attr@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Inner@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v34, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t3, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Attr@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Inner@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Inner@@QEAA@XZ" = comdat any

