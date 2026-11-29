# مثال 454369 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454369-words-nothe-len-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden silver cloud"), "6", "حالة 2")
تأكد_يساوي(ف("rocket cloud light dog dog winter"), "6", "حالة 3")
تأكد_يساوي(ف("river banana noon forest forest rocket apple"), "5", "حالة 4")
تأكد_يساوي(ف("planet night data tent light data"), "6", "حالة 5")
