target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"fill_bytes"(ptr %a0, i32 %a1, i64 %a2) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i64, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i64, align 8
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  store i64 %a2, ptr %v22, align 8
  %t0 = load ptr, ptr %v20, align 8
  store ptr %t0, ptr %v24, align 8
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v25, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %v25, align 8
  %t3 = load i64, ptr %v22, align 8
  %t4 = icmp ult i64 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v21, align 4
  %t6 = trunc i32 %t5 to i8
  %t7 = load ptr, ptr %v24, align 8
  %t8 = load i64, ptr %v25, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  store i8 %t6, ptr %t9, align 1
  br label %L3
L3:
  %t10 = load i64, ptr %v25, align 8
  %t11 = add i64 %t10, 1
  store i64 %t11, ptr %v25, align 8
  br label %L1
L4:
  %t12 = load ptr, ptr %v20, align 8
  ret ptr %t12
}

define dso_local i32 @"?through_using@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v29, i8 0, i64 4, i1 false)
  %t0 = sext i32 3 to i64
  %t1 = call ptr @"fill_bytes"(ptr %v29, i32 7, i64 %t0)
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %v29, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i32 2 to i64
  %t6 = getelementptr inbounds i8, ptr %v29, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = zext i8 %t4 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = sext i32 3 to i64
  %t13 = getelementptr inbounds i8, ptr %v29, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = zext i8 %t14 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define dso_local i32 @"?view@@YAHPEAX_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca i64, align 8
  store ptr %a0, ptr %v30, align 8
  store i64 %a1, ptr %v31, align 8
  ret i32 1
}

define dso_local i32 @"?view@@YAHPEBX_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i64, align 8
  store ptr %a0, ptr %v33, align 8
  store i64 %a1, ptr %v34, align 8
  ret i32 2
}

define dso_local i32 @"?pick_void@@YAHXZ"() {
L0:
  %v37 = alloca i8, align 1
  %v38 = alloca i8, align 1
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v37, align 1
  %t1 = trunc i32 2 to i8
  store i8 %t1, ptr %v38, align 1
  %t2 = sext i32 1 to i64
  %t3 = call i32 @"?view@@YAHPEAX_K@Z"(ptr %v37, i64 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i32 1 to i64
  %t6 = call i32 @"?view@@YAHPEBX_K@Z"(ptr %v38, i64 %t5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?written_list@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [3 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %m1, align 1
  %t1 = getelementptr inbounds i8, ptr %m1, i64 1
  %t2 = trunc i32 2 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %m1, i64 2
  %t4 = trunc i32 3 to i8
  store i8 %t4, ptr %t3, align 1
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 3
  store ptr %t6, ptr %t5, align 8
  %t7 = call i32 @"??$count_of@E@@YAHV?$initializer_list@E@std@@@Z"(ptr %m0)
  store i32 5, ptr %m3, align 4
  store ptr %m3, ptr %m2, align 8
  %t8 = getelementptr inbounds i8, ptr %m2, i64 8
  %t9 = getelementptr inbounds i8, ptr %m3, i64 4
  store ptr %t9, ptr %t8, align 8
  %t10 = call i32 @"??$count_of@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m2)
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?through_using@@YAHXZ"()
  %t1 = call i32 @"?pick_void@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?written_list@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 7
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$count_of@E@@YAHV?$initializer_list@E@std@@@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store i32 0, ptr %v48, align 4
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call ptr @"?begin@?$initializer_list@E@std@@QEBAPEBEXZ"(ptr %t0)
  store ptr %t1, ptr %v49, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load ptr, ptr %v45, align 8
  %t4 = call ptr @"?begin@?$initializer_list@E@std@@QEBAPEBEXZ"(ptr %t3)
  %t5 = load ptr, ptr %v45, align 8
  %t6 = call i64 @"?size@?$initializer_list@E@std@@QEBA_KXZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = icmp ne ptr %t2, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v49, align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = zext i8 %t10 to i32
  %t12 = load i32, ptr %v48, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v48, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %v49, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  store ptr %t15, ptr %v49, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v48, align 4
  %t17 = trunc i64 1 to i32
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

$"??$count_of@E@@YAHV?$initializer_list@E@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_of@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store i32 0, ptr %v48, align 4
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t0)
  store ptr %t1, ptr %v49, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load ptr, ptr %v45, align 8
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  %t5 = load ptr, ptr %v45, align 8
  %t6 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t5)
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = icmp ne ptr %t2, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %v49, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v48, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v48, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %v49, align 8
  %t15 = mul i64 1, 4
  %t16 = getelementptr inbounds i8, ptr %t14, i64 %t15
  store ptr %t16, ptr %v49, align 8
  br label %L1
L4:
  %t17 = load i32, ptr %v48, align 4
  %t18 = trunc i64 4 to i32
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

$"??$count_of@H@@YAHV?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@E@std@@QEBAPEBEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@E@std@@QEBAPEBEXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@E@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  ret i64 %t7
}

$"?size@?$initializer_list@E@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

