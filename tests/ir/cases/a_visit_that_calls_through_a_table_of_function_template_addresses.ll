target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??$code@D@@YAHAEAD@Z"(ptr %a0) {
L0:
  %v124 = alloca ptr, align 8
  store ptr %a0, ptr %v124, align 8
  %t0 = load ptr, ptr %v124, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 100, %t2
  ret i32 %t3
}

define dso_local i32 @"??$code@H@@YAHAEAH@Z"(ptr %a0) {
L0:
  %v126 = alloca ptr, align 8
  store ptr %a0, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 1000, %t1
  ret i32 %t2
}

define dso_local i32 @"??$code@F@@YAHAEAF@Z"(ptr %a0) {
L0:
  %v128 = alloca ptr, align 8
  store ptr %a0, ptr %v128, align 8
  %t0 = load ptr, ptr %v128, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = add nsw i32 10000, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v131 = alloca [24 x i8], align 8
  %v132 = alloca i32, align 4
  %v134 = alloca i32, align 4
  %v136 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v131, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v131, i8 0, i64 16, i1 false)
  store i32 7, ptr %v131, align 4
  %t0 = getelementptr inbounds i8, ptr %v131, i64 16
  %t1 = trunc i32 1 to i8
  store i8 %t1, ptr %t0, align 1
  %t2 = call i32 @"??$Visit@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %m0, ptr %v131)
  store i32 %t2, ptr %v132, align 4
  %t3 = trunc i32 3 to i16
  store i16 %t3, ptr %v131, align 2
  %t4 = getelementptr inbounds i8, ptr %v131, i64 16
  %t5 = trunc i32 2 to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = call i32 @"??$Visit@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %m1, ptr %v131)
  store i32 %t6, ptr %v134, align 4
  store ptr %v131, ptr %v136, align 8
  %t7 = load i32, ptr %v132, align 4
  %t8 = load i32, ptr %v134, align 4
  %t9 = mul nsw i32 %t8, 100000
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr %v136, align 8
  %t12 = call ptr @"??$Get@$01@?$Storage@DHF@@QEGBAAEB_PXZ"(ptr %t11)
  %t13 = load i16, ptr %t12, align 2
  %t14 = sext i16 %t13 to i32
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$Visit@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v115 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v119 = alloca i64, align 8
  store ptr %a0, ptr %v115, align 8
  store ptr %a1, ptr %v138, align 8
  %t0 = load ptr, ptr %v138, align 8
  %t1 = call i64 @"?GetIndex@?$Var@DHF@@QEBA_KXZ"(ptr %t0)
  %t2 = load ptr, ptr %v115, align 8
  %t3 = call ptr @"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t2)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t4 = load ptr, ptr %v138, align 8
  %t5 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t4)
  %t6 = call i32 @"??$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z"(i64 %t1, ptr %t3, ptr %m0, ptr %m1, ptr %t5)
  ret i32 %t6
}

$"??$Visit@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Visit@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v115 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v119 = alloca i64, align 8
  store ptr %a0, ptr %v115, align 8
  store ptr %a1, ptr %v138, align 8
  %t0 = load ptr, ptr %v138, align 8
  %t1 = call i64 @"?GetIndex@?$Var@DHF@@QEBA_KXZ"(ptr %t0)
  %t2 = load ptr, ptr %v115, align 8
  %t3 = call ptr @"??$Forward@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t2)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t4 = load ptr, ptr %v138, align 8
  %t5 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t4)
  %t6 = call i32 @"??$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z"(i64 %t1, ptr %t3, ptr %m0, ptr %m1, ptr %t5)
  ret i32 %t6
}

$"??$Visit@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$01@?$Storage@DHF@@QEGBAAEB_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$Get@$01@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %t0)
  ret ptr %t1
}

$"??$Get@$01@?$Storage@DHF@@QEGBAAEB_PXZ" = comdat any

