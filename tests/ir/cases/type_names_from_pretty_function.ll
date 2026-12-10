target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca i32, align 4
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %t0 = call i32 @"??$Sum@H@TypeName@@YAIXZ"()
  %t1 = call i32 @"??$Sum@UFWheel@Parts@Game@@@TypeName@@YAIXZ"()
  %t2 = mul i32 %t1, 3
  %t3 = add i32 %t0, %t2
  %t4 = call i32 @"??$Sum@U?$TPair@UInner@Outer@@H@Parts@Game@@@TypeName@@YAIXZ"()
  %t5 = mul i32 %t4, 5
  %t6 = add i32 %t3, %t5
  %t7 = call i32 @"??$Sum@UHidden@?A0x7FC3D3CA@@@TypeName@@YAIXZ"()
  %t8 = mul i32 %t7, 7
  %t9 = add i32 %t6, %t8
  %t10 = call i32 @"??$Sum@PEBD@TypeName@@YAIXZ"()
  %t11 = mul i32 %t10, 11
  %t12 = add i32 %t9, %t11
  %t13 = call i32 @"??$Sum@I@TypeName@@YAIXZ"()
  %t14 = mul i32 %t13, 13
  %t15 = add i32 %t12, %t14
  %t16 = call i32 @"??$Sum@W4EKind@Parts@Game@@@TypeName@@YAIXZ"()
  %t17 = mul i32 %t16, 17
  %t18 = add i32 %t15, %t17
  %t19 = call i32 @"??$Sum@_N@TypeName@@YAIXZ"()
  %t20 = mul i32 %t19, 19
  %t21 = add i32 %t18, %t20
  store i32 %t21, ptr %v66, align 4
  %t22 = call ptr @"??$Whole@U?$TPair@_N_J@Parts@Game@@@TypeName@@YAPEBDXZ"()
  store ptr %t22, ptr %v67, align 8
  store i32 0, ptr %v68, align 4
  br label %L1
L1:
  %t23 = load ptr, ptr %v67, align 8
  %t24 = load i32, ptr %v68, align 4
  %t25 = zext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i8, ptr %t26, align 1
  %t28 = sext i8 %t27 to i32
  %t29 = icmp ne i32 %t28, 0
  br i1 %t29, label %L2, label %L4
L2:
  %t30 = load ptr, ptr %v67, align 8
  %t31 = load i32, ptr %v68, align 4
  %t32 = zext i32 %t31 to i64
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i8, ptr %t33, align 1
  %t35 = load i32, ptr %v68, align 4
  %t36 = add i32 %t35, 3
  %t37 = zext i8 %t34 to i32
  %t38 = mul i32 %t37, %t36
  %t39 = load i32, ptr %v66, align 4
  %t40 = add i32 %t39, %t38
  store i32 %t40, ptr %v66, align 4
  br label %L3
L3:
  %t41 = load i32, ptr %v68, align 4
  %t42 = add i32 %t41, 1
  store i32 %t42, ptr %v68, align 4
  br label %L1
L4:
  %t43 = load i32, ptr %v66, align 4
  ret i32 %t43
}

define linkonce_odr dso_local i32 @"??$Sum@H@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @"??$GetTypeSubstr@H@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %v37)
  %t0 = mul i32 3, 1000
  %t1 = add i32 %t0, 105
  store i32 %t1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v42, align 4
  %t3 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %v37)
  %t4 = icmp ult i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %v37, i32 %t5)
  %t7 = load i32, ptr %v42, align 4
  %t8 = add i32 %t7, 1
  %t9 = zext i8 %t6 to i32
  %t10 = mul i32 %t9, %t8
  %t11 = load i32, ptr %v41, align 4
  %t12 = add i32 %t11, %t10
  store i32 %t12, ptr %v41, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v42, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v42, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v41, align 4
  ret i32 %t15
}

