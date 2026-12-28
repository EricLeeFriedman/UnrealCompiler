target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?hash@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v13, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v11, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v11, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v13, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v13, align 4
  %t11 = urem i32 %t10, 100003
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca [8 x i8], align 8
  %v55 = alloca [8 x i8], align 8
  %v56 = alloca [1 x i8], align 1
  store ptr @"??_7B@@6B@", ptr %v52, align 8
  store ptr @"??_7?$O@UB@@@@6B@", ptr %v52, align 8
  store ptr @"??_7B@@6B@", ptr %v54, align 8
  store ptr @"??_7?$O@PEAH@@6B@", ptr %v54, align 8
  store ptr @"??_7B@@6B@", ptr %v55, align 8
  store ptr @"??_7In@?$A@UB@@@@6B@", ptr %v55, align 8
  %t0 = call i32 @"?v@?$O@UB@@@@UEAAHXZ"(ptr %v52)
  %t1 = call i32 @"?v@?$O@UZ@@@@QEAAHXZ"(ptr %v53)
  %t2 = mul nsw i32 3, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?v@?$O@PEAH@@UEAAHXZ"(ptr %v54)
  %t5 = mul nsw i32 5, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?n@?$O@PEAH@@QEAAHXZ"(ptr %v54)
  %t8 = mul nsw i32 7, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?v@In@?$A@UB@@@@UEAAHXZ"(ptr %v55)
  %t11 = mul nsw i32 11, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?v@In@?$A@UZ@@@@QEAAHXZ"(ptr %v56)
  %t14 = mul nsw i32 13, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$local@UB@@@@YAHXZ"()
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"??$local@UZ@@@@YAHXZ"()
  %t19 = mul nsw i32 17, %t18
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"?v@?$O@UB@@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.0)
  %t1 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?v@?$O@UB@@@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@?$O@UZ@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.2)
  %t1 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.3)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"?v@?$O@UZ@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@?$O@PEAH@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.4)
  ret i32 %t0
}

$"?v@?$O@PEAH@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?n@?$O@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.5)
  ret i32 %t0
}

$"?n@?$O@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@In@?$A@UB@@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.6)
  ret i32 %t0
}

$"?v@In@?$A@UB@@@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@In@?$A@UZ@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.7)
  ret i32 %t0
}

$"?v@In@?$A@UZ@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$local@UB@@@@YAHXZ"() comdat {
L0:
  %v50 = alloca [8 x i8], align 8
  store ptr @"??_7B@@6B@", ptr %v50, align 8
  store ptr @"??_7L@?1???$local@UB@@@@YAHXZ@6B@", ptr %v50, align 8
  %t0 = call i32 @"?v@L@?1???$local@UB@@@@YAHXZ@UEAAHXZ"(ptr %v50)
  %t1 = call i32 @"?n@L@?1???$local@UB@@@@YAHXZ@QEAAHXZ"(ptr %v50)
  %t2 = mul nsw i32 3, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$local@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$local@UZ@@@@YAHXZ"() comdat {
L0:
  %v50 = alloca [1 x i8], align 1
  %t0 = call i32 @"?v@L@?1???$local@UZ@@@@YAHXZ@QEAAHXZ"(ptr %v50)
  %t1 = call i32 @"?n@L@?1???$local@UZ@@@@YAHXZ@QEAAHXZ"(ptr %v50)
  %t2 = mul nsw i32 3, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$local@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@L@?1???$local@UB@@@@YAHXZ@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.8)
  ret i32 %t0
}

$"?v@L@?1???$local@UB@@@@YAHXZ@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?n@L@?1???$local@UB@@@@YAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.9)
  ret i32 %t0
}

$"?n@L@?1???$local@UB@@@@YAHXZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@L@?1???$local@UZ@@@@YAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.10)
  ret i32 %t0
}

$"?v@L@?1???$local@UZ@@@@YAHXZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?n@L@?1???$local@UZ@@@@YAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.9)
  ret i32 %t0
}

$"?n@L@?1???$local@UZ@@@@YAHXZ@QEAAHXZ" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7?$O@UB@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@?$O@UB@@@@UEAAHXZ"], comdat, align 8

$"??_7?$O@UB@@@@6B@" = comdat any

@"??_7?$O@PEAH@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@?$O@PEAH@@UEAAHXZ"], comdat, align 8

$"??_7?$O@PEAH@@6B@" = comdat any

@"??_7In@?$A@UB@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@In@?$A@UB@@@@UEAAHXZ"], comdat, align 8

$"??_7In@?$A@UB@@@@6B@" = comdat any

@"??_7L@?1???$local@UB@@@@YAHXZ@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@L@?1???$local@UB@@@@YAHXZ@UEAAHXZ"], comdat, align 8

$"??_7L@?1???$local@UB@@@@YAHXZ@6B@" = comdat any

define linkonce_odr dso_local i32 @"?v@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.11)
  ret i32 %t0
}

$"?v@B@@UEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [23 x i8] c"virtual O<struct B>::v\00", align 1

@.str.1 = private unnamed_addr constant [30 x i8] c"virtual int O<B>::v() [T = B]\00", align 1

@.str.2 = private unnamed_addr constant [15 x i8] c"O<struct Z>::v\00", align 1

@.str.3 = private unnamed_addr constant [22 x i8] c"int O<Z>::v() [T = Z]\00", align 1

@.str.4 = private unnamed_addr constant [20 x i8] c"virtual O<int *>::v\00", align 1

@.str.5 = private unnamed_addr constant [12 x i8] c"O<int *>::n\00", align 1

@.str.6 = private unnamed_addr constant [27 x i8] c"virtual A<struct B>::In::v\00", align 1

@.str.7 = private unnamed_addr constant [19 x i8] c"A<struct Z>::In::v\00", align 1

@.str.8 = private unnamed_addr constant [22 x i8] c"virtual local()::L::v\00", align 1

@.str.9 = private unnamed_addr constant [14 x i8] c"local()::L::n\00", align 1

@.str.10 = private unnamed_addr constant [14 x i8] c"local()::L::v\00", align 1

@.str.11 = private unnamed_addr constant [13 x i8] c"virtual B::v\00", align 1

