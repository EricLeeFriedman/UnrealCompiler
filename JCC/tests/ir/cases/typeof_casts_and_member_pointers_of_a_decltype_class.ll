target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?object@@3US@@A" = dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

@"?unnamed@@3U<unnamed-type-unnamed>@?A0x74C3D617@@A" = internal global [8 x i8] c"\05\00\00\00\06\00\00\00", align 4

@"?objects@@3PAUS@@A" = dso_local global [16 x i8] zeroinitializer, align 16

@"?trace@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?cast_number@@YAHXZ"() {
L0:
  %v38 = alloca double, align 8
  store double 0x401F99999999999A, ptr %v38, align 8
  %t0 = load double, ptr %v38, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 0
  %t3 = trunc i32 300 to i8
  %t4 = zext i8 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i64 @"?cast_object@@YA?AUS@@XZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?object@@3US@@A", i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  ret i64 %t0
}

define dso_local i32 @"?cast_made@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i64 @"?cast_object@@YA?AUS@@XZ"()
  store i64 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m1, i32 9)
  %t4 = load i32, ptr %m1, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?new_of_typeof@@YAHXZ"() {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 4, ptr %t0, align 4
  store ptr %t0, ptr %v46, align 8
  %t1 = load ptr, ptr %v46, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %v47, align 4
  %t3 = load ptr, ptr %v46, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t3, i64 4)
  br label %L2
L2:
  %t5 = load i32, ptr %v47, align 4
  ret i32 %t5
}

define dso_local i32 @"?still_declares@@YAHXZ"() {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  store i32 2, ptr %v49, align 4
  store i32 3, ptr %v50, align 4
  store ptr %v50, ptr %v51, align 8
  %t0 = load i32, ptr %v50, align 4
  %t1 = load ptr, ptr %v51, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v49, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i64 @"?wide@@YA_JH@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = sext i32 0 to i64
  ret i64 %t0
}

define dso_local i32 @"?postfix_operands@@YAHXZ"() {
L0:
  %v56 = alloca i64, align 8
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca i32, align 4
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v56, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  store i32 4, ptr %v57, align 4
  %t1 = getelementptr inbounds i8, ptr %v57, i64 4
  store i32 5, ptr %t1, align 4
  store i32 6, ptr %v58, align 4
  %t2 = sext i32 100 to i64
  %t3 = mul i64 8, %t2
  %t4 = getelementptr inbounds i8, ptr %v57, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t3, %t7
  %t9 = load i32, ptr %v58, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t8, %t10
  %t12 = trunc i64 %t11 to i32
  ret i32 %t12
}

define dso_local i32 @"?step@@YAHH@Z"(i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr @"?trace@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v60, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?trace@@3HA", align 4
  %t4 = load i32, ptr %v60, align 4
  ret i32 %t4
}

define dso_local i32 @"?cast_evaluates_once@@YAHXZ"() {
L0:
  %v63 = alloca i32, align 4
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call i32 @"?step@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?step@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v63, align 4
  %t3 = load i32, ptr @"?trace@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v63, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?of_a_variable@@YAHXZ"() {
L0:
  %v65 = alloca [8 x i8], align 4
  %v66 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 8, i1 false)
  store i32 1, ptr %v65, align 4
  %t0 = getelementptr inbounds i8, ptr %v65, i64 4
  store i32 2, ptr %t0, align 4
  store i32 4, ptr %v66, align 4
  %t1 = load i32, ptr %v66, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v65, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?of_a_function@@YAHXZ"() {
L0:
  %v68 = alloca [8 x i8], align 4
  %v70 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  store i32 1, ptr %v68, align 4
  %t0 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 2, ptr %t0, align 4
  store ptr @"?add@S@@QEAAHH@Z", ptr %v70, align 8
  %t1 = load ptr, ptr %v70, align 8
  %t2 = call i32 %t1(ptr %v68, i32 10)
  ret i32 %t2
}