$"??$Sum@H@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@UFWheel@Parts@Game@@@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @"??$GetTypeSubstr@UFWheel@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %v37)
  %t0 = mul i32 19, 1000
  %t1 = add i32 %t0, 71
  store i32 %t1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v42, align 4
  %t3 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %v37)
  %t4 = icmp ult i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %v37, i32 %t5)
  %t7 = load i32, ptr %v42, align 4
  %t8 = add i32 %t7, 1
  %t9 = zext i8 %t6 to i32
  %t10 = mul i32 %t9, %t8
  %t11 = load i32, ptr %v41, align 4
  %t12 = add i32 %t11, %t10
  store i32 %t12, ptr %v41, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v42, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v42, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v41, align 4
  ret i32 %t15
}

$"??$Sum@UFWheel@Parts@Game@@@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@U?$TPair@UInner@Outer@@H@Parts@Game@@@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @"??$GetTypeSubstr@U?$TPair@UInner@Outer@@H@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %v37)
  %t0 = mul i32 32, 1000
  %t1 = add i32 %t0, 71
  store i32 %t1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v42, align 4
  %t3 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %v37)
  %t4 = icmp ult i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %v37, i32 %t5)
  %t7 = load i32, ptr %v42, align 4
  %t8 = add i32 %t7, 1
  %t9 = zext i8 %t6 to i32
  %t10 = mul i32 %t9, %t8
  %t11 = load i32, ptr %v41, align 4
  %t12 = add i32 %t11, %t10
  store i32 %t12, ptr %v41, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v42, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v42, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v41, align 4
  ret i32 %t15
}

$"??$Sum@U?$TPair@UInner@Outer@@H@Parts@Game@@@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@UHidden@?A0x7FC3D3CA@@@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @"??$GetTypeSubstr@UHidden@?A0x7FC3D3CA@@@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %v37)
  %t0 = mul i32 29, 1000
  %t1 = add i32 %t0, 40
  store i32 %t1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v42, align 4
  %t3 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %v37)
  %t4 = icmp ult i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %v37, i32 %t5)
  %t7 = load i32, ptr %v42, align 4
  %t8 = add i32 %t7, 1
  %t9 = zext i8 %t6 to i32
  %t10 = mul i32 %t9, %t8
  %t11 = load i32, ptr %v41, align 4
  %t12 = add i32 %t11, %t10
  store i32 %t12, ptr %v41, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v42, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v42, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v41, align 4
  ret i32 %t15
}

$"??$Sum@UHidden@?A0x7FC3D3CA@@@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@PEBD@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @"??$GetTypeSubstr@PEBD@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %v37)
  %t0 = mul i32 12, 1000
  %t1 = add i32 %t0, 99
  store i32 %t1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v42, align 4
  %t3 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %v37)
  %t4 = icmp ult i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %v37, i32 %t5)
  %t7 = load i32, ptr %v42, align 4
  %t8 = add i32 %t7, 1
  %t9 = zext i8 %t6 to i32
  %t10 = mul i32 %t9, %t8
  %t11 = load i32, ptr %v41, align 4
  %t12 = add i32 %t11, %t10
  store i32 %t12, ptr %v41, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v42, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v42, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v41, align 4
  ret i32 %t15
}

$"??$Sum@PEBD@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@I@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @"??$GetTypeSubstr@I@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %v37)
  %t0 = mul i32 12, 1000
  %t1 = add i32 %t0, 117
  store i32 %t1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v42, align 4
  %t3 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %v37)
  %t4 = icmp ult i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %v37, i32 %t5)
  %t7 = load i32, ptr %v42, align 4
  %t8 = add i32 %t7, 1
  %t9 = zext i8 %t6 to i32
  %t10 = mul i32 %t9, %t8
  %t11 = load i32, ptr %v41, align 4
  %t12 = add i32 %t11, %t10
  store i32 %t12, ptr %v41, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v42, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v42, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v41, align 4
  ret i32 %t15
}

