# مثال 979309 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979309-words-short-same-cat.apl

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
    لو طول(w) < 6:
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market forest"), "", "حالة 2")
تأكد_يساوي(ف("noon loop purple moon tent"), "noonloopmoontent", "حالة 3")
تأكد_يساوي(ف("fox code code level tree cloud purple"), "foxcodecodeleveltreecloud", "حالة 4")
تأكد_يساوي(ف("moon kayak moon eye orange brown quick dog orange"), "moonkayakmooneyebrownquickdog", "حالة 5")
