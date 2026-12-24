target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@n0@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v80 = alloca i32, align 4
  store i32 7, ptr %v80, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v80, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v80, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v80, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v80, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v80, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v80, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v80, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v80, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v80, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v80, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v80, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v80, align 4
  %t18 = call i32 @"?t7@n0@@YAHXZ"()
  %t19 = load i32, ptr %v80, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v80, align 4
  %t21 = call i32 @"?t8@n0@@YAHXZ"()
  %t22 = load i32, ptr %v80, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v80, align 4
  %t24 = call i32 @"?t9@n0@@YAHXZ"()
  %t25 = load i32, ptr %v80, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v80, align 4
  %t27 = load i32, ptr %v80, align 4
  %t28 = and i32 %t27, 2147483647
  ret i32 %t28
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h@$0A@@n0@@YAHXZ"()
  %t1 = call i32 @"?f@n0@@YAHPEAH@Z"(ptr null)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = sub nsw i32 1, 1
  %t5 = call i32 @"?f@n0@@YAHPEAH@Z"(ptr null)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 @"?f@n0@@YAHPEAH@Z"(ptr null)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  store i32 %a1, ptr %v77, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v77, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = call zeroext i1 @"??$eq@$0A@@n0@@YA_NPEAH@Z"(ptr null)
  %t1 = call zeroext i1 @"??$eq@$0A@@n0@@YA_NPEAH@Z"(ptr %v52)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  ret i32 %t5
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$hv@US@n0@@@n0@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ini@H@n0@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %v56 = alloca [1 x i8], align 1
  %v57 = alloca i32, align 4
  store i32 0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = call i32 @"?m@S@n0@@QEAAHPEBD@Z"(ptr %v56, ptr null)
  ret i32 %t1
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr null, ptr %v59, align 8
  store ptr null, ptr %v60, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = load ptr, ptr %v60, align 8
  %t3 = icmp eq ptr %t2, null
  %t4 = zext i1 %t1 to i32
  %t5 = zext i1 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %v62 = alloca i32, align 4
  %v63 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  store i32 0, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  store ptr null, ptr %v63, align 8
  %t1 = load i32, ptr %v62, align 4
  store i32 -1, ptr %v64, align 4
  %t2 = load ptr, ptr %v63, align 8
  %t3 = icmp eq ptr %t2, null
  %t4 = load i32, ptr %v64, align 4
  %t5 = icmp eq i32 %t4, -1
  %t6 = zext i1 %t3 to i32
  %t7 = zext i1 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %v66 = alloca [2 x ptr], align 8
  %v71 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v66, i8 0, i64 16, i1 false)
  store ptr null, ptr %v66, align 8
  %t0 = getelementptr inbounds i8, ptr %v66, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v71, i8 0, i64 16, i1 false)
  store ptr null, ptr %v71, align 8
  %t1 = getelementptr inbounds i8, ptr %v71, i64 8
  store ptr null, ptr %t1, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %v66, i64 %t3
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp eq ptr %t5, null
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v66, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = icmp eq ptr %t10, null
  %t12 = zext i1 %t6 to i32
  %t13 = zext i1 %t11 to i32
  %t14 = add nsw i32 %t12, %t13
  %t15 = load ptr, ptr %v71, align 8
  %t16 = icmp eq ptr %t15, null
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %v73 = alloca i8, align 1
  %v74 = alloca i32, align 4
  %v75 = alloca ptr, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v73, align 1
  store i32 4, ptr %v74, align 4
  %t1 = load i8, ptr %v73, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ null, %L1 ], [ %v74, %L2 ]
  store ptr %t3, ptr %v75, align 8
  %t4 = load ptr, ptr %v75, align 8
  %t5 = icmp eq ptr %t4, null
  %t6 = zext i1 %t5 to i32
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$h@$0A@@n0@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@n0@@YAHPEAH@Z"(ptr null)
  ret i32 %t0
}

$"??$h@$0A@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$eq@$0A@@n0@@YA_NPEAH@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v32, align 8
  %t3 = icmp ne ptr null, %t2
  %t4 = xor i1 %t3, true
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  ret i1 %t5
}

$"??$eq@$0A@@n0@@YA_NPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$hv@US@n0@@@n0@@YAHXZ"() comdat {
L0:
  %v38 = alloca [16 x i8], align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %t0 = call ptr @"??0P@n0@@QEAA@PEAHH@Z"(ptr %v38, ptr null, i32 2)
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t2 = call ptr @"??0P@n0@@QEAA@PEAHH@Z"(ptr %t1, ptr null, i32 7)
  store ptr %t1, ptr %v39, align 8
  %t3 = getelementptr inbounds i8, ptr %v38, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v39, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v38, align 8
  %t11 = icmp eq ptr %t10, null
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v39, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = icmp eq ptr %t15, null
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  store i32 %t18, ptr %v40, align 4
  %t19 = load ptr, ptr %v39, align 8
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t19, i64 16)
  br label %L2
L2:
  %t21 = load i32, ptr %v40, align 4
  ret i32 %t21
}

$"??$hv@US@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ini@H@n0@@YAHXZ"() comdat {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr null, ptr %v44, align 8
  %t0 = sext i32 4 to i64
  %t1 = sub i64 4, %t0
  store ptr null, ptr %v45, align 8
  store ptr null, ptr %v44, align 8
  %t2 = load ptr, ptr %v44, align 8
  %t3 = icmp eq ptr %t2, null
  %t4 = load ptr, ptr %v45, align 8
  %t5 = icmp eq ptr %t4, null
  %t6 = zext i1 %t3 to i32
  %t7 = zext i1 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$ini@H@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@S@n0@@QEAAHPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t2
}

$"?m@S@n0@@QEAAHPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@n0@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v19, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@n0@@QEAA@PEAHH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