$"??$Sum@I@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@W4EKind@Parts@Game@@@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @"??$GetTypeSubstr@W4EKind@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %v37)
  %t0 = mul i32 18, 1000
  %t1 = add i32 %t0, 71
  store i32 %t1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v42, align 4
  %t3 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %v37)
  %t4 = icmp ult i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %v37, i32 %t5)
  %t7 = load i32, ptr %v42, align 4
  %t8 = add i32 %t7, 1
  %t9 = zext i8 %t6 to i32
  %t10 = mul i32 %t9, %t8
  %t11 = load i32, ptr %v41, align 4
  %t12 = add i32 %t11, %t10
  store i32 %t12, ptr %v41, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v42, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v42, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v41, align 4
  ret i32 %t15
}

$"??$Sum@W4EKind@Parts@Game@@@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@_N@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @"??$GetTypeSubstr@_N@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %v37)
  %t0 = mul i32 4, 1000
  %t1 = add i32 %t0, 98
  store i32 %t1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v42, align 4
  %t3 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %v37)
  %t4 = icmp ult i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %v37, i32 %t5)
  %t7 = load i32, ptr %v42, align 4
  %t8 = add i32 %t7, 1
  %t9 = zext i8 %t6 to i32
  %t10 = mul i32 %t9, %t8
  %t11 = load i32, ptr %v41, align 4
  %t12 = add i32 %t11, %t10
  store i32 %t12, ptr %v41, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v42, align 4
  %t14 = add i32 %t13, 1
  store i32 %t14, ptr %v42, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v41, align 4
  ret i32 %t15
}

$"??$Sum@_N@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Whole@U?$TPair@_N_J@Parts@Game@@@TypeName@@YAPEBDXZ"() comdat {
L0:
  ret ptr @.str.0
}

$"??$Whole@U?$TPair@_N_J@Parts@Game@@@TypeName@@YAPEBDXZ" = comdat any

define linkonce_odr dso_local void @"??$GetTypeSubstr@H@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sext i32 1 to i64
  %t2 = sub i64 44, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t0, align 4
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i8 61)
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m1, ptr sret([16 x i8]) align 8 %m2, i8 93)
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i32 1)
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m3, ptr sret([16 x i8]) align 8 %m4, i32 1)
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m4, ptr sret([16 x i8]) align 8 %m5, i8 32)
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m5, ptr sret([16 x i8]) align 8 %ret, i8 32)
  ret void
}

$"??$GetTypeSubstr@H@TypeName@@YA?AUFSubstr@0@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Len@FSubstr@TypeName@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i8 @"??AFSubstr@TypeName@@QEBADI@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = zext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  ret i8 %t5
}

$"??AFSubstr@TypeName@@QEBADI@Z" = comdat any

define linkonce_odr dso_local void @"??$GetTypeSubstr@UFWheel@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.2, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sext i32 1 to i64
  %t2 = sub i64 60, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t0, align 4
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i8 61)
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m1, ptr sret([16 x i8]) align 8 %m2, i8 93)
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i32 1)
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m3, ptr sret([16 x i8]) align 8 %m4, i32 1)
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m4, ptr sret([16 x i8]) align 8 %m5, i8 32)
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m5, ptr sret([16 x i8]) align 8 %ret, i8 32)
  ret void
}

$"??$GetTypeSubstr@UFWheel@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ" = comdat any

define linkonce_odr dso_local void @"??$GetTypeSubstr@U?$TPair@UInner@Outer@@H@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.3, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sext i32 1 to i64
  %t2 = sub i64 73, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t0, align 4
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i8 61)
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m1, ptr sret([16 x i8]) align 8 %m2, i8 93)
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i32 1)
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m3, ptr sret([16 x i8]) align 8 %m4, i32 1)
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m4, ptr sret([16 x i8]) align 8 %m5, i8 32)
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m5, ptr sret([16 x i8]) align 8 %ret, i8 32)
  ret void
}

$"??$GetTypeSubstr@U?$TPair@UInner@Outer@@H@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ" = comdat any

define linkonce_odr dso_local void @"??$GetTypeSubstr@UHidden@?A0x7FC3D3CA@@@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.4, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sext i32 1 to i64
  %t2 = sub i64 70, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t0, align 4
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i8 61)
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m1, ptr sret([16 x i8]) align 8 %m2, i8 93)
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i32 1)
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m3, ptr sret([16 x i8]) align 8 %m4, i32 1)
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m4, ptr sret([16 x i8]) align 8 %m5, i8 32)
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m5, ptr sret([16 x i8]) align 8 %ret, i8 32)
  ret void
}

