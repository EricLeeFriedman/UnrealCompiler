target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?let_go@@3HA" = dso_local global i32 0, align 4

@"?object@@3HA" = dso_local global i32 5, align 4

@"?h@@3HA" = dso_local global i32 7, align 4

define dso_local void @"?add@@YAXH@Z"(i32 %a0) {
L0:
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v95, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v95, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v98 = alloca [24 x i8], align 8
  %v99 = alloca [16 x i8], align 8
  %v100 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$from_list@UPlain@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$from_list@UWithTemplate@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$from_list@UFromBase@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$from_list@UInner@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$from@UPlain@@U?$Gives@UPlain@@@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$from@UWithTemplate@@U?$Gives@UWithTemplate@@@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$from@UInner@@U?$Gives@UInner@@@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$from@UPlain@@U?$Gives@UInner@@@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$from@UInner@@U?$Lends@UInner@@@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t8)
  store i32 1, ptr %v98, align 4
  %t9 = getelementptr inbounds i8, ptr %v98, i64 8
  store ptr null, ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %v98, i64 16
  store i32 0, ptr %t10, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store i32 1, ptr %m0, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 0, ptr %t12, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v98, ptr align 4 %m0, i64 4, i1 false)
  %t13 = getelementptr inbounds i8, ptr %v98, i64 8
  %t14 = getelementptr inbounds i8, ptr %m0, i64 8
  %t15 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t13, ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %v98, i64 16
  %t17 = getelementptr inbounds i8, ptr %m0, i64 16
  %t18 = load i32, ptr %t17, align 4
  store i32 %t18, ptr %t16, align 4
  %t19 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @"??1Owner@@QEAA@XZ"(ptr %t19)
  %t20 = getelementptr inbounds i8, ptr %v98, i64 16
  %t21 = load i32, ptr %t20, align 4
  call void @"?add@@YAXH@Z"(i32 %t21)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t22 = call ptr @"??4FromBase@@QEAAAEAU0@AEBUBase@@@Z"(ptr %v98, ptr %m1)
  %t23 = getelementptr inbounds i8, ptr %v98, i64 16
  %t24 = load i32, ptr %t23, align 4
  call void @"?add@@YAXH@Z"(i32 %t24)
  store ptr null, ptr %v99, align 8
  %t25 = getelementptr inbounds i8, ptr %v99, i64 8
  store i32 3, ptr %t25, align 4
  store i32 5, ptr %m2, align 4
  %t26 = call ptr @"??$?4H@WithReference@@QEAAAEAU0@AEBH@Z"(ptr %v99, ptr %m2)
  %t27 = getelementptr inbounds i8, ptr %v99, i64 8
  %t28 = load i32, ptr %t27, align 4
  call void @"?add@@YAXH@Z"(i32 %t28)
  store i32 1, ptr %v100, align 4
  call void @"??B?$Gives@UBoth@@@@QEBA?AUBoth@@XZ"(ptr %m4, ptr sret([4 x i8]) align 4 %m3)
  %t29 = call ptr @"??4Counted@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v100, ptr %m3)
  %t30 = load i32, ptr %v100, align 4
  call void @"?add@@YAXH@Z"(i32 %t30)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 1, ptr %m5, align 4
  %t31 = call ptr @"??B?$Keeps@UBoth@@@@QEBAAEBUBoth@@XZ"(ptr %m5)
  %t32 = call ptr @"??4Counted@@QEAAAEAU0@AEBU0@@Z"(ptr %v100, ptr %t31)
  %t33 = load i32, ptr %v100, align 4
  call void @"?add@@YAXH@Z"(i32 %t33)
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  store i32 1, ptr %m6, align 4
  %t34 = call ptr @"??B?$Lends@UBoth@@@@QEBA$$QEAUBoth@@XZ"(ptr %m6)
  %t35 = call ptr @"??4Counted@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v100, ptr %t34)
  %t36 = load i32, ptr %v100, align 4
  call void @"?add@@YAXH@Z"(i32 %t36)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 1, ptr %m7, align 4
  %t37 = call ptr @"??4Counted@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v100, ptr %m7)
  %t38 = load i32, ptr %v100, align 4
  call void @"?add@@YAXH@Z"(i32 %t38)
  %t39 = load i32, ptr @"?h@@3HA", align 4
  %t40 = and i32 %t39, 2147483647
  call void @"??1Owner@@QEAA@XZ"(ptr %v99)
  %t41 = getelementptr inbounds i8, ptr %v98, i64 8
  call void @"??1Owner@@QEAA@XZ"(ptr %t41)
  ret i32 %t40
}

