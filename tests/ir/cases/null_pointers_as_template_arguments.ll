target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?Create@Proc@@SA?AUFProcHandle@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ @"static.41.0", %L1 ], [ null, %L2 ]
  %t3 = call ptr @"??0FProcHandle@@QEAA@PEAX@Z"(ptr %ret, ptr %t2)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  call void @"?Create@Proc@@SA?AUFProcHandle@@H@Z"(ptr sret([8 x i8]) align 8 %v43, i32 1)
  %t0 = call ptr @"??0FProcHandle@@QEAA@XZ"(ptr %v44)
  call void @"?Create@Proc@@SA?AUFProcHandle@@H@Z"(ptr sret([8 x i8]) align 8 %v45, i32 0)
  store ptr %v46, ptr %v46, align 8
  %t1 = call zeroext i1 @"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ"(ptr %v43)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 1
  %t4 = call zeroext i1 @"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ"(ptr %v44)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t3, %t6
  %t8 = call zeroext i1 @"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ"(ptr %v45)
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 4
  %t11 = add nsw i32 %t7, %t10
  %t12 = call zeroext i1 @"?IsValid@?$TQ@$0A@@@QEBA_NXZ"(ptr %v46)
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 8
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0FProcHandle@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??0?$TProcHandle@PEAX$0A@@@QEAA@PEAX@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0FProcHandle@@QEAA@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FProcHandle@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$TProcHandle@PEAX$0A@@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FProcHandle@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@?$TQ@$0A@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"?IsValid@?$TQ@$0A@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TProcHandle@PEAX$0A@@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TProcHandle@PEAX$0A@@@QEAA@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TProcHandle@PEAX$0A@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$TProcHandle@PEAX$0A@@@QEAA@XZ" = comdat any

@"static.41.0" = internal global i32 0, align 4