$"??$GetTypeSubstr@UHidden@?A0x7FC3D3CA@@@TypeName@@YA?AUFSubstr@0@XZ" = comdat any

define linkonce_odr dso_local void @"??$GetTypeSubstr@PEBD@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.5, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sext i32 1 to i64
  %t2 = sub i64 53, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t0, align 4
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i8 61)
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m1, ptr sret([16 x i8]) align 8 %m2, i8 93)
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i32 1)
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m3, ptr sret([16 x i8]) align 8 %m4, i32 1)
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m4, ptr sret([16 x i8]) align 8 %m5, i8 32)
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m5, ptr sret([16 x i8]) align 8 %ret, i8 32)
  ret void
}

$"??$GetTypeSubstr@PEBD@TypeName@@YA?AUFSubstr@0@XZ" = comdat any

define linkonce_odr dso_local void @"??$GetTypeSubstr@I@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.6, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sext i32 1 to i64
  %t2 = sub i64 53, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t0, align 4
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i8 61)
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m1, ptr sret([16 x i8]) align 8 %m2, i8 93)
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i32 1)
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m3, ptr sret([16 x i8]) align 8 %m4, i32 1)
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m4, ptr sret([16 x i8]) align 8 %m5, i8 32)
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m5, ptr sret([16 x i8]) align 8 %ret, i8 32)
  ret void
}

$"??$GetTypeSubstr@I@TypeName@@YA?AUFSubstr@0@XZ" = comdat any

define linkonce_odr dso_local void @"??$GetTypeSubstr@W4EKind@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.7, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sext i32 1 to i64
  %t2 = sub i64 59, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t0, align 4
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i8 61)
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m1, ptr sret([16 x i8]) align 8 %m2, i8 93)
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i32 1)
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m3, ptr sret([16 x i8]) align 8 %m4, i32 1)
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m4, ptr sret([16 x i8]) align 8 %m5, i8 32)
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m5, ptr sret([16 x i8]) align 8 %ret, i8 32)
  ret void
}

$"??$GetTypeSubstr@W4EKind@Parts@Game@@@TypeName@@YA?AUFSubstr@0@XZ" = comdat any

define linkonce_odr dso_local void @"??$GetTypeSubstr@_N@TypeName@@YA?AUFSubstr@0@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.8, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sext i32 1 to i64
  %t2 = sub i64 45, %t1
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t0, align 4
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %m1, i8 61)
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m1, ptr sret([16 x i8]) align 8 %m2, i8 93)
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m2, ptr sret([16 x i8]) align 8 %m3, i32 1)
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %m3, ptr sret([16 x i8]) align 8 %m4, i32 1)
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m4, ptr sret([16 x i8]) align 8 %m5, i8 32)
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m5, ptr sret([16 x i8]) align 8 %ret, i8 32)
  ret void
}

$"??$GetTypeSubstr@_N@TypeName@@YA?AUFSubstr@0@XZ" = comdat any

define linkonce_odr dso_local void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v25 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v25, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %t0)
  %t2 = icmp ugt i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = load i8, ptr %v25, align 1
  %t9 = sext i8 %t7 to i32
  %t10 = sext i8 %t8 to i32
  %t11 = icmp ne i32 %t9, %t10
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load ptr, ptr %this.addr, align 8
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %t13, ptr sret([16 x i8]) align 8 %m0, i32 1)
  %t14 = load i8, ptr %v25, align 1
  call void @"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %ret, i8 %t14)
  br label %L5
L4:
  %t15 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t15, i64 16, i1 false)
  br label %L5
L5:
  ret void
}

$"?PopFrontAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z" = comdat any

