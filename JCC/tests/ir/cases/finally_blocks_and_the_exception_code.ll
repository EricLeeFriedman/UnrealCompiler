target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr @"?log_@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?log_@@3HA", align 4
  ret void
}

define dso_local void @"?boom@@YAXXZ"() {
L0:
  call void @"RaiseException"(i32 3758096385, i32 0, i32 0, ptr null)
  ret void
}

define internal void @"?fin$0@0@ret@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %t0 = zext i8 %seh.abnormal to i32
  %t1 = add nsw i32 1, %t0
  call void @"?note@@YAXH@Z"(i32 %t1)
  ret void
}

define dso_local i32 @"?ret@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v28, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L3, label %L4
L3:
  %t2 = load i32, ptr %v28, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@ret@@YAHH@Z"(i8 noundef 1, ptr noundef %t4)
  ret i32 %t3
L4:
  %t5 = load i32, ptr %v28, align 4
  invoke void @"?note@@YAXH@Z"(i32 %t5) noinline
          to label %L5 unwind label %L2
L5:
  br label %L1
L1:
  %t6 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@ret@@YAHH@Z"(i8 noundef 0, ptr noundef %t6)
  ret i32 0
L2:
  %cl2 = cleanuppad within none []
  %t7 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@ret@@YAHH@Z"(i8 noundef 1, ptr noundef %t7) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$0@0@loop@@YAXH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?loop@@YAXH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = zext i8 %seh.abnormal to i32
  %t2 = add nsw i32 %t0, %t1
  call void @"?note@@YAXH@Z"(i32 %t2)
  ret void
}

define dso_local void @"?loop@@YAXH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v30 = alloca i32, align 4
  %v32 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v32)
  store i32 %a0, ptr %v30, align 4
  store i32 0, ptr %v32, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v32, align 4
  %t1 = load i32, ptr %v30, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t3 = load i32, ptr %v32, align 4
  %t4 = icmp eq i32 %t3, 1
  br i1 %t4, label %L7, label %L8
L7:
  %t5 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@loop@@YAXH@Z"(i8 noundef 1, ptr noundef %t5)
  br label %L3
L8:
  %t6 = load i32, ptr %v32, align 4
  %t7 = icmp eq i32 %t6, 2
  br i1 %t7, label %L9, label %L10
L9:
  br label %L5
L10:
  %t8 = load i32, ptr %v32, align 4
  %t9 = icmp eq i32 %t8, 3
  br i1 %t9, label %L11, label %L12
L11:
  %t10 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@loop@@YAXH@Z"(i8 noundef 1, ptr noundef %t10)
  br label %L4
L12:
  %t11 = load i32, ptr %v32, align 4
  invoke void @"?note@@YAXH@Z"(i32 %t11) noinline
          to label %L13 unwind label %L6
L13:
  br label %L5
L5:
  %t12 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@loop@@YAXH@Z"(i8 noundef 0, ptr noundef %t12)
  br label %L3
L3:
  %t13 = load i32, ptr %v32, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v32, align 4
  br label %L1
L4:
  ret void
L6:
  %cl6 = cleanuppad within none []
  %t15 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@loop@@YAXH@Z"(i8 noundef 1, ptr noundef %t15) [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind to caller
}

define internal void @"?fin$1@0@through@@YAHXZ"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?through@@YAHXZ", ptr %seh.frame, i32 0)
  %t0 = zext i8 %seh.abnormal to i32
  %t1 = load i32, ptr %seh.v0, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %seh.v0, align 4
  ret void
}

define internal void @"?fin$0@0@through@@YAHXZ"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?through@@YAHXZ", ptr %seh.frame, i32 0)
  %v35 = alloca i32, align 4
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr %v35, align 4
  %t2 = load i32, ptr %v35, align 4
  %t3 = load i32, ptr %seh.v0, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %seh.v0, align 4
  ret void
}

define internal noundef i32 @"?filt$0@0@through@@YAHXZ"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %t0 = load ptr, ptr %seh.info, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 3758096385
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define internal void @"?fin$2@0@through@@YAHXZ"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?through@@YAHXZ", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define dso_local i32 @"?through@@YAHXZ"() personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v34)
  store i32 0, ptr %v34, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?boom@@YAXXZ"() noinline
          to label %L11 unwind label %L6
L11:
  br label %L5
L5:
  %t0 = call ptr @llvm.localaddress()
  invoke void @"?fin$1@0@through@@YAHXZ"(i8 noundef 0, ptr noundef %t0) noinline
          to label %L12 unwind label %L4
L12:
  br label %L3
L3:
  %t1 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@through@@YAHXZ"(i8 noundef 0, ptr noundef %t1) noinline
          to label %L13 unwind label %L1
L13:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr @"?filt$0@0@through@@YAHXZ"]
  catchret from %cp7 to label %L8
