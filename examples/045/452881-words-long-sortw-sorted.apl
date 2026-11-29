# مثال 452881 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452881-words-long-sortw-sorted.apl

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
    لو طول(w) > 3:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon jumps code"), ["cdeo", "jmpsu", "nnoo"], "حالة 2")
تأكد_يساوي(ف("noon code banana eye market purple"), ["aaabnn", "aekmrt", "cdeo", "elppru", "nnoo"], "حالة 3")
تأكد_يساوي(ف("dog silver apple jumps radar light"), ["aadrr", "aelpp", "eilrsv", "ghilt", "jmpsu"], "حالة 4")
تأكد_يساوي(ف("brown purple code star item forest banana night list"), ["aaabnn", "arst", "bnorw", "cdeo", "eforst", "eimt", "elppru", "ghint", "ilst"], "حالة 5")