define dso_local i32 @"?of_an_expression@@YAHPEQS@@HU1@@Z"(i32 %a0, i64 %a1) {
L0:
  %v71 = alloca i32, align 4
  %v72 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v71, align 4
  store i64 %a1, ptr %v72, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr %v72, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?of_a_pointer_to_one@@YAHXZ"() {
L0:
  %v75 = alloca i32, align 4
  %v76 = alloca ptr, align 8
  store i32 0, ptr %v75, align 4
  store ptr %v75, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr @"?object@@3US@@A", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?in_types@@YAHXZ"() {
L0:
  %v89 = alloca i32, align 4
  %v90 = alloca [4 x i8], align 4
  store i32 4, ptr %v89, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 4, i1 false)
  store i32 -1, ptr %v90, align 4
  store i32 0, ptr %v90, align 4
  %t0 = load i32, ptr %v89, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @"?object@@3US@@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v90, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr @"?object@@3US@@A", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t4, %t8
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t10, 4
  %t12 = add i64 %t11, 4
  %t13 = sext i32 0 to i64
  %t14 = getelementptr inbounds i8, ptr @"?object@@3US@@A", i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = add i64 %t12, %t16
  %t18 = trunc i64 %t17 to i32
  ret i32 %t18
}

define dso_local i32 @"?of_a_local@@YAHXZ"() {
L0:
  %v96 = alloca [8 x i8], align 4
  %v97 = alloca i32, align 4
  %v98 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 8, i1 false)
  store i32 1, ptr %v96, align 4
  %t0 = getelementptr inbounds i8, ptr %v96, i64 4
  store i32 42, ptr %t0, align 4
  store i32 4, ptr %v97, align 4
  store ptr @"?twice@<unnamed-type-two>@?1??of_a_local@@YAHXZ@QEAAHXZ", ptr %v98, align 8
  %t1 = load i32, ptr %v97, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v96, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v98, align 8
  %t6 = call i32 %t5(ptr %v96)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?of_a_global@@YAHXZ"() {
L0:
  %v100 = alloca i32, align 4
  store i32 4, ptr %v100, align 4
  %t0 = load i32, ptr %v100, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @"?unnamed@@3U<unnamed-type-unnamed>@?A0x74C3D617@@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?by_a_typedef@@YAHXZ"() {
L0:
  %v102 = alloca [16 x i8], align 4
  %v103 = alloca i32, align 4
  %v104 = alloca i32, align 4
  %v105 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v102, i8 0, i64 16, i1 false)
  store i32 1, ptr %v102, align 4
  %t0 = getelementptr inbounds i8, ptr %v102, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v102, i64 12
  store i32 6, ptr %t1, align 4
  store i32 4, ptr %v103, align 4
  store i32 12, ptr %v104, align 4
  store ptr @"?sum@Named@@QEBAHXZ", ptr %v105, align 8
  %t2 = load i32, ptr %v103, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v102, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v104, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %v102, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t6, %t11
  %t13 = load ptr, ptr %v105, align 8
  %t14 = call i32 %t13(ptr %v102)
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?launder_arrays@@YAHXZ"() {
L0:
  %v107 = alloca [3 x i32], align 4
  %v108 = alloca [2 x [2 x i32]], align 4
  %v109 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v107, i8 0, i64 12, i1 false)
  store i32 4, ptr %v107, align 4
  %t0 = getelementptr inbounds i8, ptr %v107, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v107, i64 8
  store i32 6, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v108, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v108, i8 0, i64 8, i1 false)
  store i32 1, ptr %v108, align 4
  %t2 = getelementptr inbounds i8, ptr %v108, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v108, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 4, ptr %t4, align 4
  store ptr %v108, ptr %v109, align 8
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v107, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %v109, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t9, %t17
  ret i32 %t18
}