define linkonce_odr dso_local void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v29 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v29, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %t0)
  %t2 = icmp ugt i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %t5)
  %t7 = sub i32 %t6, 1
  %t8 = zext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = load i8, ptr %v29, align 1
  %t12 = sext i8 %t10 to i32
  %t13 = sext i8 %t11 to i32
  %t14 = icmp ne i32 %t12, %t13
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  br i1 %t15, label %L3, label %L4
L3:
  %t16 = load ptr, ptr %this.addr, align 8
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %t16, ptr sret([16 x i8]) align 8 %m0, i32 1)
  %t17 = load i8, ptr %v29, align 1
  call void @"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %ret, i8 %t17)
  br label %L5
L4:
  %t18 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t18, i64 16, i1 false)
  br label %L5
L5:
  ret void
}

$"?PopBackAllNot@FSubstr@TypeName@@QEBA?AU12@D@Z" = comdat any

define linkonce_odr dso_local void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v19, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr %ret, align 8
  %t5 = getelementptr inbounds i8, ptr %ret, i64 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %t6)
  %t8 = load i32, ptr %v19, align 4
  %t9 = sub i32 %t7, %t8
  store i32 %t9, ptr %t5, align 4
  ret void
}

$"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z" = comdat any

define linkonce_odr dso_local void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %t3)
  %t5 = load i32, ptr %v21, align 4
  %t6 = sub i32 %t4, %t5
  store i32 %t6, ptr %t2, align 4
  ret void
}

$"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z" = comdat any

define linkonce_odr dso_local void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v23 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v23, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %t0)
  %t2 = icmp ugt i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = load i8, ptr %v23, align 1
  %t9 = sext i8 %t7 to i32
  %t10 = sext i8 %t8 to i32
  %t11 = icmp eq i32 %t9, %t10
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load ptr, ptr %this.addr, align 8
  call void @"?PopFront@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %t13, ptr sret([16 x i8]) align 8 %m0, i32 1)
  %t14 = load i8, ptr %v23, align 1
  call void @"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %ret, i8 %t14)
  br label %L5
L4:
  %t15 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t15, i64 16, i1 false)
  br label %L5
L5:
  ret void
}

$"?PopFrontAll@FSubstr@TypeName@@QEBA?AU12@D@Z" = comdat any

define linkonce_odr dso_local void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %t0)
  %t2 = icmp ugt i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call i32 @"?Len@FSubstr@TypeName@@QEBAIXZ"(ptr %t5)
  %t7 = sub i32 %t6, 1
  %t8 = zext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = load i8, ptr %v27, align 1
  %t12 = sext i8 %t10 to i32
  %t13 = sext i8 %t11 to i32
  %t14 = icmp eq i32 %t12, %t13
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  br i1 %t15, label %L3, label %L4
L3:
  %t16 = load ptr, ptr %this.addr, align 8
  call void @"?PopBack@FSubstr@TypeName@@QEBA?AU12@H@Z"(ptr %t16, ptr sret([16 x i8]) align 8 %m0, i32 1)
  %t17 = load i8, ptr %v27, align 1
  call void @"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z"(ptr %m0, ptr sret([16 x i8]) align 8 %ret, i8 %t17)
  br label %L5
L4:
  %t18 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t18, i64 16, i1 false)
  br label %L5
L5:
  ret void
}

$"?PopBackAll@FSubstr@TypeName@@QEBA?AU12@D@Z" = comdat any

@.str.0 = private unnamed_addr constant [72 x i8] c"const char *TypeName::Whole() [T = Game::Parts::TPair<bool, long long>]\00", align 1

@.str.1 = private unnamed_addr constant [44 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = int]\00", align 1

@.str.2 = private unnamed_addr constant [60 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = Game::Parts::FWheel]\00", align 1

@.str.3 = private unnamed_addr constant [73 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = Game::Parts::TPair<Outer::Inner>]\00", align 1

@.str.4 = private unnamed_addr constant [70 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = (anonymous namespace)::Hidden]\00", align 1

@.str.5 = private unnamed_addr constant [53 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = const char *]\00", align 1

@.str.6 = private unnamed_addr constant [53 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = unsigned int]\00", align 1

@.str.7 = private unnamed_addr constant [59 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = Game::Parts::EKind]\00", align 1

@.str.8 = private unnamed_addr constant [45 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = bool]\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

