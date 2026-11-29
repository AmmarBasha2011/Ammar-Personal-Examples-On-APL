# مثال 979176 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرف مع الطول، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979176-words-long-tag-count.apl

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
    لو طول(w) > 5:
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon garden forest"), 2, "حالة 2")
تأكد_يساوي(ف("code banana yellow list"), 2, "حالة 3")
تأكد_يساوي(ف("planet moon planet garden moon loop banana over"), 4, "حالة 4")
تأكد_يساوي(ف("purple forest cloud planet brown window window lazy"), 5, "حالة 5")
