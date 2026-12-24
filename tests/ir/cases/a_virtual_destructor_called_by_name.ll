target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [48 x i8], align 16
  %v40 = alloca i32, align 4
  %v41 = alloca [16 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v39, i64 32
  %t1 = zext i1 false to i8
  store i8 %t1, ptr %t0, align 1
  call void @"?bind@Holder@@QEAAXH@Z"(ptr %v39, i32 10)
  %t2 = call ptr @"?get@Holder@@QEAAPEAUInst@@XZ"(ptr %v39)
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 1
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2, i32 5)
  store i32 %t6, ptr %v40, align 4
  call void @"?unbind@Holder@@QEAAXXZ"(ptr %v39)
  call void @"?unbind@Holder@@QEAAXXZ"(ptr %v39)
  %t7 = call ptr @"??0Raw@@QEAA@H@Z"(ptr %v41, i32 100)
  call void @"??1Inst@@UEAA@XZ"(ptr %v41)
  %t8 = load i32, ptr %v40, align 4
  %t9 = call ptr @"?ended@@YAAEAHXZ"()
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t8, %t11
  call void @"??1Raw@@UEAA@XZ"(ptr %v41)
  ret i32 %t12
}

define linkonce_odr dso_local void @"?bind@Holder@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??2@YAPEAX_KPEAE@Z"(i64 16, ptr %t0)
  %t2 = load i32, ptr %v34, align 4
  %t3 = call ptr @"??0Raw@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 32
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  ret void
}

$"?bind@Holder@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@Holder@@QEAAPEAUInst@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi ptr [ %t4, %L1 ], [ null, %L2 ]
  ret ptr %t5
}

$"?get@Holder@@QEAAPEAUInst@@XZ" = comdat any

define linkonce_odr dso_local void @"?unbind@Holder@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?get@Holder@@QEAAPEAUInst@@XZ"(ptr %t0)
  store ptr %t1, ptr %v37, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v37, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 0
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call ptr %t7(ptr %t4, i32 0)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 32
  %t11 = zext i1 false to i8
  store i8 %t11, ptr %t10, align 1
  br label %L2
L2:
  ret void
}

$"?unbind@Holder@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Raw@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Inst@@6B@", ptr %t0, align 8
  store ptr @"??_7Raw@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v24, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Raw@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Inst@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Inst@@6B@", ptr %t0, align 8
  %t1 = call ptr @"?ended@@YAAEAHXZ"()
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Inst@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?ended@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??ended@@YAAEAHXZ@4HA"
}

$"?ended@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Raw@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Raw@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"?ended@@YAAEAHXZ"()
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  call void @"??1Inst@@UEAA@XZ"(ptr %t7)
  ret void
}

$"??1Raw@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??2@YAPEAX_KPEAE@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v11 = alloca i64, align 8
  %v12 = alloca ptr, align 8
  store i64 %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??2@YAPEAX_KPEAE@Z" = comdat any

@"??_7Inst@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GInst@@UEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7Inst@@6B@" = comdat any

@"??_7Raw@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GRaw@@UEAAPEAXI@Z", ptr @"?run@Raw@@UEAAHH@Z"], comdat, align 8

$"??_7Raw@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GInst@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Inst@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GInst@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GRaw@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Raw@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GRaw@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@Raw@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?run@Raw@@UEAAHH@Z" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"?n@?1??ended@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??ended@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

