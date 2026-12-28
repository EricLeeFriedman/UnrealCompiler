target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca i32, align 4
  %v55 = alloca ptr, align 8
  %v57 = alloca { ptr, i32 }, align 8
  %v59 = alloca { ptr, i32 }, align 8
  store i32 4, ptr %v51, align 4
  store i32 9, ptr %v52, align 4
  %t0 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = call i32 @"?go@?$Hold@H$1?m@C1@@QEAAHH@Z@@SAHAEAUC1@@@Z"(ptr %v51)
  store i32 %t1, ptr %v53, align 4
  %t2 = load i32, ptr %v53, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = getelementptr inbounds i8, ptr %v52, i64 4
  %t5 = call i32 @"?go@?$Hold@F$1?m@C1@@QEAAHF@Z@@SAHAEAUC1@@@Z"(ptr %t4)
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v53, align 4
  %t7 = load i32, ptr %v53, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = call i32 @"??$ff@$1??$t@H@C1@@SAHH@Z@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v53, align 4
  %t11 = load i32, ptr %v53, align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = call i32 @"??$ff@$1??$t@H@C1@@SAHH@Z@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v53, align 4
  %t15 = load i32, ptr %v53, align 4
  %t16 = mul nsw i32 %t15, 3
  %t17 = call i32 @"??$ff@$1??$t@H@C1@@SAHH@Z@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v53, align 4
  store ptr @"?m@C1@@QEAAHH@Z", ptr %v55, align 8
  %t19 = load i32, ptr %v53, align 4
  %t20 = mul nsw i32 %t19, 3
  %t21 = load ptr, ptr %v55, align 8
  %t22 = call i32 %t21(ptr %v51, i32 1)
  %t23 = add nsw i32 %t20, %t22
  store i32 %t23, ptr %v53, align 4
  store { ptr, i32 } { ptr @"?z@C0@@QEAAHH@Z", i32 0 }, ptr %v57, align 8
  store { ptr, i32 } { ptr @"?m@C1@@QEAAHH@Z", i32 4 }, ptr %v59, align 8
  %t24 = load i32, ptr %v53, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = load { ptr, i32 }, ptr %v57, align 8
  %t27 = extractvalue { ptr, i32 } %t26, 0
  %t28 = extractvalue { ptr, i32 } %t26, 1
  %t29 = sext i32 %t28 to i64
  %t30 = getelementptr inbounds i8, ptr %v52, i64 %t29
  %t31 = call i32 %t27(ptr %t30, i32 1)
  %t32 = add nsw i32 %t25, %t31
  %t33 = load { ptr, i32 }, ptr %v59, align 8
  %t34 = extractvalue { ptr, i32 } %t33, 0
  %t35 = extractvalue { ptr, i32 } %t33, 1
  %t36 = sext i32 %t35 to i64
  %t37 = getelementptr inbounds i8, ptr %v52, i64 %t36
  %t38 = call i32 %t34(ptr %t37, i32 2)
  %t39 = add nsw i32 %t32, %t38
  ret i32 %t39
}

define linkonce_odr dso_local i32 @"?go@?$Hold@H$1?m@C1@@QEAAHH@Z@@SAHAEAUC1@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call i32 @"?m@C1@@QEAAHH@Z"(ptr %t0, i32 1)
  %t2 = add nsw i32 %t1, 23
  ret i32 %t2
}

$"?go@?$Hold@H$1?m@C1@@QEAAHH@Z@@SAHAEAUC1@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Hold@F$1?m@C1@@QEAAHF@Z@@SAHAEAUC1@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = trunc i32 1 to i16
  %t2 = call i32 @"?m@C1@@QEAAHF@Z"(ptr %t0, i16 %t1)
  %t3 = add nsw i32 %t2, 23
  ret i32 %t3
}

$"?go@?$Hold@F$1?m@C1@@QEAAHF@Z@@SAHAEAUC1@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ff@$1??$t@H@C1@@SAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$t@H@C1@@SAHH@Z"(i32 2)
  ret i32 %t0
}

$"??$ff@$1??$t@H@C1@@SAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@C1@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 14, %t1
  ret i32 %t2
}

$"?m@C1@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?z@C0@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?z@C0@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@C1@@QEAAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v14, align 2
  ret i32 13
}

$"?m@C1@@QEAAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@C1@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$t@H@C1@@SAHH@Z" = comdat any

