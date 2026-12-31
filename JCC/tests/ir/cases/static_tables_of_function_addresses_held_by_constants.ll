target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

@"?Changing@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"??$Apply@$05@@YAHH@Z" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v60 = alloca i32, align 4
  store i32 0, ptr %v60, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v60, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i8, ptr %m0, align 1
  %t3 = load i32, ptr %v60, align 4
  %t4 = call i32 @"??$Visit@UWrapper@@$0A@$00$01$02@@YAHHHU?$Seq@$0A@$00$01$02@@@Z"(i32 %t3, i32 4, i8 %t2)
  call void @"?put@@YAXH@Z"(i32 %t4)
  br label %L3
L3:
  %t5 = load i32, ptr %v60, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v60, align 4
  br label %L1
L4:
  %t7 = load i8, ptr %m1, align 1
  %t8 = call i32 @"??$ByTemplate@$02$03@@YAHHU?$Seq@$02$03@@@Z"(i32 1, i8 %t7)
  call void @"?put@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?Members@@YAHH@Z"(i32 0)
  call void @"?put@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?Members@@YAHH@Z"(i32 1)
  call void @"?put@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?NotConstant@@YAHXZ"()
  call void @"?put@@YAXH@Z"(i32 %t11)
  store ptr @"??$Apply@$06@@YAHH@Z", ptr @"?Changing@@3P6AHH@ZEA", align 8
  %t12 = call i32 @"?NotConstant@@YAHXZ"()
  call void @"?put@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$Apply@$05@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 6
  ret i32 %t2
}

$"??$Apply@$05@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Visit@UWrapper@@$0A@$00$01$02@@YAHHHU?$Seq@$0A@$00$01$02@@@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  store i8 %a2, ptr %v44, align 1
  %t0 = load i32, ptr %v42, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?Invokers@?1???$Visit@UWrapper@@$0A@$00$01$02@@YAHHHU?$Seq@$0A@$00$01$02@@@Z@4QBQ6AHH@ZB", i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %v43, align 4
  %t6 = call i32 %t4(i32 %t5)
  ret i32 %t6
}

$"??$Visit@UWrapper@@$0A@$00$01$02@@YAHHHU?$Seq@$0A@$00$01$02@@@Z" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local i32 @"??$ByTemplate@$02$03@@YAHHU?$Seq@$02$03@@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v49, align 4
  store i8 %a1, ptr %v50, align 1
  %t0 = load i32, ptr %v49, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?T@?1???$ByTemplate@$02$03@@YAHHU?$Seq@$02$03@@@Z@4QBQ6AHH@ZB", i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 1)
  ret i32 %t5
}

$"??$ByTemplate@$02$03@@YAHHU?$Seq@$02$03@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Members@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr @"?T@?1??Members@@YAHH@Z@4QBQ6AHH@ZB", i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 2)
  ret i32 %t5
}

$"?Members@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?NotConstant@@YAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??NotConstant@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??NotConstant@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??NotConstant@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v58 = getelementptr inbounds i8, ptr @"?T@?1??NotConstant@@YAHXZ@4QBQ6AHH@ZB", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 8, i1 false)
  %t6 = load ptr, ptr @"?Changing@@3P6AHH@ZEA", align 8
  store ptr %t6, ptr %v58, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??NotConstant@@YAHXZ@4HA")
  br label %L3
L3:
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr @"?T@?1??NotConstant@@YAHXZ@4QBQ6AHH@ZB", i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 %t10(i32 3)
  ret i32 %t11
}

$"?NotConstant@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Apply@$06@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  ret i32 %t2
}

$"??$Apply@$06@@YAHH@Z" = comdat any

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$Apply@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 0
  ret i32 %t2
}

$"??$Apply@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Apply@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$Apply@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Apply@$01@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

$"??$Apply@$01@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Apply@$02@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

$"??$Apply@$02@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Apply@$03@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

$"??$Apply@$03@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Apply@$04@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 5
  ret i32 %t2
}

$"??$Apply@$04@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Apply@$08@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 9
  ret i32 %t2
}

$"??$Apply@$08@@YAHH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?Invokers@?1???$Visit@UWrapper@@$0A@$00$01$02@@YAHHHU?$Seq@$0A@$00$01$02@@@Z@4QBQ6AHH@ZB" = comdat any

@"?Invokers@?1???$Visit@UWrapper@@$0A@$00$01$02@@YAHHHU?$Seq@$0A@$00$01$02@@@Z@4QBQ6AHH@ZB" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, ptr }> <{ ptr @"??$Apply@$0A@@@YAHH@Z", ptr @"??$Apply@$00@@YAHH@Z", ptr @"??$Apply@$01@@YAHH@Z", ptr @"??$Apply@$02@@YAHH@Z" }>, comdat, align 16

$"?T@?1???$ByTemplate@$02$03@@YAHHU?$Seq@$02$03@@@Z@4QBQ6AHH@ZB" = comdat any

@"?T@?1???$ByTemplate@$02$03@@YAHHU?$Seq@$02$03@@@Z@4QBQ6AHH@ZB" = linkonce_odr dso_local constant <{ ptr, ptr }> <{ ptr @"??$Apply@$02@@YAHH@Z", ptr @"??$Apply@$03@@YAHH@Z" }>, comdat, align 16

$"?T@?1??Members@@YAHH@Z@4QBQ6AHH@ZB" = comdat any

@"?T@?1??Members@@YAHH@Z@4QBQ6AHH@ZB" = linkonce_odr dso_local constant <{ ptr, ptr }> <{ ptr @"??$Apply@$04@@YAHH@Z", ptr @"??$Apply@$08@@YAHH@Z" }>, comdat, align 16

$"?T@?1??NotConstant@@YAHXZ@4QBQ6AHH@ZB" = comdat any

@"?T@?1??NotConstant@@YAHXZ@4QBQ6AHH@ZB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1??NotConstant@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1??NotConstant@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

