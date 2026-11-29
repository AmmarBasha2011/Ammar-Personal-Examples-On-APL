# مثال 191102 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191102-words-uniq-twice-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange fox list"), "orangeorange foxfox listlist", "حالة 2")
تأكد_يساوي(ف("fox jumps forest moon"), "foxfox jumpsjumps forestforest", "حالة 3")
تأكد_يساوي(ف("pencil apple yellow moon over winter"), "pencilpencil overover winterwinter", "حالة 4")
تأكد_يساوي(ف("loop lazy cloud summer fox eye summer"), "lazylazy cloudcloud foxfox", "حالة 5")
