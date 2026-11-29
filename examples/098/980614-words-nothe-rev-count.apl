# مثال 980614 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980614-words-nothe-rev-count.apl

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
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge orange"), 2, "حالة 2")
تأكد_يساوي(ف("purple window dog loop river"), 5, "حالة 3")
تأكد_يساوي(ف("brown kayak dog star level winter winter summer"), 8, "حالة 4")
تأكد_يساوي(ف("window orange yellow star over pencil rocket night"), 8, "حالة 5")