define linkonce_odr dso_local i64 @"?GetIndex@?$Var@DHF@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i64
  ret i64 %t3
}

$"?GetIndex@?$Var@DHF@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z"(i64 %a0, ptr %a1, ptr %a2, ptr %a3, ptr %a4) comdat {
L0:
  %v100 = alloca i64, align 8
  %v101 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  store i64 %a0, ptr %v100, align 8
  store ptr %a1, ptr %v101, align 8
  store ptr %a2, ptr %v102, align 8
  store ptr %a3, ptr %v103, align 8
  store ptr %a4, ptr %v138, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v112 = getelementptr inbounds i8, ptr @"?Invokers@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4QBQ6AH14@ZB", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v112, i8 0, i64 24, i1 false)
  store ptr @"??$Apply@$0A@$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z", ptr %v112, align 8
  %t6 = getelementptr inbounds i8, ptr %v112, i64 8
  store ptr @"??$Apply@$00$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v112, i64 16
  store ptr @"??$Apply@$01$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z", ptr %t7, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA")
  br label %L3
L3:
  %t8 = load i64, ptr %v100, align 8
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr @"?Invokers@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4QBQ6AH14@ZB", i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load ptr, ptr %v101, align 8
  %t13 = call ptr @"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t12)
  %t14 = load ptr, ptr %v138, align 8
  %t15 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t14)
  %t16 = call i32 %t11(ptr %t13, ptr %t15)
  ret i32 %t16
}

$"??$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$Forward@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z"(i64 %a0, ptr %a1, ptr %a2, ptr %a3, ptr %a4) comdat {
L0:
  %v100 = alloca i64, align 8
  %v101 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  store i64 %a0, ptr %v100, align 8
  store ptr %a1, ptr %v101, align 8
  store ptr %a2, ptr %v102, align 8
  store ptr %a3, ptr %v103, align 8
  store ptr %a4, ptr %v138, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v112 = getelementptr inbounds i8, ptr @"?Invokers@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4QBQ6AH14@ZB", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v112, i8 0, i64 24, i1 false)
  store ptr @"??$Apply@$0A@$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z", ptr %v112, align 8
  %t6 = getelementptr inbounds i8, ptr %v112, i64 8
  store ptr @"??$Apply@$00$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v112, i64 16
  store ptr @"??$Apply@$01$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z", ptr %t7, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA")
  br label %L3
L3:
  %t8 = load i64, ptr %v100, align 8
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr @"?Invokers@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4QBQ6AH14@ZB", i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load ptr, ptr %v101, align 8
  %t13 = call ptr @"??$Forward@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t12)
  %t14 = load ptr, ptr %v138, align 8
  %t15 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t14)
  %t16 = call i32 %t11(ptr %t13, ptr %t15)
  ret i32 %t16
}

$"??$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$01@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Get@$01@?$Storage@DHF@@QEGAAAEA_PXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v133 = alloca ptr, align 8
  store ptr %a0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = call i32 @"??$code@D@@YAHAEAD@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Apply@$0A@$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v87 = alloca [1 x i64], align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v138, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v138, align 8
  %t2 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??$Cast@DHF@@YAAEAU?$Storage@DHF@@AEAU?$Var@DHF@@@Z"(ptr %t2)
  %t4 = call ptr @"??$Get@$0A@@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %t3)
  %t5 = call i32 @"lambda.2"(ptr %t0, ptr %t4)
  ret i32 %t5
}

$"??$Apply@$0A@$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v133 = alloca ptr, align 8
  store ptr %a0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = call i32 @"??$code@H@@YAHAEAH@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Apply@$00$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v87 = alloca [1 x i64], align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v138, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v138, align 8
  %t2 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??$Cast@DHF@@YAAEAU?$Storage@DHF@@AEAU?$Var@DHF@@@Z"(ptr %t2)
  %t4 = call ptr @"??$Get@$00@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %t3)
  %t5 = call i32 @"lambda.3"(ptr %t0, ptr %t4)
  ret i32 %t5
}

