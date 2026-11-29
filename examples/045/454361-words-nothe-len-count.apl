# مثال 454361 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454361-words-nothe-len-count.apl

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
تأكد_يساوي(ف("garden banana quick"), 3, "حالة 2")
تأكد_يساوي(ف("moon purple quick banana data planet"), 6, "حالة 3")
تأكد_يساوي(ف("lazy ocean noon river loop moon river rocket"), 8, "حالة 4")
تأكد_يساوي(ف("noon market ocean light radar tree kayak jumps the"), 8, "حالة 5")
