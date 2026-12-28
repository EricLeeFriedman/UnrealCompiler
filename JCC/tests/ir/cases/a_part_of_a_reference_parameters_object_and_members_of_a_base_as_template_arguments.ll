target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gs@@3US@@A" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"?ga@@3PAHA" = dso_local global [4 x i32] [i32 7, i32 8, i32 9, i32 10], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca [16 x i8], align 4
  %v70 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v69, i64 4
  store i32 1, ptr %v69, align 4
  %t1 = getelementptr inbounds i8, ptr %v69, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v69, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v69, i64 12
  store i32 4, ptr %t3, align 4
  %t4 = call i32 @"??$r@$1?ga@@3PAHA@@YAHXZ"()
  %t5 = call i32 @"??$t@$1?gs@@3US@@A@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v70, align 4
  %t8 = call i32 @"??$c5@$03@@YAHAEBUD@@@Z"(ptr %v69)
  %t9 = mul nsw i32 %t8, 5
  %t10 = call i32 @"??$c5@$07@@YAHAEBUD@@@Z"(ptr %v69)
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$c6@$MPEQD@@H07@@YAHAEBUD@@@Z"(ptr %v69)
  %t14 = mul nsw i32 %t13, 11
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v70, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v70, align 4
  %t18 = getelementptr inbounds i8, ptr %v69, i64 4
  %t19 = call i32 @"??$c7@$1??RB@@QEBAHD@Z@@YAHAEBUB@@@Z"(ptr %t18)
  %t20 = getelementptr inbounds i8, ptr %v69, i64 4
  %t21 = call i32 @"??$c8@$1??RB@@QEBAHH@Z@@YAHAEBUB@@@Z"(ptr %t20)
  %t22 = mul nsw i32 %t21, 13
  %t23 = add nsw i32 %t19, %t22
  %t24 = getelementptr inbounds i8, ptr %v69, i64 4
  %t25 = call i32 @"??$c7@$1??HB@@QEBAHD@Z@@YAHAEBUB@@@Z"(ptr %t24)
  %t26 = mul nsw i32 %t25, 17
  %t27 = add nsw i32 %t23, %t26
  %t28 = getelementptr inbounds i8, ptr %v69, i64 4
  %t29 = call i32 @"??$c8@$1??HB@@QEBAHH@Z@@YAHAEBUB@@@Z"(ptr %t28)
  %t30 = mul nsw i32 %t29, 19
  %t31 = add nsw i32 %t27, %t30
  %t32 = load i32, ptr %v70, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v70, align 4
  %t34 = load i32, ptr %v70, align 4
  ret i32 %t34
}

define linkonce_odr dso_local i32 @"??$r@$1?ga@@3PAHA@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$p@$C1?ga@@3PAHA01@@@YAHXZ"()
  %t1 = call i32 @"??$p@$1?ga@@3PAHA@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$r@$1?ga@@3PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@$1?gs@@3US@@A@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$p@$61?gs@@3US@@Am@@@@YAHXZ"()
  %t1 = call i32 @"??$p@$C61?gs@@3US@@Aa@@00@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$p@$C661?gs@@3US@@Ain@@q@@00@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$t@$1?gs@@3US@@A@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c5@$03@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = sext i32 4 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$c5@$03@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c5@$07@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = sext i32 8 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$c5@$07@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c6@$MPEQD@@H07@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = sext i32 8 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$c6@$MPEQD@@H07@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c7@$1??RB@@QEBAHD@Z@@YAHAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = trunc i32 3 to i8
  %t2 = call i32 @"??RB@@QEBAHD@Z"(ptr %t0, i8 %t1)
  ret i32 %t2
}

$"??$c7@$1??RB@@QEBAHD@Z@@YAHAEBUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c8@$1??RB@@QEBAHH@Z@@YAHAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = call i32 @"??RB@@QEBAHH@Z"(ptr %t0, i32 3)
  ret i32 %t1
}

$"??$c8@$1??RB@@QEBAHH@Z@@YAHAEBUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c7@$1??HB@@QEBAHD@Z@@YAHAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = trunc i32 3 to i8
  %t2 = call i32 @"??HB@@QEBAHD@Z"(ptr %t0, i8 %t1)
  ret i32 %t2
}

$"??$c7@$1??HB@@QEBAHD@Z@@YAHAEBUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c8@$1??HB@@QEBAHH@Z@@YAHAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = call i32 @"??HB@@QEBAHH@Z"(ptr %t0, i32 3)
  ret i32 %t1
}

$"??$c8@$1??HB@@QEBAHH@Z@@YAHAEBUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$p@$C1?ga@@3PAHA01@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?ga@@3PAHA", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$p@$C1?ga@@3PAHA01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$1?ga@@3PAHA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?ga@@3PAHA", align 4
  ret i32 %t0
}

$"??$p@$1?ga@@3PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$61?gs@@3US@@Am@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?gs@@3US@@A", i64 12
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$p@$61?gs@@3US@@Am@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$C61?gs@@3US@@Aa@@00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?gs@@3US@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$p@$C61?gs@@3US@@Aa@@00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$C661?gs@@3US@@Ain@@q@@00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?gs@@3US@@A", i64 20
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$p@$C661?gs@@3US@@Ain@@q@@00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??RB@@QEBAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v25, align 1
  %t0 = load i8, ptr %v25, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 100, %t1
  ret i32 %t2
}

$"??RB@@QEBAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??RB@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"??RB@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??HB@@QEBAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v21, align 1
  %t0 = load i8, ptr %v21, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 1000, %t1
  ret i32 %t2
}

$"??HB@@QEBAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??HB@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??HB@@QEBAHH@Z" = comdat any

