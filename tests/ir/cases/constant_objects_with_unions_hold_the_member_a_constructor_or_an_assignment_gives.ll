target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@n0@@3TNumber@1@B" = internal constant [8 x i8] c"\06\00\00\00\00\00\00\00", align 8

@"?b@n0@@3TNumber@1@B" = internal constant [8 x i8] c"\00\00\C0?\00\00\00\00", align 8

@"?c@n0@@3TNumber@1@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\02@", align 8

@"?a@n1@@3UText@1@B" = internal constant [16 x i8] c"hello\00\00\00i\00\00\00\00\00\00\00", align 8

@"?b@n1@@3UText@1@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"q\00\00\00\00\00\00\00" }>, align 8

@"?a@n2@@3UDer@1@B" = internal constant [40 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\0C@\06\00\00\00\00\00\00\00\02\00\00\00\06\00\00\00\06\00\00\00\00\00\00\00", align 8

@"?a@n4@@3TW@1@B" = internal constant [8 x i8] c"\00\00\00\00\00\01\00\00", align 8

@"?b@n4@@3TW@1@B" = internal constant [8 x i8] c"\01\00\02\00\00\00\00\00", align 8

@"?c@n4@@3TW@1@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca [8 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 @.const.0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v48, ptr align 8 @.const.1, i64 8, i1 false)
  %t0 = load i32, ptr @"?a@n0@@3TNumber@1@B", align 4
  %t1 = load float, ptr @"?b@n0@@3TNumber@1@B", align 4
  %t2 = sitofp i32 10 to float
  %t3 = fmul float %t1, %t2
  %t4 = fptosi float %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  %t6 = load double, ptr @"?c@n0@@3TNumber@1@B", align 8
  %t7 = sitofp i32 100 to double
  %t8 = fmul double %t6, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  %t11 = load i32, ptr %v47, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load double, ptr %v48, align 8
  %t14 = sitofp i32 10 to double
  %t15 = fmul double %t13, %t14
  %t16 = fptosi double %t15 to i32
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v63 = alloca [16 x i8], align 8
  %v64 = alloca [16 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v63, ptr align 8 @.const.2, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v64, ptr align 8 @.const.3, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?a@n1@@3UText@1@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?b@n1@@3UText@1@B", i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr %v63, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr %v64, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call ptr @"?get@Text@n1@@QEBAPEBDXZ"(ptr @"?a@n1@@3UText@1@B")
  %t12 = sext i32 4 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = add nsw i32 %t10, %t15
  %t17 = call ptr @"?get@Text@n1@@QEBAPEBDXZ"(ptr @"?b@n1@@3UText@1@B")
  %t18 = sext i32 7 to i64
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = add nsw i32 %t16, %t21
  %t23 = call ptr @"?get@Text@n1@@QEBAPEBDXZ"(ptr %v63)
  %t24 = sext i32 1 to i64
  %t25 = getelementptr inbounds i8, ptr %t23, i64 %t24
  %t26 = load i8, ptr %t25, align 1
  %t27 = sext i8 %t26 to i32
  %t28 = add nsw i32 %t22, %t27
  %t29 = call ptr @"?get@Text@n1@@QEBAPEBDXZ"(ptr %v64)
  %t30 = sext i32 12 to i64
  %t31 = getelementptr inbounds i8, ptr %t29, i64 %t30
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t32 to i32
  %t34 = add nsw i32 %t28, %t33
  ret i32 %t34
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v94 = alloca [24 x i8], align 8
  %v95 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v94, ptr align 8 @.const.4, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v95, ptr align 8 @.const.5, i64 40, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?a@n2@@3UDer@1@B", i64 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 10 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = getelementptr inbounds i8, ptr @"?a@n2@@3UDer@1@B", i64 16
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr @"?a@n2@@3UDer@1@B", i64 24
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = getelementptr inbounds i8, ptr @"?a@n2@@3UDer@1@B", i64 28
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr @"?a@n2@@3UDer@1@B", i64 32
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = getelementptr inbounds i8, ptr %v94, i64 8
  %t18 = load i8, ptr %t17, align 1
  %t19 = sext i8 %t18 to i32
  %t20 = add nsw i32 %t16, %t19
  %t21 = getelementptr inbounds i8, ptr %v94, i64 16
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = getelementptr inbounds i8, ptr %v95, i64 8
  %t25 = load double, ptr %t24, align 8
  %t26 = sitofp i32 10 to double
  %t27 = fmul double %t25, %t26
  %t28 = fptosi double %t27 to i32
  %t29 = add nsw i32 %t23, %t28
  %t30 = getelementptr inbounds i8, ptr %v95, i64 28
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v133 = alloca i32, align 4
  store i32 6703, ptr %v133, align 4
  %t0 = load i32, ptr %v133, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"?steps@n3@@YAHH@Z"(i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %v154 = alloca i32, align 4
  store i32 1537407, ptr %v154, align 4
  %t0 = load i32, ptr %v154, align 4
  %t1 = load i64, ptr @"?a@n4@@3TW@1@B", align 8
  %t2 = sext i32 35 to i64
  %t3 = ashr i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  %t6 = load i16, ptr @"?b@n4@@3TW@1@B", align 2
  %t7 = sext i16 %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  %t9 = getelementptr inbounds i8, ptr @"?b@n4@@3TW@1@B", i64 2
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i32, ptr @"?c@n4@@3TW@1@B", align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v186 = alloca i32, align 4
  %v187 = alloca i32, align 4
  %v188 = alloca i8, align 1
  store i32 128, ptr %v186, align 4
  store i32 736, ptr %v187, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v188, align 1
  %t1 = load i32, ptr %v186, align 4
  %t2 = load i32, ptr %v187, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i8, ptr %v188, align 1
  %t6 = trunc i8 %t5 to i1
  %t7 = zext i1 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  %t1 = call i32 @"?run@n1@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?run@n2@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?run@n3@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?run@n4@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 11
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?run@n5@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"?get@Text@n1@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = srem i32 %t2, 100
  %t4 = icmp slt i32 %t3, 8
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  br label %L3
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %t6, align 8
  br label %L3
L3:
  %t8 = phi ptr [ %t5, %L1 ], [ %t7, %L2 ]
  ret ptr %t8
}

$"?get@Text@n1@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local i32 @"?steps@n3@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v126 = alloca i32, align 4
  %v128 = alloca [12 x i8], align 4
  %v129 = alloca [12 x i8], align 4
  %v130 = alloca [12 x i8], align 4
  %v131 = alloca i32, align 4
  store i32 %a0, ptr %v126, align 4
  %t0 = load i32, ptr %v126, align 4
  %t1 = call ptr @"??0Pair@n3@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call ptr @"??0?$Maybe@UPair@n3@@@n3@@QEAA@HAEBUPair@1@@Z"(ptr %v128, i32 0, ptr %m0)
  call void @"??1Pair@n3@@QEAA@XZ"(ptr %m0)
  %t3 = call ptr @"??0?$Maybe@UPair@n3@@@n3@@QEAA@XZ"(ptr %v129)
  %t4 = call ptr @"??0?$Maybe@UPair@n3@@@n3@@QEAA@AEBU01@@Z"(ptr %v130, ptr %v128)
  %t5 = call ptr @"??4?$Maybe@UPair@n3@@@n3@@QEAAAEAU01@AEBU01@@Z"(ptr %v129, ptr %v130)
  %t6 = getelementptr inbounds i8, ptr %v129, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v131, align 4
  %t8 = call ptr @"??4?$Maybe@UPair@n3@@@n3@@QEAAAEAU01@AEBU01@@Z"(ptr %v129, ptr %v128)
  %t9 = load i32, ptr %v131, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = getelementptr inbounds i8, ptr %v129, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v131, align 4
  call void @"?reset@?$Maybe@UPair@n3@@@n3@@QEAAXXZ"(ptr %v129)
  %t14 = load i32, ptr %v131, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = getelementptr inbounds i8, ptr %v129, i64 8
  %t17 = load i8, ptr %t16, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t15, %t19
  store i32 %t20, ptr %v131, align 4
  %t21 = call ptr @"??4?$Maybe@UPair@n3@@@n3@@QEAAAEAU01@AEBU01@@Z"(ptr %v129, ptr %v128)
  %t22 = load i32, ptr %v131, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = load i32, ptr %v129, align 4
  %t25 = add nsw i32 %t23, %t24
  call void @"??1?$Maybe@UPair@n3@@@n3@@QEAA@XZ"(ptr %v130)
  call void @"??1?$Maybe@UPair@n3@@@n3@@QEAA@XZ"(ptr %v129)
  call void @"??1?$Maybe@UPair@n3@@@n3@@QEAA@XZ"(ptr %v128)
  ret i32 %t25
}

$"?steps@n3@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@n3@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v101, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v101, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v101, align 4
  %t5 = call i32 @"?twice@@YAHH@Z"(i32 %t4)
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Pair@n3@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Maybe@UPair@n3@@@n3@@QEAA@HAEBUPair@1@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v117 = alloca i32, align 4
  %v118 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v117, align 4
  store ptr %a1, ptr %v118, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v118, align 8
  %t4 = call ptr @"??0Pair@n3@@QEAA@AEBU01@@Z"(ptr %t2, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Maybe@UPair@n3@@@n3@@QEAA@HAEBUPair@1@@Z" = comdat any

define linkonce_odr dso_local void @"??1Pair@n3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Pair@n3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Maybe@UPair@n3@@@n3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i8 0, ptr %t2, align 1
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Maybe@UPair@n3@@@n3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Maybe@UPair@n3@@@n3@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v120, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i8 0, ptr %t2, align 1
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %v120, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load ptr, ptr %v120, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = call ptr @"??$construct_at@UPair@n3@@AEBU12@@std@@YAPEAUPair@n3@@PEAU12@AEBU12@@Z"(ptr %t10, ptr %t9)
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = zext i1 true to i8
  store i8 %t14, ptr %t13, align 1
  br label %L2
L2:
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0?$Maybe@UPair@n3@@@n3@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Maybe@UPair@n3@@@n3@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v122, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v122, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = trunc i8 %t6 to i1
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load ptr, ptr %v122, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = call ptr @"??4Pair@n3@@QEAAAEAU01@AEBU01@@Z"(ptr %t10, ptr %t9)
  br label %L5
L4:
  %t12 = load ptr, ptr %v122, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i8, ptr %t13, align 1
  %t15 = trunc i8 %t14 to i1
  br i1 %t15, label %L6, label %L7
L6:
  %t16 = load ptr, ptr %v122, align 8
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = call ptr @"??$construct_at@UPair@n3@@AEBU12@@std@@YAPEAUPair@n3@@PEAU12@AEBU12@@Z"(ptr %t17, ptr %t16)
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = zext i1 true to i8
  store i8 %t21, ptr %t20, align 1
  br label %L8
L7:
  %t22 = load ptr, ptr %this.addr, align 8
  call void @"?reset@?$Maybe@UPair@n3@@@n3@@QEAAXXZ"(ptr %t22)
  br label %L8
L8:
  br label %L5
L5:
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

$"??4?$Maybe@UPair@n3@@@n3@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local void @"?reset@?$Maybe@UPair@n3@@@n3@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"??$destroy_at@UPair@n3@@@std@@YAXPEAUPair@n3@@@Z"(ptr %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = zext i1 false to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = trunc i32 0 to i8
  store i8 %t9, ptr %t8, align 1
  br label %L2
L2:
  ret void
}

$"?reset@?$Maybe@UPair@n3@@@n3@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??1?$Maybe@UPair@n3@@@n3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"??1Pair@n3@@QEAA@XZ"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Maybe@UPair@n3@@@n3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = call zeroext i1 @"?compiling@@YA_NXZ"()
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v26, align 4
  %t2 = mul nsw i32 %t1, 2
  br label %L3
L2:
  %t3 = load i32, ptr %v26, align 4
  br label %L3
L3:
  %t4 = phi i32 [ %t2, %L1 ], [ %t3, %L2 ]
  ret i32 %t4
}

$"?twice@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@n3@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v103, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v103, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Pair@n3@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$construct_at@UPair@n3@@AEBU12@@std@@YAPEAUPair@n3@@PEAU12@AEBU12@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v191 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v191, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %v191, align 8
  %t2 = call ptr @"??0Pair@n3@@QEAA@AEBU01@@Z"(ptr %t0, ptr %t1)
  ret ptr %t0
}