L8:
  %t2 = call i32 @llvm.eh.exceptioncode(token %cp7)
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = and i32 %t3, 255
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v34, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v34, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t8 = load i32, ptr %v34, align 4
  invoke void @"?note@@YAXH@Z"(i32 %t8) noinline
          to label %L14 unwind label %L10
L14:
  br label %L9
L9:
  %t9 = call ptr @llvm.localaddress()
  call void @"?fin$2@0@through@@YAHXZ"(i8 noundef 0, ptr noundef %t9)
  br label %L2
L2:
  %t10 = load i32, ptr %v34, align 4
  ret i32 %t10
L4:
  %cl4 = cleanuppad within none []
  %t11 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@through@@YAHXZ"(i8 noundef 1, ptr noundef %t11) noinline [ "funclet"(token %cl4) ]
          to label %L15 unwind label %L1
L15:
  cleanupret from %cl4 unwind label %L1
L6:
  %cl6 = cleanuppad within none []
  %t12 = call ptr @llvm.localaddress()
  invoke void @"?fin$1@0@through@@YAHXZ"(i8 noundef 1, ptr noundef %t12) noinline [ "funclet"(token %cl6) ]
          to label %L16 unwind label %L4
L16:
  cleanupret from %cl6 unwind label %L4
L10:
  %cl10 = cleanuppad within none []
  %t13 = call ptr @llvm.localaddress()
  call void @"?fin$2@0@through@@YAHXZ"(i8 noundef 1, ptr noundef %t13) [ "funclet"(token %cl10) ]
  cleanupret from %cl10 unwind to caller
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 4, ptr %v42, align 4
  %t0 = call i32 @"?f@S@@QEAAHH@Z"(ptr %v42, i32 2)
  %t1 = call i32 @"?ret@@YAHH@Z"(i32 0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?ret@@YAHH@Z"(i32 5)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v43, align 4
  call void @"?loop@@YAXH@Z"(i32 5)
  %t7 = call i32 @"?through@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = call i32 @"??$in_template@N@@YAHN@Z"(double 0x4004000000000000)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$in_template@D@@YAHD@Z"(i8 97)
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr %v43, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v43, align 4
  %t15 = load i32, ptr %v43, align 4
  %t16 = load i32, ptr @"?log_@@3HA", align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define internal void @"?fin$0@0@f@S@@QEAAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?f@S@@QEAAHH@Z", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?f@S@@QEAAHH@Z", ptr %seh.frame, i32 1)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = load ptr, ptr %seh.v1, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = zext i8 %seh.abnormal to i32
  %t5 = add nsw i32 %t3, %t4
  call void @"?note@@YAXH@Z"(i32 %t5)
  ret void
}

define linkonce_odr dso_local i32 @"?f@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v27 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v27, ptr %this.addr)
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  store i32 %t0, ptr %v27, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = load i32, ptr %v27, align 4
  invoke void @"?note@@YAXH@Z"(i32 %t1) noinline
          to label %L3 unwind label %L2
L3:
  %t2 = load i32, ptr %v27, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v27, align 4
  br label %L1
L1:
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@f@S@@QEAAHH@Z"(i8 noundef 0, ptr noundef %t4)
  %t5 = load i32, ptr %v27, align 4
  ret i32 %t5
L2:
  %cl2 = cleanuppad within none []
  %t6 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@f@S@@QEAAHH@Z"(i8 noundef 1, ptr noundef %t6) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"?f@S@@QEAAHH@Z" = comdat any

define internal void @"?fin$0@0@?$in_template@N@@YAHN@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$in_template@N@@YAHN@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$in_template@N@@YAHN@Z"(double %a0) comdat personality ptr @__C_specific_handler {
L0:
  %v37 = alloca double, align 8
  %v40 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v40)
  store double %a0, ptr %v37, align 8
  store i32 0, ptr %v40, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load double, ptr %v37, align 8
  %t1 = fptosi double %t0 to i32
  store i32 %t1, ptr %v40, align 4
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$in_template@N@@YAHN@Z"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v40, align 4
  ret i32 %t3
}

$"??$in_template@N@@YAHN@Z" = comdat any

define internal void @"?fin$0@0@?$in_template@D@@YAHD@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$in_template@D@@YAHD@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$in_template@D@@YAHD@Z"(i8 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %v37 = alloca i8, align 1
  %v40 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v40)
  store i8 %a0, ptr %v37, align 1
  store i32 0, ptr %v40, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i8, ptr %v37, align 1
  %t1 = sext i8 %t0 to i32
  store i32 %t1, ptr %v40, align 4
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$in_template@D@@YAHD@Z"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v40, align 4
  ret i32 %t3
}

$"??$in_template@D@@YAHD@Z" = comdat any

declare i32 @__C_specific_handler(...)

declare ptr @llvm.localaddress()

declare ptr @llvm.localrecover(ptr, ptr, i32 immarg)

declare void @llvm.localescape(...)

declare i32 @llvm.eh.exceptioncode(token)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local void @"RaiseException"(i32, i32, i32, ptr)

