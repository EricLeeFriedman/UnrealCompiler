target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v45 = alloca [68 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v45, i8 0, i64 64, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v45, i64 64
  store i32 0, ptr %t0, align 4
  call void @"?abnormal_termination@n0@@YAXAEAUBuf@1@@Z"(ptr %v45)
  %t1 = call i32 @"?h@Buf@n0@@QEBAIXZ"(ptr %v45)
  %t2 = icmp eq i32 %t1, 1267176805
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 %t3, 100000
  %t5 = urem i32 1267176805, 10007
  %t6 = add i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v74 = alloca [68 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v74, i8 0, i64 64, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v74, i64 64
  store i32 0, ptr %t0, align 4
  call void @"?abnormal_termination@n1@@YAXAEAUBuf@1@@Z"(ptr %v74)
  %t1 = call i32 @"?h@Buf@n1@@QEBAIXZ"(ptr %v74)
  %t2 = icmp eq i32 %t1, 2516205127
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 %t3, 100000
  %t5 = urem i32 2516205127, 10007
  %t6 = add i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v104 = alloca [68 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v104, i8 0, i64 64, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v104, i64 64
  store i32 0, ptr %t0, align 4
  call void @"?abnormal_termination@n2@@YAXAEAUBuf@1@@Z"(ptr %v104)
  %t1 = call i32 @"?h@Buf@n2@@QEBAIXZ"(ptr %v104)
  %t2 = icmp eq i32 %t1, 641088743
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 %t3, 100000
  %t5 = urem i32 641088743, 10007
  %t6 = add i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v131 = alloca [68 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v131, i8 0, i64 64, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v131, i64 64
  store i32 0, ptr %t0, align 4
  call void @"?abnormal_termination@n3@@YAXAEAUBuf@1@@Z"(ptr %v131)
  %t1 = call i32 @"?h@Buf@n3@@QEBAIXZ"(ptr %v131)
  %t2 = icmp eq i32 %t1, 9697929
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 %t3, 100000
  %t5 = urem i32 9697929, 10007
  %t6 = add i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n4@@YAHXZ"()
  %t1 = icmp eq i32 364, %t0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ 364, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v141 = alloca i32, align 4
  store i32 7, ptr %v141, align 4
  %t0 = load i32, ptr %v141, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v141, align 4
  %t4 = load i32, ptr %v141, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v141, align 4
  %t8 = load i32, ptr %v141, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v141, align 4
  %t12 = load i32, ptr %v141, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v141, align 4
  %t16 = load i32, ptr %v141, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v141, align 4
  %t20 = load i32, ptr %v141, align 4
  ret i32 %t20
}

define linkonce_odr dso_local void @"?abnormal_termination@n0@@YAXAEAUBuf@1@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v30 = alloca ptr, align 8
  %v32 = alloca [16 x i8], align 8
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca [16 x i8], align 8
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca [16 x i8], align 8
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %v32, ptr %t0, i8 97)
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %m0, ptr %t2, i8 98)
  call void @"??1A@n0@@QEAA@XZ"(ptr %m0)
  store i32 0, ptr %v33, align 4
  %t4 = load ptr, ptr %v30, align 8
  %t5 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %m1, ptr %t4, i8 99)
  store ptr %m1, ptr %v34, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %v30, align 8
  %t7 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %v35, ptr %t6, i8 100)
  %t8 = call zeroext i1 @"??BA@n0@@QEBA_NXZ"(ptr %v35)
  br i1 %t8, label %L2, label %L5
L5:
  call void @"??1A@n0@@QEAA@XZ"(ptr %v35)
  br label %L4
L2:
  %t9 = load ptr, ptr %v30, align 8
  %t10 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %v36, ptr %t9, i8 102)
  %t11 = load ptr, ptr %v30, align 8
  %t12 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %v37, ptr %t11, i8 103)
  %t13 = call zeroext i1 @"??BA@n0@@QEBA_NXZ"(ptr %v37)
  %t14 = zext i1 %t13 to i32
  switch i32 %t14, label %L6 [
    i32 0, label %L7
    i32 1, label %L8
  ]
L7:
  %t15 = load ptr, ptr %v30, align 8
  %t16 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %v38, ptr %t15, i8 120)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v38)
  br label %L8
