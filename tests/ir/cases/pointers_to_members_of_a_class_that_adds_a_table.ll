target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?sizes@@YA_KXZ"() {
L0:
  %t0 = sext i32 100 to i64
  %t1 = mul i64 16, %t0
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = add i64 %t1, %t3
  %t5 = add i64 %t4, 16
  ret i64 %t5
}

define dso_local i32 @"?by@@YAHPEAUTable@@P81@EAAHH@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load { ptr, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32 } %t2, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = call i32 %t3(ptr %t6, i32 3)
  ret i32 %t7
}

define dso_local i32 @"?use@@YAHPEAUTable@@_N@Z"(ptr %a0, i1 zeroext %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i8, align 1
  store ptr %a0, ptr %v33, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v34, align 1
  %t1 = load i8, ptr %v34, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi { ptr, i32 } [ { ptr @"??_9Table@@$B7AA", i32 0 }, %L1 ], [ { ptr @"?g@Table@@QEAAHH@Z", i32 0 }, %L2 ]
  store { ptr, i32 } %t3, ptr %m0, align 8
  %t4 = load ptr, ptr %v33, align 8
  %t5 = call i32 @"?by@@YAHPEAUTable@@P81@EAAHH@Z@Z"(ptr %t4, ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?from_base@@YAHPEAUBelow@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v38 = alloca { ptr, i32 }, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?get@Plain@@QEBAHXZ", 0
  %t1 = extractvalue { ptr, i32 } %t0, 0
  %t2 = extractvalue { ptr, i32 } %t0, 1
  %t3 = add i32 %t2, 8
  %t4 = insertvalue { ptr, i32 } %t0, i32 %t3, 1
  %t5 = icmp eq ptr %t1, null
  %t6 = select i1 %t5, { ptr, i32 } zeroinitializer, { ptr, i32 } %t4
  store { ptr, i32 } %t6, ptr %v38, align 8
  %t7 = load ptr, ptr %v36, align 8
  %t8 = load { ptr, i32 }, ptr %v38, align 8
  %t9 = extractvalue { ptr, i32 } %t8, 0
  %t10 = extractvalue { ptr, i32 } %t8, 1
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  %t13 = call i32 %t9(ptr %t12)
  ret i32 %t13
}

define dso_local i32 @"?held@@YAHPEAUTable@@@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call i32 @"?run@?$Holder@$H??_9Table@@$B7AAA@@@SAHPEAUTable@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v46, align 8
  %t3 = call i32 @"?run@?$Holder@$H?g@Table@@QEAAHH@ZA@@@SAHPEAUTable@@@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i64 @"?inside@@YA_KXZ"() {
L0:
  ret i64 32
}

define dso_local void @"??1Table@@UEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Table@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  ret void
}

define dso_local i32 @"?v@Self@@UEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v57 = alloca [16 x i8], align 8
  %v58 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v57, i64 8
  store ptr @"??_7Table@@6B@", ptr %v57, align 8
  store ptr @"??_7Below@@6B@", ptr %v57, align 8
  %t1 = getelementptr inbounds i8, ptr %v57, i64 8
  store i32 40, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v57, i64 12
  store i32 7, ptr %t2, align 4
  %t3 = icmp eq i32 0, -1
  %t4 = add i32 0, 8
  %t5 = select i1 %t3, i32 -1, i32 %t4
  store i32 %t5, ptr %v58, align 4
  %t6 = call i64 @"?sizes@@YA_KXZ"()
  %t7 = call i64 @"?inside@@YA_KXZ"()
  %t8 = add i64 %t6, %t7
  %t9 = trunc i64 %t8 to i32
  store { ptr, i32 } { ptr @"??_9Table@@$B7AA", i32 0 }, ptr %m0, align 8
  %t10 = call i32 @"?by@@YAHPEAUTable@@P81@EAAHH@Z@Z"(ptr %v57, ptr %m0)
  %t11 = mul nsw i32 %t10, 3
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?use@@YAHPEAUTable@@_N@Z"(ptr %v57, i1 zeroext true)
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?use@@YAHPEAUTable@@_N@Z"(ptr %v57, i1 zeroext false)
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?from_base@@YAHPEAUBelow@@@Z"(ptr %v57)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?held@@YAHPEAUTable@@@Z"(ptr %v57)
  %t22 = add nsw i32 %t20, %t21
  %t23 = load i32, ptr %v58, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = getelementptr inbounds i8, ptr %v57, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t22, %t26
  call void @"??1Table@@UEAA@XZ"(ptr %v57)
  ret i32 %t27
}

define linkonce_odr dso_local i32 @"?g@Table@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t0, %t3
  ret i32 %t4
}

$"?g@Table@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Plain@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Plain@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@?$Holder@$H??_9Table@@$B7AAA@@@SAHPEAUTable@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = extractvalue { ptr, i32 } { ptr @"??_9Table@@$B7AA", i32 0 }, 0
  %t2 = extractvalue { ptr, i32 } { ptr @"??_9Table@@$B7AA", i32 0 }, 1
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = call i32 %t1(ptr %t4, i32 5)
  ret i32 %t5
}

$"?run@?$Holder@$H??_9Table@@$B7AAA@@@SAHPEAUTable@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@?$Holder@$H?g@Table@@QEAAHH@ZA@@@SAHPEAUTable@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = extractvalue { ptr, i32 } { ptr @"?g@Table@@QEAAHH@Z", i32 0 }, 0
  %t2 = extractvalue { ptr, i32 } { ptr @"?g@Table@@QEAAHH@Z", i32 0 }, 1
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = call i32 %t1(ptr %t4, i32 5)
  ret i32 %t5
}

$"?run@?$Holder@$H?g@Table@@QEAAHH@ZA@@@SAHPEAUTable@@@Z" = comdat any

@"??_7Table@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GTable@@UEAAPEAXI@Z", ptr @"?f@Table@@UEAAHH@Z"], comdat, align 8

$"??_7Table@@6B@" = comdat any

@"??_7Below@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBelow@@UEAAPEAXI@Z", ptr @"?f@Table@@UEAAHH@Z"], comdat, align 8

$"??_7Below@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GTable@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Table@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GTable@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBelow@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Table@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBelow@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Table@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?f@Table@@UEAAHH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_9Table@@$B7AA" = comdat any

define linkonce_odr dso_local void @"??_9Table@@$B7AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 1
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