define linkonce_odr dso_local i32 @"??$from_list@UPlain@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v93 = alloca [8 x i8], align 8
  store i32 0, ptr @"?let_go@@3HA", align 4
  store ptr null, ptr %v93, align 8
  store ptr @"?object@@3HA", ptr %v93, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v93, ptr %m0)
  call void @"??1Owner@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr @"?let_go@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v93, align 8
  %t4 = icmp ne ptr %t3, null
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  call void @"??1Owner@@QEAA@XZ"(ptr %v93)
  ret i32 %t6
}

$"??$from_list@UPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from_list@UWithTemplate@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v93 = alloca [8 x i8], align 8
  store i32 0, ptr @"?let_go@@3HA", align 4
  store ptr null, ptr %v93, align 8
  store ptr @"?object@@3HA", ptr %v93, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v93, ptr %m0)
  call void @"??1Owner@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr @"?let_go@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v93, align 8
  %t4 = icmp ne ptr %t3, null
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  call void @"??1Owner@@QEAA@XZ"(ptr %v93)
  ret i32 %t6
}

$"??$from_list@UWithTemplate@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from_list@UFromBase@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v93 = alloca [24 x i8], align 8
  store i32 0, ptr @"?let_go@@3HA", align 4
  store i32 1, ptr %v93, align 4
  %t0 = getelementptr inbounds i8, ptr %v93, i64 8
  store ptr null, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v93, i64 16
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v93, i64 8
  store ptr @"?object@@3HA", ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store i32 1, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 0, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v93, ptr align 4 %m0, i64 4, i1 false)
  %t5 = getelementptr inbounds i8, ptr %v93, i64 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  %t7 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t5, ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %v93, i64 16
  %t9 = getelementptr inbounds i8, ptr %m0, i64 16
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @"??1Owner@@QEAA@XZ"(ptr %t11)
  %t12 = load i32, ptr @"?let_go@@3HA", align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = getelementptr inbounds i8, ptr %v93, i64 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = icmp ne ptr %t15, null
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  %t19 = getelementptr inbounds i8, ptr %v93, i64 8
  call void @"??1Owner@@QEAA@XZ"(ptr %t19)
  ret i32 %t18
}

$"??$from_list@UFromBase@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from_list@UInner@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v93 = alloca [16 x i8], align 8
  store i32 0, ptr @"?let_go@@3HA", align 4
  store ptr null, ptr %v93, align 8
  %t0 = getelementptr inbounds i8, ptr %v93, i64 8
  store i32 1, ptr %t0, align 4
  store ptr @"?object@@3HA", ptr %v93, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr null, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v93, ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %v93, i64 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  call void @"??1Owner@@QEAA@XZ"(ptr %m0)
  %t6 = load i32, ptr @"?let_go@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v93, align 8
  %t9 = icmp ne ptr %t8, null
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  call void @"??1Owner@@QEAA@XZ"(ptr %v93)
  ret i32 %t11
}

