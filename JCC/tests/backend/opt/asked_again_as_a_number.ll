; A comparison that a branch asks, and whose answer something further on wants as a number, is there once more: the way that does not want
; it has only the branch. And a variable of the thread that only the code after a call needs is found after it. "a == b ? a : b" is b
; of an address when a is null.
; want: @either.*\nb0:\n  %\w+ = icmp eq ptr (.*)\n  br i1 (?:.*\n)*?b\d:\n(?:  .*\n)*?  %\w+ = icmp eq ptr \1\n
; want: @found.*\nb0:\n(?:.*\n)*?.*call void @other(?:.*\n)*?.*threadlocal.address.p0\(ptr @mine\)
; want: @null_or_other.*\nb0:\n  ret ptr %v1\n
target triple = "x86_64-pc-windows-msvc"

@mine = internal thread_local global i32 7, align 4
@set = internal thread_local global i32 0, align 4
@word = internal global i32 3, align 4

declare ptr @llvm.threadlocal.address.p0(ptr)

define void @other() noinline {
  store volatile i32 4, ptr @word, align 4
  ret void
}
define i32 @last(ptr %p, i32 %mine) noinline {
  %v = load volatile i32, ptr %p, align 4
  %r = add i32 %v, %mine
  ret i32 %r
}
define i32 @either(ptr %a, ptr %b, ptr %p) noinline {
entry:
  %same = icmp eq ptr %a, %b
  br i1 %same, label %ask, label %slow
ask:
  %v = load volatile i32, ptr %p, align 4
  %none = icmp eq i32 %v, 0
  br i1 %none, label %slow, label %fast
fast:
  store volatile i32 9, ptr %p, align 4
  ret i32 %v
slow:
  %n = zext i1 %same to i32
  %r = call i32 @last(ptr %p, i32 %n)
  ret i32 %r
}
define ptr @found() noinline {
entry:
  %m = call ptr @llvm.threadlocal.address.p0(ptr @mine)
  %s = call ptr @llvm.threadlocal.address.p0(ptr @set)
  %v = load i32, ptr %s, align 4
  %done = icmp ne i32 %v, 0
  br i1 %done, label %end, label %first
first:
  store i32 1, ptr %s, align 4
  call void @other()
  br label %end
end:
  ret ptr %m
}
define ptr @same_or_other(ptr %a, ptr %b) noinline {
  %c = icmp eq ptr %a, %b
  %r = select i1 %c, ptr %a, ptr %b
  ret ptr %r
}
define ptr @null_or_other(ptr %b) noinline {
  %c = icmp eq ptr %b, null
  %r = select i1 %c, ptr null, ptr %b
  ret ptr %r
}
define i32 @main() {
  %a = call i32 @either(ptr @word, ptr @word, ptr @word)
  %b = call i32 @either(ptr null, ptr @word, ptr @word)
  store volatile i32 0, ptr @word, align 4
  %c = call i32 @either(ptr null, ptr null, ptr @word)
  %p = call ptr @found()
  %q = call ptr @found()
  %d = load i32, ptr %p, align 4
  %e = load volatile i32, ptr @word, align 4
  %same = icmp eq ptr %p, %q
  %f = zext i1 %same to i32
  %g = call ptr @same_or_other(ptr @word, ptr null)
  %h = call ptr @null_or_other(ptr null)
  %i = icmp eq ptr %g, %h
  %j = zext i1 %i to i32
  %s1 = add i32 %a, %b
  %s2 = add i32 %s1, %c
  %s3 = add i32 %s2, %d
  %s4 = add i32 %s3, %e
  %s5 = add i32 %s4, %f
  %s6 = add i32 %s5, %j
  %r = sub i32 %s6, 26
  ret i32 %r
}