$"??$Apply@$00$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v133 = alloca ptr, align 8
  store ptr %a0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = call i32 @"??$code@F@@YAHAEAF@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Apply@$01$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v87 = alloca [1 x i64], align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v138, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v138, align 8
  %t2 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??$Cast@DHF@@YAAEAU?$Storage@DHF@@AEAU?$Var@DHF@@@Z"(ptr %t2)
  %t4 = call ptr @"??$Get@$01@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %t3)
  %t5 = call i32 @"lambda.4"(ptr %t0, ptr %t4)
  ret i32 %t5
}

$"??$Apply@$01$0A@V<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v135 = alloca ptr, align 8
  store ptr %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = call i32 @"??$code@D@@YAHAEAD@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Apply@$0A@$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v87 = alloca [1 x i64], align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v138, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v138, align 8
  %t2 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??$Cast@DHF@@YAAEAU?$Storage@DHF@@AEAU?$Var@DHF@@@Z"(ptr %t2)
  %t4 = call ptr @"??$Get@$0A@@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %t3)
  %t5 = call i32 @"lambda.5"(ptr %t0, ptr %t4)
  ret i32 %t5
}

$"??$Apply@$0A@$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v135 = alloca ptr, align 8
  store ptr %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = call i32 @"??$code@H@@YAHAEAH@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Apply@$00$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v87 = alloca [1 x i64], align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v138, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v138, align 8
  %t2 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??$Cast@DHF@@YAAEAU?$Storage@DHF@@AEAU?$Var@DHF@@@Z"(ptr %t2)
  %t4 = call ptr @"??$Get@$00@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %t3)
  %t5 = call i32 @"lambda.6"(ptr %t0, ptr %t4)
  ret i32 %t5
}

$"??$Apply@$00$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v135 = alloca ptr, align 8
  store ptr %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = call i32 @"??$code@F@@YAHAEAF@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$Apply@$01$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v87 = alloca [1 x i64], align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v138, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v138, align 8
  %t2 = call ptr @"??$Forward@AEAU?$Var@DHF@@@@YAAEAU?$Var@DHF@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??$Cast@DHF@@YAAEAU?$Storage@DHF@@AEAU?$Var@DHF@@@Z"(ptr %t2)
  %t4 = call ptr @"??$Get@$01@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %t3)
  %t5 = call i32 @"lambda.7"(ptr %t0, ptr %t4)
  ret i32 %t5
}

$"??$Apply@$01$0A@V<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@@YA?A_T$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAU?$Var@DHF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Cast@DHF@@YAAEAU?$Storage@DHF@@AEAU?$Var@DHF@@@Z"(ptr %a0) comdat {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  ret ptr %t0
}

$"??$Cast@DHF@@YAAEAU?$Storage@DHF@@AEAU?$Var@DHF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$0A@@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Get@$0A@@?$Storage@DHF@@QEGAAAEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$00@?$Storage@DHF@@QEGAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Get@$00@?$Storage@DHF@@QEGAAAEA_PXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?Invokers@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4QBQ6AH14@ZB" = comdat any

@"?Invokers@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4QBQ6AH14@ZB" = linkonce_odr dso_local global [24 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA" = comdat any

@"?$TSS0@?1???$VisitImpl@V<lambda_1>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_1>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?Invokers@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4QBQ6AH14@ZB" = comdat any

@"?Invokers@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4QBQ6AH14@ZB" = linkonce_odr dso_local global [24 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA" = comdat any

@"?$TSS0@?1???$VisitImpl@V<lambda_2>@?0??run@@YAHXZ@$0A@$00$01$0A@AEAU?$Var@DHF@@@@YA?A_T_K$$QEAV<lambda_2>@?0??run@@YAHXZ@$$QEAU?$Seq@_K$0A@$00$01@@$$QEAU?$Seq@_K$0A@@@AEAU?$Var@DHF@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

