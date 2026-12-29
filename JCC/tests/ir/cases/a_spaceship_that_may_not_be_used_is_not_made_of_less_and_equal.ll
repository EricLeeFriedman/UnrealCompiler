target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\80", comdat, align 1

$"?less@weak_ordering@std@@2U12@B" = comdat any

@"?less@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@weak_ordering@std@@2U12@B" = comdat any

@"?equivalent@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@weak_ordering@std@@2U12@B" = comdat any

@"?greater@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$less@UNone@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$less@UDeleted@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$less@UNone@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v78 = alloca [1 x i8], align 1
  %v79 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v78, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v79, i8 0, i64 1, i1 false)
  call void @"??__M?$Holds@UNone@@@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %v78, ptr sret([1 x i8]) align 1 %m0, ptr %v79)
  %t1 = load i8, ptr %m0, align 1
  %t0 = icmp eq i8 %t1, -1
  %t2 = zext i1 %t0 to i32
  ret i32 %t2
}

$"??$less@UNone@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$less@UDeleted@@@@YAHXZ"() comdat {
L0:
  %v78 = alloca [1 x i8], align 1
  %v79 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v78, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v79, i8 0, i64 1, i1 false)
  ret i32 7
}

$"??$less@UDeleted@@@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??__M?$Holds@UNone@@@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8None@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L4, label %L5
L5:
  %t3 = call zeroext i1 @"??MNone@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t3, label %L1, label %L6
L6:
  br label %L2
L4:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__M?$Holds@UNone@@@@QEBA?AUweak_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8None@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i1 false
}

$"??8None@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MNone@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  ret i1 true
}

$"??MNone@@QEBA_NAEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

