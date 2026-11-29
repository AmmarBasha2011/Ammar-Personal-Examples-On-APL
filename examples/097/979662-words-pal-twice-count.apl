# مثال 979662 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979662-words-pal-twice-count.apl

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
    لو w == w[::-1]:
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer garden orange"), 0, "حالة 2")
تأكد_يساوي(ف("silver apple list over banana data"), 0, "حالة 3")
تأكد_يساوي(ف("orange level fox garden silver bridge"), 1, "حالة 4")
تأكد_يساوي(ف("code forest level light list star kayak"), 2, "حالة 5")
