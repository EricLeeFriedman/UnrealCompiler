target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?global@@3HA" = dso_local global i32 4, align 4

define dso_local i32 @"?takes@@YAHU?$A@$MH00$MH01@@@Z"(i8 %a0) {
L0:
  %v37 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v37, align 1
  ret i32 3
}

define dso_local void @"?null@@YAXU?$A@$MPEAH0A@@@@Z"(i8 %a0) {
L0:
  %v39 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v39, align 1
  ret void
}

define dso_local i32 @"?held@@YAHU?$HeldBy@$2UHolds@@PEAHE?global@@3HAH02@@@@Z"(i8 %a0) {
L0:
  %v67 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v67, align 1
  ret i32 7
}

define dso_local i32 @"?boxed@@YAHU?$Box@$$BY02QEAH@@U?$Box@$$BY01$$CBH@@U?$Box@QEQS@@H@@U?$Box@Q8S@@EAAHXZ@@@Z"(i8 %a0, i8 %a1, i8 %a2, i8 %a3) {
L0:
  %v73 = alloca [1 x i8], align 1
  %v74 = alloca [1 x i8], align 1
  %v75 = alloca [1 x i8], align 1
  %v76 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v73, align 1
  store i8 %a1, ptr %v74, align 1
  store i8 %a2, ptr %v75, align 1
  store i8 %a3, ptr %v76, align 1
  ret i32 6
}

define dso_local i32 @"?length@@YAHAEBVtype_info@std@@@Z"(ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %a0, ptr %v78, align 8
  store i32 0, ptr %v80, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v78, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %v80, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = icmp ne i8 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v80, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v80, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v80, align 4
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$packed@D$0GB@$01@@YAHU?$A@$MD0GB@$MD01@@@Z"(i8 %t0)
  %t2 = icmp ne i32 %t1, 12
  br i1 %t2, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??$two@F$00$01@@YAHU?$A@$MF00$MF01@@@Z"(i8 %t3)
  %t5 = icmp ne i32 %t4, 2
  br i1 %t5, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t6 = call i8 @"??$make@H$00$01@@YA?AU?$A@$MH00$MH01@@XZ"()
  store i8 %t6, ptr %m2, align 1
  %t7 = load i8, ptr %m2, align 1
  %t8 = call i32 @"?takes@@YAHU?$A@$MH00$MH01@@@Z"(i8 %t7)
  %t9 = icmp ne i32 %t8, 3
  br i1 %t9, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t10 = load i8, ptr %m3, align 1
  call void @"?null@@YAXU?$A@$MPEAH0A@@@@Z"(i8 %t10)
  %t11 = call i32 @"??$at@D@?$Of@US@@@@SAHPEAUS@@D@Z"(ptr null, i8 99)
  %t12 = icmp ne i32 %t11, 1
  br i1 %t12, label %L8, label %L7
L7:
  %t13 = call i32 @"??$at@H@?$Of@US@@@@SAHPEAUS@@H@Z"(ptr null, i32 1)
  %t14 = icmp ne i32 %t13, 4
  br label %L8
L8:
  %t15 = phi i1 [ true, %L6 ], [ %t14, %L7 ]
  br i1 %t15, label %L9, label %L10
L9:
  ret i32 4
L10:
  %t16 = call i32 @"??$by@D@?$Of@US@@@@SAHP6AHUS@@@ZD@Z"(ptr null, i8 99)
  %t17 = icmp ne i32 %t16, 1
  br i1 %t17, label %L11, label %L12
L11:
  ret i32 5
L12:
  %t18 = load i8, ptr %m4, align 1
  %t19 = call i32 @"?held@@YAHU?$HeldBy@$2UHolds@@PEAHE?global@@3HAH02@@@@Z"(i8 %t18)
  %t20 = icmp ne i32 %t19, 7
  br i1 %t20, label %L14, label %L13
L13:
  %t21 = load i8, ptr %m5, align 1
  %t22 = load i8, ptr %m6, align 1
  %t23 = load i8, ptr %m7, align 1
  %t24 = load i8, ptr %m8, align 1
  %t25 = call i32 @"?boxed@@YAHU?$Box@$$BY02QEAH@@U?$Box@$$BY01$$CBH@@U?$Box@QEQS@@H@@U?$Box@Q8S@@EAAHXZ@@@Z"(i8 %t24, i8 %t23, i8 %t22, i8 %t21)
  %t26 = icmp ne i32 %t25, 6
  br label %L14
L14:
  %t27 = phi i1 [ true, %L12 ], [ %t26, %L13 ]
  br i1 %t27, label %L15, label %L16
L15:
  ret i32 6
L16:
  %t28 = call i32 @"?length@@YAHAEBVtype_info@std@@@Z"(ptr @"??_R0$$BY02H@8")
  %t29 = icmp ne i32 %t28, 8
  br i1 %t29, label %L18, label %L17
L17:
  %t30 = call i32 @"?length@@YAHAEBVtype_info@std@@@Z"(ptr @"??_R0$$BY03D@8")
  %t31 = icmp ne i32 %t30, 8
  br label %L18
L18:
  %t32 = phi i1 [ true, %L16 ], [ %t31, %L17 ]
  br i1 %t32, label %L19, label %L20
L19:
  ret i32 7
L20:
  %t33 = call i32 @"?length@@YAHAEBVtype_info@std@@@Z"(ptr @"??_R0$$A6AHUS@@@Z@8")
  %t34 = icmp ne i32 %t33, 13
  br i1 %t34, label %L21, label %L22
L21:
  ret i32 8
L22:
  %t35 = icmp eq ptr @"??_R0$$BY01H@8", @"??_R0$$BY01H@8"
  br i1 %t35, label %L23, label %L24
L23:
  br label %L25
L24:
  br label %L25
L25:
  %t36 = phi i32 [ 0, %L23 ], [ 9, %L24 ]
  ret i32 %t36
}

