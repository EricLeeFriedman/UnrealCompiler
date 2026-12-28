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
  %t7 = call i32 @"??$Sum@UHidden@?A0x74C3D617@@@TypeName@@YAIXZ"()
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 @.const.0, i64 16, i1 false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 @.const.1, i64 16, i1 false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 @.const.2, i64 16, i1 false)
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

define linkonce_odr dso_local i32 @"??$Sum@UHidden@?A0x74C3D617@@@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 @.const.3, i64 16, i1 false)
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

$"??$Sum@UHidden@?A0x74C3D617@@@TypeName@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@PEBD@TypeName@@YAIXZ"() comdat {
L0:
  %v37 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 @.const.4, i64 16, i1 false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 @.const.5, i64 16, i1 false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 @.const.6, i64 16, i1 false)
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
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 @.const.7, i64 16, i1 false)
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
  ret ptr @.str.8
}

$"??$Whole@U?$TPair@_N_J@Parts@Game@@@TypeName@@YAPEBDXZ" = comdat any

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

@.str.0 = private unnamed_addr constant [44 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = int]\00", align 1

@.str.1 = private unnamed_addr constant [60 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = Game::Parts::FWheel]\00", align 1

@.str.2 = private unnamed_addr constant [73 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = Game::Parts::TPair<Outer::Inner>]\00", align 1

@.str.3 = private unnamed_addr constant [70 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = (anonymous namespace)::Hidden]\00", align 1

@.str.4 = private unnamed_addr constant [53 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = const char *]\00", align 1

@.str.5 = private unnamed_addr constant [53 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = unsigned int]\00", align 1

@.str.6 = private unnamed_addr constant [59 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = Game::Parts::EKind]\00", align 1

@.str.7 = private unnamed_addr constant [45 x i8] c"FSubstr TypeName::GetTypeSubstr() [T = bool]\00", align 1

@.str.8 = private unnamed_addr constant [72 x i8] c"const char *TypeName::Whole() [T = Game::Parts::TPair<bool, long long>]\00", align 1

@.const.0 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.0, i64 39), [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@.const.1 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.1, i64 39), [8 x i8] c"\13\00\00\00\00\00\00\00" }>, align 8

@.const.2 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.2, i64 39), [8 x i8] c" \00\00\00\00\00\00\00" }>, align 8

@.const.3 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.3, i64 39), [8 x i8] c"\1D\00\00\00\00\00\00\00" }>, align 8

@.const.4 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.4, i64 39), [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8

@.const.5 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.5, i64 39), [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8

@.const.6 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.6, i64 39), [8 x i8] c"\12\00\00\00\00\00\00\00" }>, align 8

@.const.7 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.7, i64 39), [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