$"??$from_list@UInner@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from@UPlain@@U?$Gives@UPlain@@@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %v87 = alloca [8 x i8], align 8
  %v88 = alloca [1 x i8], align 1
  %v89 = alloca i32, align 4
  store i32 0, ptr @"?let_go@@3HA", align 4
  store ptr null, ptr %v87, align 8
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @"??B?$Gives@UPlain@@@@QEBA?AUPlain@@XZ"(ptr %v88, ptr sret([8 x i8]) align 8 %m0)
  %t0 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %m0)
  call void @"??1Owner@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr @"?let_go@@3HA", align 4
  store i32 %t1, ptr %v89, align 4
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @"??B?$Gives@UPlain@@@@QEBA?AUPlain@@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %m1)
  %t2 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %m1)
  call void @"??1Owner@@QEAA@XZ"(ptr %m1)
  %t3 = load i32, ptr %v89, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr @"?let_go@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  call void @"??1Owner@@QEAA@XZ"(ptr %v87)
  ret i32 %t6
}

$"??$from@UPlain@@U?$Gives@UPlain@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from@UWithTemplate@@U?$Gives@UWithTemplate@@@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %v87 = alloca [8 x i8], align 8
  %v88 = alloca [1 x i8], align 1
  %v89 = alloca i32, align 4
  store i32 0, ptr @"?let_go@@3HA", align 4
  store ptr null, ptr %v87, align 8
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @"??B?$Gives@UWithTemplate@@@@QEBA?AUWithTemplate@@XZ"(ptr %v88, ptr sret([8 x i8]) align 8 %m0)
  %t0 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %m0)
  call void @"??1Owner@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr @"?let_go@@3HA", align 4
  store i32 %t1, ptr %v89, align 4
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @"??B?$Gives@UWithTemplate@@@@QEBA?AUWithTemplate@@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %m1)
  %t2 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %m1)
  call void @"??1Owner@@QEAA@XZ"(ptr %m1)
  %t3 = load i32, ptr %v89, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr @"?let_go@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  call void @"??1Owner@@QEAA@XZ"(ptr %v87)
  ret i32 %t6
}

$"??$from@UWithTemplate@@U?$Gives@UWithTemplate@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from@UInner@@U?$Gives@UInner@@@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %v87 = alloca [16 x i8], align 8
  %v88 = alloca [1 x i8], align 1
  %v89 = alloca i32, align 4
  store i32 0, ptr @"?let_go@@3HA", align 4
  store ptr null, ptr %v87, align 8
  %t0 = getelementptr inbounds i8, ptr %v87, i64 8
  store i32 1, ptr %t0, align 4
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @"??B?$Gives@UInner@@@@QEBA?AUInner@@XZ"(ptr %v88, ptr sret([16 x i8]) align 8 %m0)
  %t1 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v87, i64 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  call void @"??1Owner@@QEAA@XZ"(ptr %m0)
  %t5 = load i32, ptr @"?let_go@@3HA", align 4
  store i32 %t5, ptr %v89, align 4
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @"??B?$Gives@UInner@@@@QEBA?AUInner@@XZ"(ptr %m2, ptr sret([16 x i8]) align 8 %m1)
  %t6 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %m1)
  %t7 = getelementptr inbounds i8, ptr %v87, i64 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  call void @"??1Owner@@QEAA@XZ"(ptr %m1)
  %t10 = load i32, ptr %v89, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load i32, ptr @"?let_go@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  call void @"??1Owner@@QEAA@XZ"(ptr %v87)
  ret i32 %t13
}

$"??$from@UInner@@U?$Gives@UInner@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from@UPlain@@U?$Gives@UInner@@@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %v87 = alloca [8 x i8], align 8
  %v88 = alloca [1 x i8], align 1
  %v89 = alloca i32, align 4
  store i32 0, ptr @"?let_go@@3HA", align 4
  store ptr null, ptr %v87, align 8
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @"??B?$Gives@UInner@@@@QEBA?AUInner@@XZ"(ptr %v88, ptr sret([16 x i8]) align 8 %m0)
  %t0 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %m0)
  call void @"??1Owner@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr @"?let_go@@3HA", align 4
  store i32 %t1, ptr %v89, align 4
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @"??B?$Gives@UInner@@@@QEBA?AUInner@@XZ"(ptr %m1, ptr sret([16 x i8]) align 8 %m2)
  %t2 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %m2)
  call void @"??1Owner@@QEAA@XZ"(ptr %m2)
  %t3 = load i32, ptr %v89, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr @"?let_go@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  call void @"??1Owner@@QEAA@XZ"(ptr %v87)
  ret i32 %t6
}