define linkonce_odr dso_local i32 @"??$packed@D$0GB@$01@@YAHU?$A@$MD0GB@$MD01@@@Z"(i8 %a0) comdat {
L0:
  %v24 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v24, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = sext i32 2 to i64
  %t3 = add i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$packed@D$0GB@$01@@YAHU?$A@$MD0GB@$MD01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$two@F$00$01@@YAHU?$A@$MF00$MF01@@@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$two@F$00$01@@YAHU?$A@$MF00$MF01@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$make@H$00$01@@YA?AU?$A@$MH00$MH01@@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$make@H$00$01@@YA?AU?$A@$MH00$MH01@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$at@D@?$Of@US@@@@SAHPEAUS@@D@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca i8, align 1
  store ptr %a0, ptr %v48, align 8
  store i8 %a1, ptr %v49, align 1
  %t0 = load ptr, ptr %v48, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = sext i32 0 to i64
  br label %L3
L3:
  %t3 = phi i64 [ 1, %L1 ], [ %t2, %L2 ]
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$at@D@?$Of@US@@@@SAHPEAUS@@D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$at@H@?$Of@US@@@@SAHPEAUS@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 %a1, ptr %v49, align 4
  %t0 = load ptr, ptr %v48, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = sext i32 0 to i64
  br label %L3
L3:
  %t3 = phi i64 [ 4, %L1 ], [ %t2, %L2 ]
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$at@H@?$Of@US@@@@SAHPEAUS@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by@D@?$Of@US@@@@SAHP6AHUS@@@ZD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca i8, align 1
  store ptr %a0, ptr %v54, align 8
  store i8 %a1, ptr %v55, align 1
  %t0 = load ptr, ptr %v54, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = sext i32 0 to i64
  br label %L3
L3:
  %t3 = phi i64 [ 1, %L1 ], [ %t2, %L2 ]
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$by@D@?$Of@US@@@@SAHP6AHUS@@@ZD@Z" = comdat any

@"??_7type_info@@6B@" = external constant ptr

$"??_R0$$BY02H@8" = comdat any

@"??_R0$$BY02H@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".$$BY02H\00" }, comdat

$"??_R0$$BY03D@8" = comdat any

@"??_R0$$BY03D@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".$$BY03D\00" }, comdat

$"??_R0$$A6AHUS@@@Z@8" = comdat any

@"??_R0$$A6AHUS@@@Z@8" = linkonce_odr global { ptr, ptr, [14 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [14 x i8] c".$$A6AHUS@@@Z\00" }, comdat

$"??_R0$$BY01H@8" = comdat any

@"??_R0$$BY01H@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".$$BY01H\00" }, comdat

