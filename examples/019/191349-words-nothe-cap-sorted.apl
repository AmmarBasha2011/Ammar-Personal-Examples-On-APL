# مثال 191349 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191349-words-nothe-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), ["Loop"], "حالة 2")
تأكد_يساوي(ف("yellow dog eye winter"), ["Dog", "Eye", "Winter", "Yellow"], "حالة 3")
تأكد_يساوي(ف("code list pencil code orange night"), ["Code", "Code", "List", "Night", "Orange", "Pencil"], "حالة 4")
تأكد_يساوي(ف("brown eye tree silver market jumps night"), ["Brown", "Eye", "Jumps", "Market", "Night", "Silver", "Tree"], "حالة 5")
