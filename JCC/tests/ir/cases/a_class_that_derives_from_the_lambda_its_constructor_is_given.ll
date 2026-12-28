target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?make_single@@YA?AUptr_name@@Usv@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v142 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal zeroext i1 @"lambda.1"(ptr %closure) {
L0:
  %v142 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v142, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t4, 3
  ret i1 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v142 = alloca i32, align 4
  %v143 = alloca i32, align 4
  %v144 = alloca i8, align 1
  %v145 = alloca [32 x i8], align 8
  %v146 = alloca i32, align 4
  store i32 0, ptr %v142, align 4
  store i32 0, ptr %v143, align 4
  store ptr %v142, ptr %m0, align 8
  %t0 = call zeroext i1 @"??$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAH@Z"(ptr %m0, ptr %v143)
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v144, align 1
  store ptr %v142, ptr %m1, align 8
  %t2 = call ptr @"??0sv@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.0)
  %t3 = call ptr @"??0?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@Usv@@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v145, ptr %m2, ptr %m1)
  %t4 = call i32 @"??B?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEBA?AW4thread_state@@XZ"(ptr %v145)
  %t5 = icmp ule i32 %t4, 1
  %t6 = zext i1 %t5 to i32
  store i32 %t6, ptr %v146, align 4
  %t7 = load i8, ptr %v144, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 100
  %t11 = load i32, ptr %v142, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call ptr @"??R?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v145)
  %t15 = load i8, ptr %t14, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  %t19 = load i32, ptr %v146, align 4
  %t20 = add nsw i32 %t18, %t19
  call void @"??1?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v145)
  ret i32 %t20
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v136 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v136, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v135, align 8
  %t0 = load ptr, ptr %v136, align 8
  store i32 4, ptr %t0, align 4
  %t1 = load ptr, ptr %v135, align 8
  %t2 = call ptr @"??$fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t1)
  call void @"lambda.0"(ptr %t2)
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v135 = alloca ptr, align 8
  %v136 = alloca ptr, align 8
  %v139 = alloca [32 x i8], align 8
  %v140 = alloca i8, align 1
  store ptr %a0, ptr %v135, align 8
  store ptr %a1, ptr %v136, align 8
  %t0 = load ptr, ptr %v136, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v135, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call ptr @"??0sv@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.1)
  %t4 = call ptr @"??0?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@Usv@@$$QEAV<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV2?1??run@@YAHXZ@AEAH@Z@@Z"(ptr %v139, ptr %m1, ptr %m0)
  call void @"??R?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@XZ"(ptr %v139)
  %t5 = call i32 @"??B?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEBA?AW4thread_state@@XZ"(ptr %v139)
  %t6 = icmp eq i32 %t5, 3
  %t7 = zext i1 %t6 to i8
  store i8 %t7, ptr %v140, align 1
  %t8 = load i8, ptr %v140, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load ptr, ptr %v136, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp ne i32 %t11, 0
  br label %L2
L2:
  %t13 = phi i1 [ false, %L0 ], [ %t12, %L1 ]
  call void @"??1?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@XZ"(ptr %v139)
  ret i1 %t13
}

$"??$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0sv@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = sext i32 0 to i64
  store i64 %t4, ptr %t3, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v46, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i64, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = icmp ne i8 %t10, 0
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i64, ptr %t13, align 8
  %t15 = add i64 %t14, 1
  store i64 %t15, ptr %t13, align 8
  br label %L1