$"??$from@UPlain@@U?$Gives@UInner@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from@UInner@@U?$Lends@UInner@@@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v87 = alloca [16 x i8], align 8
  %v88 = alloca [16 x i8], align 8
  %v89 = alloca i32, align 4
  store i32 0, ptr @"?let_go@@3HA", align 4
  store ptr null, ptr %v87, align 8
  %t0 = getelementptr inbounds i8, ptr %v87, i64 8
  store i32 1, ptr %t0, align 4
  store ptr @"?object@@3HA", ptr %v87, align 8
  store ptr null, ptr %v88, align 8
  %t1 = getelementptr inbounds i8, ptr %v88, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = call ptr @"??B?$Lends@UInner@@@@QEBA$$QEAUInner@@XZ"(ptr %v88)
  %t3 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %v87, i64 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr @"?let_go@@3HA", align 4
  store i32 %t7, ptr %v89, align 4
  store ptr @"?object@@3HA", ptr %v87, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr null, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 1, ptr %t8, align 4
  %t9 = call ptr @"??B?$Lends@UInner@@@@QEBA$$QEAUInner@@XZ"(ptr %m0)
  %t10 = call ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %v87, i64 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 8
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %t11, align 4
  call void @"??1Owner@@QEAA@XZ"(ptr %m0)
  %t14 = load i32, ptr %v89, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = load i32, ptr @"?let_go@@3HA", align 4
  %t17 = add nsw i32 %t15, %t16
  call void @"??1Owner@@QEAA@XZ"(ptr %v88)
  call void @"??1Owner@@QEAA@XZ"(ptr %v87)
  ret i32 %t17
}

$"??$from@UInner@@U?$Lends@UInner@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??4Owner@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v22, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr null, ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load i32, ptr @"?let_go@@3HA", align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?let_go@@3HA", align 4
  br label %L2
L2:
  %t8 = load ptr, ptr %v22, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  store ptr %t8, ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??4Owner@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Owner@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr @"?let_go@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?let_go@@3HA", align 4
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Owner@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4FromBase@@QEAAAEAU0@AEBUBase@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store i32 50, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4FromBase@@QEAAAEAU0@AEBUBase@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4H@WithReference@@QEAAAEAU0@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 100, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?4H@WithReference@@QEAAAEAU0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??B?$Gives@UBoth@@@@QEBA?AUBoth@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 1, ptr %ret, align 4
  ret void
}

$"??B?$Gives@UBoth@@@@QEBA?AUBoth@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Counted@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 20
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Counted@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Keeps@UBoth@@@@QEBAAEBUBoth@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Keeps@UBoth@@@@QEBAAEBUBoth@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Counted@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Counted@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Lends@UBoth@@@@QEBA$$QEAUBoth@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Lends@UBoth@@@@QEBA$$QEAUBoth@@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$Gives@UPlain@@@@QEBA?AUPlain@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  store ptr null, ptr %ret, align 8
  ret void
}

$"??B?$Gives@UPlain@@@@QEBA?AUPlain@@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$Gives@UWithTemplate@@@@QEBA?AUWithTemplate@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  store ptr null, ptr %ret, align 8
  ret void
}

$"??B?$Gives@UWithTemplate@@@@QEBA?AUWithTemplate@@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$Gives@UInner@@@@QEBA?AUInner@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  store ptr null, ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 1, ptr %t0, align 4
  ret void
}

$"??B?$Gives@UInner@@@@QEBA?AUInner@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Lends@UInner@@@@QEBA$$QEAUInner@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Lends@UInner@@@@QEBA$$QEAUInner@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

