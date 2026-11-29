# مثال 980172 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980172-words-hasa-twice-sorted.apl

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
    لو "a" في w:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket"), [], "حالة 2")
تأكد_يساوي(ف("brown rocket planet loop night"), ["planetplanet"], "حالة 3")
تأكد_يساوي(ف("brown river over jumps list stone"), [], "حالة 4")
تأكد_يساوي(ف("jumps river tree quick apple data list stone banana"), ["appleapple", "bananabanana", "datadata"], "حالة 5")
