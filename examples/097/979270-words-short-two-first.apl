# مثال 979270 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter short, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979270-words-short-two-first.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak winter"), "", "حالة 2")
تأكد_يساوي(ف("banana pencil market kayak moon loop"), "mo", "حالة 3")
تأكد_يساوي(ف("bridge silver cloud silver brown loop over data"), "lo", "حالة 4")
تأكد_يساوي(ف("night quick noon the market item moon kayak"), "no", "حالة 5")