$"??$construct_at@UPair@n3@@AEBU12@@std@@YAPEAUPair@n3@@PEAU12@AEBU12@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Pair@n3@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v105, align 8
  %t0 = load ptr, ptr %v105, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v105, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 %t6, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??4Pair@n3@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local void @"??$destroy_at@UPair@n3@@@std@@YAXPEAUPair@n3@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  call void @"??1Pair@n3@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??$destroy_at@UPair@n3@@@std@@YAXPEAUPair@n3@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?compiling@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"?compiling@@YA_NXZ" = comdat any

@.str.0 = private unnamed_addr constant [14 x i8] c"a long string\00", align 1

@.str.1 = private unnamed_addr constant [17 x i8] c"something longer\00", align 1

@.const.0 = private unnamed_addr constant [8 x i8] c"\08\00\00\00\00\00\00\00", align 8

@.const.1 = private unnamed_addr constant [8 x i8] c"\00\00\00\00\00\00\E0?", align 8

@.const.2 = private unnamed_addr constant [16 x i8] c"hey\00\00\00\00\00g\00\00\00\00\00\00\00", align 8

@.const.3 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"t\00\00\00\00\00\00\00" }>, align 8

@.const.4 = private unnamed_addr constant [24 x i8] c"\02\00\00\00\00\00\00\00x\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", align 8

@.const.5 = private unnamed_addr constant [40 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\12@\06\00\00\00\00\00\00\00\02\00\00\00\08\00\00\00\08\00\00\00\00\00\00\00", align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

