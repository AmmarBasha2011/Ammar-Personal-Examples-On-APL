# مثال 980591 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980591-words-nothe-upper-distinct.apl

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
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data"), 1, "حالة 2")
تأكد_يساوي(ف("level market jumps apple forest brown"), 6, "حالة 3")
تأكد_يساوي(ف("market moon jumps market moon stone night window"), 6, "حالة 4")
تأكد_يساوي(ف("dog dog data the silver dog apple tent"), 5, "حالة 5")
