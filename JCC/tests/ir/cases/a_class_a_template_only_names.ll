target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$in_function@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$in_function@M@@YAHM@Z"(float 0x4000000000000000)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?in_member@?$Holder@H@@QEAAHXZ"(ptr %v75)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?in_lambda@?$Holder@H@@QEAAHXZ"(ptr %v75)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$of_known@H@@YAHH@Z"(i32 0)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$defined_here@H@@YAHH@Z"(i32 0)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$stat@UFallback@@UGroup@@@@YAHPEBDI@Z"(ptr @.str.0, i32 1)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$in_function@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = call i32 @"??$stat@UFallback@@UGroup@@@@YAHPEBDI@Z"(ptr @.str.1, i32 1)
  %t1 = load i32, ptr %v49, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$in_function@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_function@M@@YAHM@Z"(float %a0) comdat {
L0:
  %v49 = alloca float, align 4
  store float %a0, ptr %v49, align 4
  %t0 = call i32 @"??$stat@UFallback@@UGroup@@@@YAHPEBDI@Z"(ptr @.str.1, i32 1)
  %t1 = load float, ptr %v49, align 4
  %t2 = fptosi float %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$in_function@M@@YAHM@Z" = comdat any

define linkonce_odr dso_local i32 @"?in_member@?$Holder@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??$stat@UFallback@@UGroup@@@@YAHPEBDI@Z"(ptr @.str.2, i32 1)
  ret i32 %t0
}

$"?in_member@?$Holder@H@@QEAAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??$stat@UFallback@@UGroup@@@@YAHPEBDI@Z"(ptr @.str.3, i32 1)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?in_lambda@?$Holder@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v60 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v60)
  ret i32 %t1
}

$"?in_lambda@?$Holder@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of_known@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = call i32 @"??$stat@UTag_Known@@UGroup@@@@YAHPEBDI@Z"(ptr @.str.4, i32 1)
  ret i32 %t0
}

$"??$of_known@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$defined_here@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  %t0 = call i32 @"??$stat@UTag_Here@?1???$defined_here@H@@YAHH@Z@UGroup@@@@YAHPEBDI@Z"(ptr @.str.5, i32 1)
  ret i32 %t0
}

$"??$defined_here@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$stat@UFallback@@UGroup@@@@YAHPEBDI@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = call i32 @"?number@Fallback@@SAHXZ"()
  %t1 = call i32 @"?number@Group@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v33, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  %t9 = load i32, ptr %v34, align 4
  %t10 = add i32 %t8, %t9
  ret i32 %t10
}

$"??$stat@UFallback@@UGroup@@@@YAHPEBDI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$stat@UTag_Known@@UGroup@@@@YAHPEBDI@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = call i32 @"?number@Tag_Known@@SAHXZ"()
  %t1 = call i32 @"?number@Group@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v33, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  %t9 = load i32, ptr %v34, align 4
  %t10 = add i32 %t8, %t9
  ret i32 %t10
}

$"??$stat@UTag_Known@@UGroup@@@@YAHPEBDI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$stat@UTag_Here@?1???$defined_here@H@@YAHH@Z@UGroup@@@@YAHPEBDI@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = call i32 @"?number@Tag_Here@?1???$defined_here@H@@YAHH@Z@SAHXZ"()
  %t1 = call i32 @"?number@Group@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v33, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  %t9 = load i32, ptr %v34, align 4
  %t10 = add i32 %t8, %t9
  ret i32 %t10
}

$"??$stat@UTag_Here@?1???$defined_here@H@@YAHH@Z@UGroup@@@@YAHPEBDI@Z" = comdat any

define linkonce_odr dso_local i32 @"?number@Fallback@@SAHXZ"() comdat {
L0:
  ret i32 100
}

$"?number@Fallback@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?number@Group@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?number@Group@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?number@Tag_Known@@SAHXZ"() comdat {
L0:
  ret i32 1000
}

$"?number@Tag_Known@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?number@Tag_Here@?1???$defined_here@H@@YAHH@Z@SAHXZ"() comdat {
L0:
  ret i32 50
}

$"?number@Tag_Here@?1???$defined_here@H@@YAHH@Z@SAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [5 x i8] c"Four\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"One\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"Two\00", align 1

@.str.3 = private unnamed_addr constant [6 x i8] c"Three\00", align 1

@.str.4 = private unnamed_addr constant [6 x i8] c"Known\00", align 1

@.str.5 = private unnamed_addr constant [5 x i8] c"Here\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

