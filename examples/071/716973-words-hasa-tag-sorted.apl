# مثال 716973 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716973-words-hasa-tag-sorted.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list"), [], "حالة 2")
تأكد_يساوي(ف("river data tree forest star summer"), ["d4", "s4"], "حالة 3")
تأكد_يساوي(ف("ocean purple ocean window rocket pencil noon silver"), ["o5", "o5"], "حالة 4")
تأكد_يساوي(ف("moon radar moon code banana pencil jumps night code"), ["b6", "r5"], "حالة 5")
