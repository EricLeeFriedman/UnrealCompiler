target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?p@@3U?$IC@$02@@B" = internal constant [1 x i8] c"\00", align 1

@"?q@@3U?$IC@$09@@B" = internal constant [1 x i8] c"\00", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 13, 100
  %t1 = call i32 @"??$?RAEBU?$IC@$09@@AEBU0@@?$make_t@Utag@@@@QEBA?A_PAEBU?$IC@$09@@0@Z"(ptr @"??$make@Utag@@@@3U?$make_t@Utag@@@@B", ptr @"?q@@3U?$IC@$09@@B", ptr @"?q@@3U?$IC@$09@@B")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$?RAEBU?$IC@$09@@AEBU0@@?$make_t@Utag@@@@QEBA?A_PAEBU?$IC@$09@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = call i32 @"??$apply@U?$IC@$09@@U1@@?$make_impl@Utag@@@@SA?A_PAEBU?$IC@$09@@0@Z"(ptr %t1, ptr %t0)
  ret i32 %t2
}

$"??$?RAEBU?$IC@$09@@AEBU0@@?$make_t@Utag@@@@QEBA?A_PAEBU?$IC@$09@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@U?$IC@$09@@U1@@?$make_impl@Utag@@@@SA?A_PAEBU?$IC@$09@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = add nsw i32 10, 10
  ret i32 %t0
}

$"??$apply@U?$IC@$09@@U1@@?$make_impl@Utag@@@@SA?A_PAEBU?$IC@$09@@0@Z" = comdat any

$"??$make@Utag@@@@3U?$make_t@Utag@@@@B" = comdat any

@"??$make@Utag@@@@3U?$make_t@Utag@@@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