L8:
  %t17 = load ptr, ptr %v30, align 8
  %t18 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %v39, ptr %t17, i8 104)
  %t19 = load i32, ptr %v33, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v33, align 4
  switch i32 %t19, label %L9 [
    i32 0, label %L10
    i32 1, label %L11
    i32 2, label %L12
  ]
L10:
  br label %L9
L11:
  call void @"??1A@n0@@QEAA@XZ"(ptr %v39)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v37)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v36)
  br label %L3
L12:
  call void @"??1A@n0@@QEAA@XZ"(ptr %v39)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v37)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v36)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v35)
  call void @"??1A@n0@@QEAA@XZ"(ptr %m1)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v32)
  ret void
L9:
  call void @"??1A@n0@@QEAA@XZ"(ptr %v39)
  br label %L6
L6:
  call void @"??1A@n0@@QEAA@XZ"(ptr %v37)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v36)
  %t21 = load ptr, ptr %v30, align 8
  %t22 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %m2, ptr %t21, i8 105)
  %t23 = load ptr, ptr %v30, align 8
  %t24 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %v40, ptr %t23, i8 106)
  call void @"??1A@n0@@QEAA@XZ"(ptr %m2)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v40)
  br label %L3
L3:
  %t25 = load ptr, ptr %v30, align 8
  %t26 = call ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %m3, ptr %t25, i8 101)
  call void @"??1A@n0@@QEAA@XZ"(ptr %m3)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v35)
  br label %L1
L4:
  call void @"??1A@n0@@QEAA@XZ"(ptr %m1)
  call void @"??1A@n0@@QEAA@XZ"(ptr %v32)
  ret void
}

$"?abnormal_termination@n0@@YAXAEAUBuf@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@Buf@n0@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 7, ptr %v19, align 4
  store i32 0, ptr %v20, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v20, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v19, align 4
  %t6 = mul i32 %t5, 31
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v20, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add i32 %t6, %t12
  store i32 %t13, ptr %v19, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v20, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v20, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v19, align 4
  ret i32 %t16
}

$"?h@Buf@n0@@QEBAIXZ" = comdat any

define linkonce_odr dso_local void @"?abnormal_termination@n1@@YAXAEAUBuf@1@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v65 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %v68 = alloca ptr, align 8
  %v69 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v65, align 8
  store i32 0, ptr %v67, align 4
  %t0 = load ptr, ptr %v65, align 8
  %t1 = call ptr @"??0A@n1@@QEAA@AEAUBuf@1@D@Z"(ptr %m0, ptr %t0, i8 99)
  store ptr %m0, ptr %v68, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %v65, align 8
  %t3 = call ptr @"??0A@n1@@QEAA@AEAUBuf@1@D@Z"(ptr %v69, ptr %t2, i8 100)
  %t4 = call zeroext i1 @"??BA@n1@@QEBA_NXZ"(ptr %v69)
  br i1 %t4, label %L2, label %L5
L5:
  call void @"??1A@n1@@QEAA@XZ"(ptr %v69)
  br label %L4
L2:
  %t5 = load i32, ptr %v67, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v67, align 4
  %t7 = icmp ne i32 %t5, 0
  br i1 %t7, label %L6, label %L7
L6:
  call void @"??1A@n1@@QEAA@XZ"(ptr %v69)
  br label %L4
L7:
  br label %L3
L3:
  %t8 = load ptr, ptr %v65, align 8
  %t9 = call ptr @"??0A@n1@@QEAA@AEAUBuf@1@D@Z"(ptr %m1, ptr %t8, i8 101)
  call void @"??1A@n1@@QEAA@XZ"(ptr %m1)
  call void @"??1A@n1@@QEAA@XZ"(ptr %v69)
  br label %L1
L4:
  call void @"??1A@n1@@QEAA@XZ"(ptr %m0)
  ret void
}

$"?abnormal_termination@n1@@YAXAEAUBuf@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@Buf@n1@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 7, ptr %v54, align 4
  store i32 0, ptr %v55, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v55, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v54, align 4
  %t6 = mul i32 %t5, 31
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v55, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add i32 %t6, %t12
  store i32 %t13, ptr %v54, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v55, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v55, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v54, align 4
  ret i32 %t16
}

