# مثال 454269 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454269-words-exact-sortw-sorted.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول(w) == 5:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light list level"), ["eellv", "ghilt"], "حالة 2")
تأكد_يساوي(ف("moon level river silver"), ["eellv", "eirrv"], "حالة 3")
تأكد_يساوي(ف("purple list jumps code moon jumps lazy"), ["jmpsu", "jmpsu"], "حالة 4")
تأكد_يساوي(ف("rocket dog jumps over radar pencil"), ["aadrr", "jmpsu"], "حالة 5")
