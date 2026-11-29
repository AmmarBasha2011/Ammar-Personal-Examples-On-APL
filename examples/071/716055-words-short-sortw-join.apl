# مثال 716055 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716055-words-short-sortw-join.apl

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
    لو طول(w) < 5:
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket apple tree"), "eert", "حالة 2")
تأكد_يساوي(ف("rocket jumps brown kayak silver yellow"), "", "حالة 3")
تأكد_يساوي(ف("over summer quick jumps window light"), "eorv", "حالة 4")
تأكد_يساوي(ف("purple jumps code window summer summer ocean"), "cdeo", "حالة 5")