$"?h@Buf@n1@@QEBAIXZ" = comdat any

define linkonce_odr dso_local void @"?abnormal_termination@n2@@YAXAEAUBuf@1@@Z"(ptr %a0) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v96 = alloca [16 x i8], align 8
  %v97 = alloca [16 x i8], align 8
  %v98 = alloca [16 x i8], align 8
  %v99 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v94, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = call ptr @"??0A@n2@@QEAA@AEAUBuf@1@D@Z"(ptr %v96, ptr %t0, i8 102)
  %t2 = load ptr, ptr %v94, align 8
  %t3 = call ptr @"??0A@n2@@QEAA@AEAUBuf@1@D@Z"(ptr %v97, ptr %t2, i8 103)
  %t4 = call zeroext i1 @"??BA@n2@@QEBA_NXZ"(ptr %v97)
  %t5 = zext i1 %t4 to i32
  switch i32 %t5, label %L1 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t6 = load ptr, ptr %v94, align 8
  %t7 = call ptr @"??0A@n2@@QEAA@AEAUBuf@1@D@Z"(ptr %v98, ptr %t6, i8 120)
  call void @"??1A@n2@@QEAA@XZ"(ptr %v98)
  br label %L3
L3:
  %t8 = load ptr, ptr %v94, align 8
  %t9 = call ptr @"??0A@n2@@QEAA@AEAUBuf@1@D@Z"(ptr %v99, ptr %t8, i8 104)
  call void @"??1A@n2@@QEAA@XZ"(ptr %v99)
  br label %L1
L1:
  call void @"??1A@n2@@QEAA@XZ"(ptr %v97)
  call void @"??1A@n2@@QEAA@XZ"(ptr %v96)
  ret void
}

$"?abnormal_termination@n2@@YAXAEAUBuf@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@Buf@n2@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 7, ptr %v83, align 4
  store i32 0, ptr %v84, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v84, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v83, align 4
  %t6 = mul i32 %t5, 31
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v84, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add i32 %t6, %t12
  store i32 %t13, ptr %v83, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v84, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v84, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v83, align 4
  ret i32 %t16
}

$"?h@Buf@n2@@QEBAIXZ" = comdat any

define linkonce_odr dso_local void @"?abnormal_termination@n3@@YAXAEAUBuf@1@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v124 = alloca ptr, align 8
  %v126 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v124, align 8
  %t0 = load ptr, ptr %v124, align 8
  %t1 = call ptr @"??0A@n3@@QEAA@AEAUBuf@1@D@Z"(ptr %m0, ptr %t0, i8 105)
  %t2 = load ptr, ptr %v124, align 8
  %t3 = call ptr @"??0A@n3@@QEAA@AEAUBuf@1@D@Z"(ptr %v126, ptr %t2, i8 106)
  call void @"??1A@n3@@QEAA@XZ"(ptr %m0)
  call void @"??1A@n3@@QEAA@XZ"(ptr %v126)
  ret void
}

$"?abnormal_termination@n3@@YAXAEAUBuf@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@Buf@n3@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca i32, align 4
  %v114 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 7, ptr %v113, align 4
  store i32 0, ptr %v114, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v114, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v113, align 4
  %t6 = mul i32 %t5, 31
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v114, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add i32 %t6, %t12
  store i32 %t13, ptr %v113, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v114, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v114, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v113, align 4
  ret i32 %t16
}

$"?h@Buf@n3@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@n4@@YAHXZ"() comdat {
L0:
  %v134 = alloca i32, align 4
  %v135 = alloca i32, align 4
  %v136 = alloca i32, align 4
  %v137 = alloca i32, align 4
  store i32 0, ptr %v134, align 4
  store i32 0, ptr %v135, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v135, align 4
  %t1 = sub nsw i32 5, %t0
  store i32 %t1, ptr %v136, align 4
  %t2 = load i32, ptr %v136, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v136, align 4
  store i32 %t4, ptr %v137, align 4
  %t5 = load i32, ptr %v134, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = load i32, ptr %v137, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v134, align 4
  %t9 = load i32, ptr %v134, align 4
  %t10 = srem i32 %t9, 2
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L5, label %L6
L5:
  br label %L3
L6:
  br label %L3
L3:
  %t12 = load i32, ptr %v136, align 4
  %t13 = icmp sgt i32 %t12, 2
  br i1 %t13, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t14 = phi i32 [ 1, %L7 ], [ 2, %L8 ]
  %t15 = load i32, ptr %v135, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v135, align 4
  %t17 = load i32, ptr %v136, align 4
  %t18 = load i32, ptr %v134, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v134, align 4
  br label %L1
L4:
  %t20 = load i32, ptr %v134, align 4
  ret i32 %t20
}

