target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca i32, align 4
  store i32 0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"??$assigned@U?$A@UTA@@@@@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v63, align 4
  %t4 = load i32, ptr %v63, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"??$assigned@U?$B@UTA@@@@@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v63, align 4
  %t8 = load i32, ptr %v63, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"??$assigned@U?$C@UTA@@@@@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v63, align 4
  %t12 = load i32, ptr %v63, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"??$assigned@U?$E@UTA@@@@@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v63, align 4
  %t16 = load i32, ptr %v63, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"??$assigned@U?$G@UTA@@@@@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v63, align 4
  %t20 = load i32, ptr %v63, align 4
  %t21 = urem i32 %t20, 1000000
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$assigned@U?$A@UTA@@@@@@YAHXZ"() comdat {
L0:
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TA@@QEAA@XZ"(ptr %v57)
  %t1 = call ptr @"??0TA@@QEAA@XZ"(ptr %v58)
  %t2 = call ptr @"??0TA@@QEAA@XZ"(ptr %v59)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %v57, i64 4, i1 false)
  %t3 = call ptr @"??0TA@@QEAA@XZ"(ptr %v60)
  %t4 = call ptr @"??$?4UTA@@@TA@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v60, ptr %v57)
  %t5 = call ptr @"??0TA@@QEAA@XZ"(ptr %v61)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v61, ptr align 4 %v58, i64 4, i1 false)
  %t6 = call i32 @"??$sum@U?$A@UTA@@@@@@YAHAEBU?$A@UTA@@@@@Z"(ptr %v59)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = call i32 @"??$sum@U?$A@UTA@@@@@@YAHAEBU?$A@UTA@@@@@Z"(ptr %v60)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$sum@U?$A@UTA@@@@@@YAHAEBU?$A@UTA@@@@@Z"(ptr %v61)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$assigned@U?$A@UTA@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@U?$B@UTA@@@@@@YAHXZ"() comdat {
L0:
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TA@@QEAA@XZ"(ptr %v57)
  %t1 = call ptr @"??0TA@@QEAA@XZ"(ptr %v58)
  %t2 = call ptr @"??0TA@@QEAA@XZ"(ptr %v59)
  %t3 = call ptr @"??$?4AEAUTA@@@TA@@QEAAAEAU0@AEAU0@@Z"(ptr %v59, ptr %v57)
  %t4 = call ptr @"??0TA@@QEAA@XZ"(ptr %v60)
  %t5 = call ptr @"??$?4UTA@@@TA@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v60, ptr %v57)
  %t6 = call ptr @"??0TA@@QEAA@XZ"(ptr %v61)
  %t7 = call ptr @"??$?4AEAUTA@@@TA@@QEAAAEAU0@AEAU0@@Z"(ptr %v61, ptr %v58)
  %t8 = call i32 @"??$sum@U?$B@UTA@@@@@@YAHAEBU?$B@UTA@@@@@Z"(ptr %v59)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = call i32 @"??$sum@U?$B@UTA@@@@@@YAHAEBU?$B@UTA@@@@@Z"(ptr %v60)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$sum@U?$B@UTA@@@@@@YAHAEBU?$B@UTA@@@@@Z"(ptr %v61)
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

$"??$assigned@U?$B@UTA@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@U?$C@UTA@@@@@@YAHXZ"() comdat {
L0:
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca [8 x i8], align 4
  %v60 = alloca [8 x i8], align 4
  %v61 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0TA@@QEAA@XZ"(ptr %v57)
  %t1 = getelementptr inbounds i8, ptr %v57, i64 4
  %t2 = call ptr @"??0TA@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0TA@@QEAA@XZ"(ptr %v58)
  %t4 = getelementptr inbounds i8, ptr %v58, i64 4
  %t5 = call ptr @"??0TA@@QEAA@XZ"(ptr %t4)
  %t6 = call ptr @"??0TA@@QEAA@XZ"(ptr %v59)
  %t7 = getelementptr inbounds i8, ptr %v59, i64 4
  %t8 = call ptr @"??0TA@@QEAA@XZ"(ptr %t7)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %v57, i64 8, i1 false)
  %t9 = call ptr @"??0TA@@QEAA@XZ"(ptr %v60)
  %t10 = getelementptr inbounds i8, ptr %v60, i64 4
  %t11 = call ptr @"??0TA@@QEAA@XZ"(ptr %t10)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v60, ptr align 4 %v57, i64 8, i1 false)
  %t12 = call ptr @"??0TA@@QEAA@XZ"(ptr %v61)
  %t13 = getelementptr inbounds i8, ptr %v61, i64 4
  %t14 = call ptr @"??0TA@@QEAA@XZ"(ptr %t13)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v61, ptr align 4 %v58, i64 8, i1 false)
  %t15 = call i32 @"??$sum@U?$C@UTA@@@@@@YAHAEBU?$C@UTA@@@@@Z"(ptr %v59)
  %t16 = mul nsw i32 %t15, 10000
  %t17 = call i32 @"??$sum@U?$C@UTA@@@@@@YAHAEBU?$C@UTA@@@@@Z"(ptr %v60)
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"??$sum@U?$C@UTA@@@@@@YAHAEBU?$C@UTA@@@@@Z"(ptr %v61)
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
}

