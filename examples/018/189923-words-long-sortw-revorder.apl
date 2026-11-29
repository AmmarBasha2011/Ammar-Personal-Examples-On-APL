# مثال 189923 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189923-words-long-sortw-revorder.apl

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
    لو طول(w) > 4:
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana"), ["aaabnn"], "حالة 2")
تأكد_يساوي(ف("yellow data over market summer winter"), ["einrtw", "emmrsu", "aekmrt", "ellowy"], "حالة 3")
تأكد_يساوي(ف("apple moon orange moon list banana"), ["aaabnn", "aegnor", "aelpp"], "حالة 4")
تأكد_يساوي(ف("jumps bridge dog data summer bridge"), ["bdegir", "emmrsu", "bdegir", "jmpsu"], "حالة 5")