$"?f@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n0@@QEAA@AEAUBuf@1@D@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store i8 %a1, ptr %v24, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i8, ptr %v24, align 1
  store i8 %t4, ptr %t3, align 1
  %t5 = load i8, ptr %v24, align 1
  %t6 = load ptr, ptr %v23, align 8
  call void @"??YBuf@n0@@QEAAXD@Z"(ptr %t6, i8 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@n0@@QEAA@AEAUBuf@1@D@Z" = comdat any

define linkonce_odr dso_local void @"??1A@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"??YBuf@n0@@QEAAXD@Z"(ptr %t4, i8 %t2)
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BA@n0@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BA@n0@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n1@@QEAA@AEAUBuf@1@D@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  store i8 %a1, ptr %v59, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v58, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i8, ptr %v59, align 1
  store i8 %t4, ptr %t3, align 1
  %t5 = load i8, ptr %v59, align 1
  %t6 = load ptr, ptr %v58, align 8
  call void @"??YBuf@n1@@QEAAXD@Z"(ptr %t6, i8 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@n1@@QEAA@AEAUBuf@1@D@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BA@n1@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BA@n1@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1A@n1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"??YBuf@n1@@QEAAXD@Z"(ptr %t4, i8 %t2)
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@n1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n2@@QEAA@AEAUBuf@1@D@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v87, align 8
  store i8 %a1, ptr %v88, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v87, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i8, ptr %v88, align 1
  store i8 %t4, ptr %t3, align 1
  %t5 = load i8, ptr %v88, align 1
  %t6 = load ptr, ptr %v87, align 8
  call void @"??YBuf@n2@@QEAAXD@Z"(ptr %t6, i8 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@n2@@QEAA@AEAUBuf@1@D@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BA@n2@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BA@n2@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1A@n2@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"??YBuf@n2@@QEAAXD@Z"(ptr %t4, i8 %t2)
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@n2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n3@@QEAA@AEAUBuf@1@D@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v117 = alloca ptr, align 8
  %v118 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v117, align 8
  store i8 %a1, ptr %v118, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v117, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i8, ptr %v118, align 1
  store i8 %t4, ptr %t3, align 1
  %t5 = load i8, ptr %v118, align 1
  %t6 = load ptr, ptr %v117, align 8
  call void @"??YBuf@n3@@QEAAXD@Z"(ptr %t6, i8 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@n3@@QEAA@AEAUBuf@1@D@Z" = comdat any

define linkonce_odr dso_local void @"??1A@n3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"??YBuf@n3@@QEAAXD@Z"(ptr %t4, i8 %t2)
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@n3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??YBuf@n0@@QEAAXD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v16, align 1
  %t0 = load i8, ptr %v16, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  store i8 %t0, ptr %t7, align 1
  ret void
}

$"??YBuf@n0@@QEAAXD@Z" = comdat any

define linkonce_odr dso_local void @"??YBuf@n1@@QEAAXD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v51, align 1
  %t0 = load i8, ptr %v51, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  store i8 %t0, ptr %t7, align 1
  ret void
}

$"??YBuf@n1@@QEAAXD@Z" = comdat any

define linkonce_odr dso_local void @"??YBuf@n2@@QEAAXD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v80, align 1
  %t0 = load i8, ptr %v80, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  store i8 %t0, ptr %t7, align 1
  ret void
}

$"??YBuf@n2@@QEAAXD@Z" = comdat any

define linkonce_odr dso_local void @"??YBuf@n3@@QEAAXD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v110 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v110, align 1
  %t0 = load i8, ptr %v110, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 64
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  store i8 %t0, ptr %t7, align 1
  ret void
}

$"??YBuf@n3@@QEAAXD@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