$"??$assigned@U?$C@UTA@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@U?$E@UTA@@@@@@YAHXZ"() comdat {
L0:
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TA@@QEAA@XZ"(ptr %v57)
  %t1 = call ptr @"??0TA@@QEAA@XZ"(ptr %v58)
  %t2 = call ptr @"??0TA@@QEAA@XZ"(ptr %v59)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %v57, i64 4, i1 false)
  %t3 = call ptr @"??0TA@@QEAA@XZ"(ptr %v60)
  %t4 = call ptr @"??$?4UTA@@@TA@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v60, ptr %v57)
  %t5 = call ptr @"??0TA@@QEAA@XZ"(ptr %v61)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v61, ptr align 4 %v58, i64 4, i1 false)
  %t6 = call i32 @"??$sum@U?$E@UTA@@@@@@YAHAEBU?$E@UTA@@@@@Z"(ptr %v59)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = call i32 @"??$sum@U?$E@UTA@@@@@@YAHAEBU?$E@UTA@@@@@Z"(ptr %v60)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$sum@U?$E@UTA@@@@@@YAHAEBU?$E@UTA@@@@@Z"(ptr %v61)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$assigned@U?$E@UTA@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@U?$G@UTA@@@@@@YAHXZ"() comdat {
L0:
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0TA@@QEAA@XZ"(ptr %v57)
  %t1 = call ptr @"??0TA@@QEAA@XZ"(ptr %v58)
  %t2 = call ptr @"??0TA@@QEAA@XZ"(ptr %v59)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %v57, i64 4, i1 false)
  %t3 = call ptr @"??0TA@@QEAA@XZ"(ptr %v60)
  %t4 = call ptr @"??$?4UTA@@@TA@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v60, ptr %v57)
  %t5 = call ptr @"??0TA@@QEAA@XZ"(ptr %v61)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v61, ptr align 4 %v58, i64 4, i1 false)
  %t6 = call i32 @"??$sum@U?$G@UTA@@@@@@YAHAEBU?$G@UTA@@@@@Z"(ptr %v59)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = call i32 @"??$sum@U?$G@UTA@@@@@@YAHAEBU?$G@UTA@@@@@Z"(ptr %v60)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$sum@U?$G@UTA@@@@@@YAHAEBU?$G@UTA@@@@@Z"(ptr %v61)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"??$assigned@U?$G@UTA@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0TA@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0TA@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?4UTA@@@TA@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??$?4UTA@@@TA@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$A@UTA@@@@@@YAHAEBU?$A@UTA@@@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 0, ptr %v51, align 4
  %t0 = load ptr, ptr %v48, align 8
  store ptr %t0, ptr %v52, align 8
  store i32 0, ptr %v53, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v53, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v51, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v52, align 8
  %t9 = load i32, ptr %v53, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v51, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v53, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v53, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v51, align 4
  ret i32 %t17
}

$"??$sum@U?$A@UTA@@@@@@YAHAEBU?$A@UTA@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4AEAUTA@@@TA@@QEAAAEAU0@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??$?4AEAUTA@@@TA@@QEAAAEAU0@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$B@UTA@@@@@@YAHAEBU?$B@UTA@@@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 0, ptr %v51, align 4
  %t0 = load ptr, ptr %v48, align 8
  store ptr %t0, ptr %v52, align 8
  store i32 0, ptr %v53, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v53, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v51, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v52, align 8
  %t9 = load i32, ptr %v53, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v51, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v53, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v53, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v51, align 4
  ret i32 %t17
}

$"??$sum@U?$B@UTA@@@@@@YAHAEBU?$B@UTA@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$C@UTA@@@@@@YAHAEBU?$C@UTA@@@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 0, ptr %v51, align 4
  %t0 = load ptr, ptr %v48, align 8
  store ptr %t0, ptr %v52, align 8
  store i32 0, ptr %v53, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v53, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 8, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v51, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v52, align 8
  %t9 = load i32, ptr %v53, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v51, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v53, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v53, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v51, align 4
  ret i32 %t17
}

$"??$sum@U?$C@UTA@@@@@@YAHAEBU?$C@UTA@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$E@UTA@@@@@@YAHAEBU?$E@UTA@@@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 0, ptr %v51, align 4
  %t0 = load ptr, ptr %v48, align 8
  store ptr %t0, ptr %v52, align 8
  store i32 0, ptr %v53, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v53, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v51, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v52, align 8
  %t9 = load i32, ptr %v53, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v51, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v53, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v53, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v51, align 4
  ret i32 %t17
}

$"??$sum@U?$E@UTA@@@@@@YAHAEBU?$E@UTA@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$G@UTA@@@@@@YAHAEBU?$G@UTA@@@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 0, ptr %v51, align 4
  %t0 = load ptr, ptr %v48, align 8
  store ptr %t0, ptr %v52, align 8
  store i32 0, ptr %v53, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v53, align 4
  %t2 = sext i32 4 to i64
  %t3 = udiv i64 4, %t2
  %t4 = zext i32 %t1 to i64
  %t5 = icmp ult i64 %t4, %t3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v51, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v52, align 8
  %t9 = load i32, ptr %v53, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t7, %t13
  store i32 %t14, ptr %v51, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v53, align 4
  %t16 = add i32 %t15, 1
  store i32 %t16, ptr %v53, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v51, align 4
  ret i32 %t17
}

$"??$sum@U?$G@UTA@@@@@@YAHAEBU?$G@UTA@@@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

