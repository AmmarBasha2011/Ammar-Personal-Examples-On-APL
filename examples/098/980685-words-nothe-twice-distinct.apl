# مثال 980685 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980685-words-nothe-twice-distinct.apl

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
      r.أضف(w + w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("dog apple"), 2, "حالة 2")
تأكد_يساوي(ف("winter moon night brown"), 4, "حالة 3")
تأكد_يساوي(ف("market bridge lazy yellow stone dog"), 6, "حالة 4")
تأكد_يساوي(ف("winter brown rocket winter river star loop light"), 7, "حالة 5")
