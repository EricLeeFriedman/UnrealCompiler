target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [24 x i8], align 8
  %v42 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 16
  store i32 100, ptr %t0, align 4
  store ptr @"??_7B@@6B@", ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 5, ptr %t1, align 4
  store ptr @"??_7D@@6B@", ptr %v41, align 8
  %t2 = call i32 @"??$of_base@$1??GB@@QEBAHXZ@@YAHAEBUB@@@Z"(ptr %v41)
  %t3 = call i32 @"??$of_base@$1??BB@@QEBAHXZ@@YAHAEBUB@@@Z"(ptr %v41)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$by_auto@$MP8B@@EBAJXZ1??B1@QEBAJXZ@@YAHAEBUD@@@Z"(ptr %v41)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v42, align 4
  %t9 = load i32, ptr %v42, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = call i32 @"??$by_type@$H?g@B@@QEBAHXZA@@@YAHAEBUD@@@Z"(ptr %v41)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$by_type@$H??_9B@@$BA@AAA@@@YAHAEBUD@@@Z"(ptr %v41)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$by_type@$HA@@@YAHAEBUD@@@Z"(ptr %v41)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v42, align 4
  %t17 = load i32, ptr %v42, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = call i32 @"??$by_auto@$MP8D@@EBAHXZH?g@B@@QEBAHXZA@@@YAHAEBUD@@@Z"(ptr %v41)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"??$of_base@$1??GB@@QEBAHXZ@@YAHAEBUB@@@Z"(ptr %v41)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"??$by_auto@$MP8B@@EBAHXZ1??G1@QEBAHXZ@@YAHAEBUD@@@Z"(ptr %v41)
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$of_base@$1??GB@@QEBAHXZ@@YAHAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 @"??GB@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$of_base@$1??GB@@QEBAHXZ@@YAHAEBUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_base@$1??BB@@QEBAHXZ@@YAHAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 @"??BB@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$of_base@$1??BB@@QEBAHXZ@@YAHAEBUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_auto@$MP8B@@EBAJXZ1??B1@QEBAJXZ@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call i32 @"??BB@@QEBAJXZ"(ptr %t0)
  ret i32 %t1
}

$"??$by_auto@$MP8B@@EBAJXZ1??B1@QEBAJXZ@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_type@$H?g@B@@QEBAHXZA@@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = extractvalue { ptr, i32 } { ptr @"?g@B@@QEBAHXZ", i32 0 }, 0
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v29, align 8
  %t3 = extractvalue { ptr, i32 } { ptr @"?g@B@@QEBAHXZ", i32 0 }, 0
  %t4 = extractvalue { ptr, i32 } { ptr @"?g@B@@QEBAHXZ", i32 0 }, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = call i32 %t3(ptr %t6)
  br label %L3
L2:
  %t8 = sub nsw i32 0, 1
  br label %L3
L3:
  %t9 = phi i32 [ %t7, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??$by_type@$H?g@B@@QEBAHXZA@@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_type@$H??_9B@@$BA@AAA@@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = extractvalue { ptr, i32 } { ptr @"??_9B@@$BA@AA", i32 0 }, 0
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v29, align 8
  %t3 = extractvalue { ptr, i32 } { ptr @"??_9B@@$BA@AA", i32 0 }, 0
  %t4 = extractvalue { ptr, i32 } { ptr @"??_9B@@$BA@AA", i32 0 }, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = call i32 %t3(ptr %t6)
  br label %L3
L2:
  %t8 = sub nsw i32 0, 1
  br label %L3
L3:
  %t9 = phi i32 [ %t7, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??$by_type@$H??_9B@@$BA@AAA@@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_type@$HA@@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = extractvalue { ptr, i32 } zeroinitializer, 0
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v29, align 8
  %t3 = extractvalue { ptr, i32 } zeroinitializer, 0
  %t4 = extractvalue { ptr, i32 } zeroinitializer, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = call i32 %t3(ptr %t6)
  br label %L3
L2:
  %t8 = sub nsw i32 0, 1
  br label %L3
L3:
  %t9 = phi i32 [ %t7, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??$by_type@$HA@@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_auto@$MP8D@@EBAHXZH?g@B@@QEBAHXZA@@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = extractvalue { ptr, i32 } { ptr @"?g@B@@QEBAHXZ", i32 0 }, 0
  %t2 = extractvalue { ptr, i32 } { ptr @"?g@B@@QEBAHXZ", i32 0 }, 1
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = call i32 %t1(ptr %t4)
  ret i32 %t5
}

$"??$by_auto@$MP8D@@EBAHXZH?g@B@@QEBAHXZA@@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_auto@$MP8B@@EBAHXZ1??G1@QEBAHXZ@@YAHAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call i32 @"??GB@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$by_auto@$MP8B@@EBAHXZ1??G1@QEBAHXZ@@YAHAEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??GB@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"??GB@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BB@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  ret i32 %t3
}

$"??BB@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BB@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 3
  ret i32 %t3
}

$"??BB@@QEBAJXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@B@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?g@B@@QEBAHXZ" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vf@B@@UEBAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vf@B@@UEBAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?vf@B@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 3
  ret i32 %t3
}

$"?vf@B@@UEBAHXZ" = comdat any

$"??_9B@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9B@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

