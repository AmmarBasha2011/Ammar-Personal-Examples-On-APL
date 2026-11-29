# مثال 717403 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717403-words-nothe-len-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown lazy planet"), 3, "حالة 2")
تأكد_يساوي(ف("item code code dog level ocean"), 6, "حالة 3")
تأكد_يساوي(ف("rocket star light lazy over data quick"), 7, "حالة 4")
تأكد_يساوي(ف("radar garden light the moon tent market lazy"), 7, "حالة 5")
