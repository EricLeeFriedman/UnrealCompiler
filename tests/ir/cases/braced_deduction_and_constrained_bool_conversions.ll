target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [12 x i8], align 4
  %v55 = alloca i32, align 4
  %v56 = alloca [1 x i8], align 1
  %v57 = alloca [1 x i8], align 1
  %v58 = alloca [1 x i8], align 1
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 2, ptr %m1, align 4
  %t0 = call ptr @"??$?0UX@@UY@@@?$Q@UX@@UY@@@@QEAA@$$QEAUX@@$$QEAUY@@@Z"(ptr %v53, ptr %m0, ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 3, ptr %m2, align 4
  call void @"??$make@U?$Q@UX@@UY@@@@UX@@@@YA?A_P$$QEAU?$Q@UX@@UY@@@@$$QEAUX@@@Z"(ptr sret([12 x i8]) align 4 %v54, ptr %v53, ptr %m2)
  %t1 = trunc i64 12 to i32
  %t2 = load i32, ptr %v54, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr %v54, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %v55, align 4
  %t9 = call zeroext i1 @"??B?$View@$00@@QEAA_NXZ"(ptr %v56)
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load i32, ptr %v55, align 4
  %t11 = add nsw i32 %t10, 1000
  store i32 %t11, ptr %v55, align 4
  br label %L2
L2:
  %t12 = call zeroext i1 @"??B?$View@$01@@QEAA_NXZ"(ptr %v57)
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load i32, ptr %v55, align 4
  %t14 = add nsw i32 %t13, 2000
  store i32 %t14, ptr %v55, align 4
  br label %L4
L4:
  %t15 = call zeroext i1 @"??B?$View@$01@@QEBA_NXZ"(ptr %v58)
  %t16 = xor i1 %t15, true
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = load i32, ptr %v55, align 4
  %t18 = add nsw i32 %t17, 4000
  store i32 %t18, ptr %v55, align 4
  br label %L6
L6:
  %t19 = call zeroext i1 @"??BBoth@@QEAA_NXZ"(ptr %v59)
  br i1 %t19, label %L7, label %L8
L7:
  %t20 = load i32, ptr %v55, align 4
  %t21 = add nsw i32 %t20, 8000
  store i32 %t21, ptr %v55, align 4
  br label %L8
L8:
  %t22 = call zeroext i1 @"??BBoth@@QEBA_NXZ"(ptr %v60)
  %t23 = xor i1 %t22, true
  br i1 %t23, label %L9, label %L10
L9:
  %t24 = load i32, ptr %v55, align 4
  %t25 = add nsw i32 %t24, 16000
  store i32 %t25, ptr %v55, align 4
  br label %L10
L10:
  %t26 = load i32, ptr %v55, align 4
  %t27 = srem i32 %t26, 251
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??$?0UX@@UY@@@?$Q@UX@@UY@@@@QEAA@$$QEAUX@@$$QEAUY@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 4, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UX@@UY@@@?$Q@UX@@UY@@@@QEAA@$$QEAUX@@$$QEAUY@@@Z" = comdat any

define linkonce_odr dso_local void @"??$make@U?$Q@UX@@UY@@@@UX@@@@YA?A_P$$QEAU?$Q@UX@@UY@@@@$$QEAUX@@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = call ptr @"??$?0U?$Q@UX@@UY@@@@UX@@@?$Q@U?$Q@UX@@UY@@@@UX@@@@QEAA@$$QEAU?$Q@UX@@UY@@@@$$QEAUX@@@Z"(ptr %ret, ptr %t0, ptr %t1)
  ret void
}

$"??$make@U?$Q@UX@@UY@@@@UX@@@@YA?A_P$$QEAU?$Q@UX@@UY@@@@$$QEAUX@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$View@$00@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??B?$View@$00@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$View@$01@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??B?$View@$01@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$View@$01@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??B?$View@$01@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BBoth@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BBoth@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BBoth@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??BBoth@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$Q@UX@@UY@@@@UX@@@?$Q@U?$Q@UX@@UY@@@@UX@@@@QEAA@$$QEAU?$Q@UX@@UY@@@@$$QEAUX@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 4, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0U?$Q@UX@@UY@@@@UX@@@?$Q@U?$Q@UX@@UY@@@@UX@@@@QEAA@$$QEAU?$Q@UX@@UY@@@@$$QEAUX@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

