; count 4: fmul <2 x double>
; count 10: insertelement <2 x double>
; for (i = 0; i <= n; i++) out[i] = column[6 * i] * *factor + out[i]; the numbers of a column are 48 bytes apart, and two are gathered
; into a vector. The factor may be one of `out`, as far as is known here: it is asked, and then loaded once. There is a round for the
; limit too, and the test is of the lower half of a counter of 64 bits. (The function is copied into main twice.)
target triple = "x86_64-pc-windows-msvc"

@limit = global i32 8
@matrix = global [60 x double] zeroinitializer
@out = global [12 x double] zeroinitializer
@places = global [3 x ptr] [ptr @out, ptr @matrix, ptr @matrix]

define internal void @add(ptr %out, ptr %column, ptr %factor, i64 %n) {
entry:
  br label %loop

loop:
  %i = phi i64 [ 0, %entry ], [ %next, %loop ]
  %far = mul i64 %i, 48
  %from = getelementptr inbounds i8, ptr %column, i64 %far
  %x = load double, ptr %from, align 8
  %by = load double, ptr %factor, align 8
  %product = fmul double %x, %by
  %to = getelementptr inbounds double, ptr %out, i64 %i
  %before = load double, ptr %to, align 8
  %sum = fadd double %product, %before
  store double %sum, ptr %to, align 8
  %next = add nsw i64 %i, 1
  %short = trunc i64 %next to i32
  %last = trunc i64 %n to i32
  %again = icmp sle i32 %short, %last
  br i1 %again, label %loop, label %done

done:
  ret void
}

define i32 @main() {
entry:
  br label %fill

fill:
  %k = phi i64 [ 0, %entry ], [ %more, %fill ]
  %number = trunc i64 %k to i32
  %value = sitofp i32 %number to double
  %place = getelementptr inbounds double, ptr @matrix, i64 %k
  store volatile double %value, ptr %place, align 8
  %more = add i64 %k, 1
  %filled = icmp eq i64 %more, 60
  br i1 %filled, label %run, label %fill

run:
  %n32 = load volatile i32, ptr @limit
  %n = sext i32 %n32 to i64
  %out = load volatile ptr, ptr @places
  %column = load volatile ptr, ptr getelementptr inbounds (i8, ptr @places, i64 8)
  %numbers = load volatile ptr, ptr getelementptr inbounds (i8, ptr @places, i64 16)
  %two = getelementptr inbounds i8, ptr %numbers, i64 16
  call void @add(ptr %out, ptr %column, ptr %two, i64 %n)
  %eighth = load volatile double, ptr getelementptr inbounds (i8, ptr @out, i64 56)
  %ninth = load volatile double, ptr getelementptr inbounds (i8, ptr @out, i64 64)
  %tenth = load volatile double, ptr getelementptr inbounds (i8, ptr @out, i64 72)
  %a = fcmp une double %eighth, 8.400000e+01
  %b = fcmp une double %ninth, 9.600000e+01
  %c = fcmp une double %tenth, 0.000000e+00
  %d = or i1 %a, %b
  %e = or i1 %d, %c
  br i1 %e, label %wrong, label %same

same:
  ; out[1] is the factor, and written: 12 in the first two rounds, and then 6 * 12 + 12.
  call void @add(ptr @out, ptr @matrix, ptr getelementptr inbounds (i8, ptr @out, i64 8), i64 8)
  %third = load volatile double, ptr getelementptr inbounds (i8, ptr @out, i64 16)
  %f = fcmp une double %third, 1.032000e+03
  %r = zext i1 %f to i32
  ret i32 %r

wrong:
  ret i32 1
}