define dso_local i32 @"?platform@@YAHXZ"() {
L0:
  %v111 = alloca i32, align 4
  store i32 0, ptr %v111, align 4
  br i1 true, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v111, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v111, align 4
  br label %L2
L2:
  %t2 = xor i1 true, true
  br i1 %t2, label %L3, label %L4
L3:
  %t3 = load i32, ptr %v111, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %v111, align 4
  br label %L4
L4:
  %t5 = load i32, ptr %v111, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, 16
  %t9 = add i64 %t8, 16
  %t10 = trunc i64 %t9 to i32
  ret i32 %t10
}

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v113 = alloca ptr, align 8
  %v115 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v113, align 8
  store i32 %a0, ptr %v115, align 4
  %t0 = load ptr, ptr %v113, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 31
  %t3 = load i32, ptr %v115, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = srem i32 %t4, 1000003
  %t6 = load ptr, ptr %v113, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v113 = alloca i32, align 4
  %v114 = alloca [8 x i8], align 8
  %t0 = call i32 @"?cast_number@@YAHXZ"()
  store i32 %t0, ptr %v113, align 4
  store ptr %v113, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v114, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"?cast_made@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t1)
  %t2 = call i32 @"?postfix_operands@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t2)
  %t3 = call i32 @"??$cast_in_template@H@@YAHH@Z"(i32 4)
  %t4 = call double @"??$cast_in_template@N@@YANN@Z"(double 0x4004000000000000)
  %t5 = sitofp i32 %t3 to double
  %t6 = fadd double %t5, %t4
  %t7 = fptosi double %t6 to i32
  call void @"lambda.0"(ptr %v114, i32 %t7)
  %t8 = call i32 @"?new_of_typeof@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t8)
  %t9 = call i32 @"?still_declares@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t9)
  %t10 = call i32 @"?cast_evaluates_once@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t10)
  %t11 = call i32 @"?of_a_variable@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t11)
  %t12 = call i32 @"?of_a_function@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t12)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 @"?object@@3US@@A", i64 8, i1 false)
  %t13 = load i64, ptr %m1, align 4
  %t14 = call i32 @"?of_an_expression@@YAHPEQS@@HU1@@Z"(i32 4, i64 %t13)
  call void @"lambda.0"(ptr %v114, i32 %t14)
  %t15 = call i32 @"?of_a_pointer_to_one@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t15)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 @"?object@@3US@@A", i64 8, i1 false)
  %t16 = load i64, ptr %m2, align 4
  %t17 = call i32 @"??$of_a_dependent@US@@@@YAHUS@@@Z"(i64 %t16)
  call void @"lambda.0"(ptr %v114, i32 %t17)
  %t18 = call i32 @"?in_types@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t18)
  %t19 = call i32 @"?of_a_local@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t19)
  %t20 = call i32 @"?of_a_global@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t20)
  %t21 = call i32 @"?by_a_typedef@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t21)
  %t22 = call i32 @"?launder_arrays@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t22)
  %t23 = call i32 @"?platform@@YAHXZ"()
  call void @"lambda.0"(ptr %v114, i32 %t23)
  %t24 = load i32, ptr %v113, align 4
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?add@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v15, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"?add@S@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?twice@<unnamed-type-two>@?1??of_a_local@@YAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?twice@<unnamed-type-two>@?1??of_a_local@@YAHXZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@Named@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?sum@Named@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cast_in_template@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$cast_in_template@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local double @"??$cast_in_template@N@@YANN@Z"(double %a0) comdat {
L0:
  %v42 = alloca double, align 8
  store double %a0, ptr %v42, align 8
  %t0 = load double, ptr %v42, align 8
  %t1 = sitofp i32 1 to double
  %t2 = fadd double %t0, %t1
  ret double %t2
}

$"??$cast_in_template@N@@YANN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_a_dependent@US@@@@YAHUS@@@Z"(i64 %a0) comdat {
L0:
  %v78 = alloca [8 x i8], align 4
  %v81 = alloca i32, align 4
  %v83 = alloca ptr, align 8
  store i64 %a0, ptr %v78, align 4
  store i32 4, ptr %v81, align 4
  store ptr @"?add@S@@QEAAHH@Z", ptr %v83, align 8
  %t0 = load i32, ptr %v81, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr %v78, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v83, align 8
  %t5 = call i32 %t4(ptr %v78, i32 1)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$of_a_dependent@US@@@@YAHUS@@@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

