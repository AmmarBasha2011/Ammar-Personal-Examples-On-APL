# مثال 979654 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979654-words-pal-two-join.apl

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
    لو w == w[::-1]:
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox yellow brown"), "", "حالة 2")
تأكد_يساوي(ف("kayak jumps ocean quick garden list"), "ka", "حالة 3")
تأكد_يساوي(ف("forest ocean garden kayak item noon river"), "ka no", "حالة 4")
تأكد_يساوي(ف("forest summer fox jumps data market light cloud over"), "", "حالة 5")
