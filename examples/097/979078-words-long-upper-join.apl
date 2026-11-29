# مثال 979078 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979078-words-long-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree level dog"), "LEVEL", "حالة 2")
تأكد_يساوي(ف("brown rocket dog moon"), "BROWN ROCKET", "حالة 3")
تأكد_يساوي(ف("eye silver star tent jumps summer"), "SILVER JUMPS SUMMER", "حالة 4")
تأكد_يساوي(ف("quick light night bridge orange jumps rocket the apple"), "QUICK LIGHT NIGHT BRIDGE ORANGE JUMPS ROCKET APPLE", "حالة 5")
