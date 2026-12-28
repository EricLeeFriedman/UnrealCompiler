target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHAEBUSet@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  store i32 0, ptr %v48, align 4
  %t0 = load ptr, ptr %v46, align 8
  call void @"?begin@Set@@QEBA?AUIt@1@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m0)
  call void @"?end@Set@@QEBA?AUIt@1@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m1)
  br label %L1
L1:
  %t1 = call zeroext i1 @"??9It@Set@@QEBA_NAEBU01@@Z"(ptr %m0, ptr %m1)
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call ptr @"??DIt@Set@@QEBAAEBU?$Ptr@UComp@@@@XZ"(ptr %m0)
  %t3 = call ptr @"??B?$Ptr@UComp@@@@QEBAPEAUComp@@XZ"(ptr %t2)
  store ptr %t3, ptr %v49, align 8
  %t4 = load ptr, ptr %v49, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L5, label %L6
L5:
  %t6 = load ptr, ptr %v49, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v48, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v48, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t10 = call ptr @"??EIt@Set@@QEAAAEAU01@XZ"(ptr %m0)
  br label %L1
L4:
  %t11 = load ptr, ptr %v46, align 8
  store ptr %t11, ptr %m2, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 24
  store ptr %t12, ptr %m3, align 8
  br label %L7
L7:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = load ptr, ptr %m3, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L8, label %L10
L8:
  %t16 = load ptr, ptr %m2, align 8
  %t17 = call ptr @"??B?$Ptr@UComp@@@@QEBAPEAUComp@@XZ"(ptr %t16)
  store ptr %t17, ptr %v50, align 8
  %t18 = load ptr, ptr %v50, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t20 = phi i32 [ 1000, %L11 ], [ 0, %L12 ]
  %t21 = load i32, ptr %v48, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v48, align 4
  br label %L9
L9:
  %t23 = load ptr, ptr %m2, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  store ptr %t24, ptr %m2, align 8
  br label %L7
L10:
  %t25 = load i32, ptr %v48, align 4
  ret i32 %t25
}

define dso_local i32 @"?sum2@@YAHAEBUByValue@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v51 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  store i32 0, ptr %v53, align 4
  %t0 = load ptr, ptr %v51, align 8
  call void @"?begin@ByValue@@QEBA?AUIt@1@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m0)
  call void @"?end@ByValue@@QEBA?AUIt@1@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m1)
  br label %L1
L1:
  %t1 = call zeroext i1 @"??9It@ByValue@@QEBA_NAEBU01@@Z"(ptr %m0, ptr %m1)
  br i1 %t1, label %L2, label %L4
L2:
  call void @"??DIt@ByValue@@QEBA?AU?$Ptr@UComp@@@@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %m2)
  %t2 = call ptr @"??B?$Ptr@UComp@@@@QEBAPEAUComp@@XZ"(ptr %m2)
  store ptr %t2, ptr %v54, align 8
  %t3 = load ptr, ptr %v54, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v53, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v53, align 4
  br label %L3
L3:
  %t7 = call ptr @"??EIt@ByValue@@QEAAAEAU01@XZ"(ptr %m0)
  br label %L1
L4:
  %t8 = load i32, ptr %v53, align 4
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [32 x i8], align 8
  %v59 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  store i32 3, ptr %v56, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 40, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 8, i1 false)
  store ptr %v56, ptr %v58, align 8
  %t0 = getelementptr inbounds i8, ptr %v58, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 8, i1 false)
  store ptr null, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v58, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  store ptr %v57, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v58, i64 24
  store i32 3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 8, i1 false)
  store ptr %v57, ptr %v59, align 8
  %t3 = getelementptr inbounds i8, ptr %v59, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 8, i1 false)
  store ptr %v57, ptr %t3, align 8
  %t4 = call i32 @"?sum@@YAHAEBUSet@@@Z"(ptr %v58)
  %t5 = call i32 @"?sum2@@YAHAEBUByValue@@@Z"(ptr %v59)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"?begin@Set@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"?begin@Set@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@Set@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  store ptr %t6, ptr %ret, align 8
  ret void
}

$"?end@Set@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@Set@@QEBA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t1, %t3
  ret i1 %t4
}

$"??9It@Set@@QEBA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DIt@Set@@QEBAAEBU?$Ptr@UComp@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??DIt@Set@@QEBAAEBU?$Ptr@UComp@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Ptr@UComp@@@@QEBAPEAUComp@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Ptr@UComp@@@@QEBAPEAUComp@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@Set@@QEAAAEAU01@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??EIt@Set@@QEAAAEAU01@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@ByValue@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"?begin@ByValue@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@ByValue@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %ret, align 8
  ret void
}

$"?end@ByValue@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@ByValue@@QEBA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t1, %t3
  ret i1 %t4
}

$"??9It@ByValue@@QEBA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local void @"??DIt@ByValue@@QEBA?AU?$Ptr@UComp@@@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t1, i64 8, i1 false)
  ret void
}

$"??DIt@ByValue@@QEBA?AU?$Ptr@UComp@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@ByValue@@QEAAAEAU01@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??EIt@ByValue@@QEAAAEAU01@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

