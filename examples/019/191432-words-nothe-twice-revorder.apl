# مثال 191432 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191432-words-nothe-twice-revorder.apl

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
    لو w != "the":
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), ["datadata"], "حالة 2")
تأكد_يساوي(ف("purple tent rocket noon apple"), ["appleapple", "noonnoon", "rocketrocket", "tenttent", "purplepurple"], "حالة 3")
تأكد_يساوي(ف("banana noon noon code fox"), ["foxfox", "codecode", "noonnoon", "noonnoon", "bananabanana"], "حالة 4")
تأكد_يساوي(ف("radar light river planet pencil cloud"), ["cloudcloud", "pencilpencil", "planetplanet", "riverriver", "lightlight", "radarradar"], "حالة 5")
