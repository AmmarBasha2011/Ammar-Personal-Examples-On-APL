# مثال 980654 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980654-words-nothe-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest light"), 2, "حالة 2")
تأكد_يساوي(ف("brown purple ocean data"), 4, "حالة 3")
تأكد_يساوي(ف("list brown garden silver bridge over kayak orange"), 8, "حالة 4")
تأكد_يساوي(ف("summer radar yellow lazy eye data silver"), 7, "حالة 5")