L3:
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0sv@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@Usv@@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v121, align 8
  store ptr %a1, ptr %v122, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v122, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  %t4 = load ptr, ptr %v121, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t4, i64 16, i1 false)
  %t5 = call i64 @"?make_single@@YA?AUptr_name@@Usv@@@Z"(ptr %m1)
  store i64 %t5, ptr %m0, align 8
  %t6 = load i64, ptr %m0, align 8
  %t7 = call ptr @"??0thread_base@@QEAA@P6AIPEAX@ZUptr_name@@@Z"(ptr %t3, ptr @"?entry_point@?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@CAIPEAX@Z", i64 %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = icmp eq ptr %t12, null
  %t14 = getelementptr inbounds i8, ptr %t12, i64 16
  %t15 = select i1 %t13, ptr null, ptr %t14
  %t16 = call i32 %t11(ptr %t15)
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@Usv@@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??B?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEBA?AW4thread_state@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??B?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEBA?AW4thread_state@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??R?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"?get@?$result_storage@V<lambda_2>@?1??run@@YAHXZ@$$V@@QEAAPEA_NXZ"(ptr %t1)
  ret ptr %t2
}

$"??R?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  ret void
}

$"??1?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@Usv@@$$QEAV<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV2?1??run@@YAHXZ@AEAH@Z@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v121, align 8
  store ptr %a1, ptr %v122, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v122, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 16, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  %t4 = load ptr, ptr %v121, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t4, i64 16, i1 false)
  %t5 = call i64 @"?make_single@@YA?AUptr_name@@Usv@@@Z"(ptr %m1)
  store i64 %t5, ptr %m0, align 8
  %t6 = load i64, ptr %m0, align 8
  %t7 = call ptr @"??0thread_base@@QEAA@P6AIPEAX@ZUptr_name@@@Z"(ptr %t3, ptr @"?entry_point@?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@CAIPEAX@Z", i64 %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = icmp eq ptr %t12, null
  %t14 = getelementptr inbounds i8, ptr %t12, i64 16
  %t15 = select i1 %t13, ptr null, ptr %t14
  %t16 = call i32 %t11(ptr %t15)
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@Usv@@$$QEAV<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV2?1??run@@YAHXZ@AEAH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??R?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??R?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEBA?AW4thread_state@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??B?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEBA?AW4thread_state@@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = getelementptr inbounds i8, ptr %t2, i64 16
  ret void
}

$"??1?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?entry_point@?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@CAIPEAX@Z"(ptr %a0) comdat {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 -16
  %t3 = select i1 %t1, ptr null, ptr %t2
  %t4 = call i32 @"?entry_point2@?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@AEAAIXZ"(ptr %t3)
  ret i32 0
}

$"?entry_point@?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@CAIPEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??0thread_base@@QEAA@P6AIPEAX@ZUptr_name@@@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %v102 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v101, align 8
  store i64 %a1, ptr %v102, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v101, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 12
  %t5 = load ptr, ptr %v102, align 8
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  store i32 %t9, ptr %t4, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0thread_base@@QEAA@P6AIPEAX@ZUptr_name@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$result_storage@V<lambda_2>@?1??run@@YAHXZ@$$V@@QEAAPEA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@?$result_storage@V<lambda_2>@?1??run@@YAHXZ@$$V@@QEAAPEA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?entry_point@?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@CAIPEAX@Z"(ptr %a0) comdat {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 -16
  %t3 = select i1 %t1, ptr null, ptr %t2
  %t4 = call i32 @"?entry_point2@?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@AEAAIXZ"(ptr %t3)
  ret i32 0
}

$"?entry_point@?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@CAIPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"?entry_point2@?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@AEAAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"?get@?$result_storage@V<lambda_2>@?1??run@@YAHXZ@$$V@@QEAAPEA_NXZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call zeroext i1 @"lambda.1"(ptr %t3)
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %t2, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 24
  store i32 3, ptr %t7, align 4
  ret i32 0
}

$"?entry_point2@?$named_thread@V<lambda_2>@?1??run@@YAHXZ@@@AEAAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?entry_point2@?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@AEAAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"lambda.2"(ptr %t0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  store i32 3, ptr %t2, align 4
  ret i32 0
}

$"?entry_point2@?$named_thread@V<lambda_1>@?1???$recover@V<lambda_1>@?1??run@@YAHXZ@@@YA_N$$QEAV1?1??run@@YAHXZ@AEAH@Z@@@AEAAIXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"PKG\00", align 1

@.str.1 = private unnamed_addr constant [9 x i8] c"LLVM JIT\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

