# مثال 979985 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979985-words-early-two-first.apl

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
    لو w[0] < "m":
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud tree"), "cl", "حالة 2")
تأكد_يساوي(ف("banana river tent night kayak"), "ba", "حالة 3")
تأكد_يساوي(ف("orange fox code light moon night light radar"), "fo", "حالة 4")
تأكد_يساوي(ف("planet over winter winter stone night banana data planet"), "ba", "حالة 5")
