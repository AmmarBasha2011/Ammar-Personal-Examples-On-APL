# مثال 191373 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191373-words-nothe-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange eye river"), 3, "حالة 2")
تأكد_يساوي(ف("market kayak radar rocket winter bridge"), 6, "حالة 3")
تأكد_يساوي(ف("purple window river brown tree winter"), 6, "حالة 4")
تأكد_يساوي(ف("garden garden over star rocket bridge"), 6, "حالة 5")
