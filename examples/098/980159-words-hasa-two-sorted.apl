# مثال 980159 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980159-words-hasa-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone orange quick"), ["or"], "حالة 2")
تأكد_يساوي(ف("light night orange quick"), ["or"], "حالة 3")
تأكد_يساوي(ف("silver silver planet the over pencil pencil item"), ["pl"], "حالة 4")
تأكد_يساوي(ف("radar star ocean list purple eye radar summer"), ["oc", "ra", "ra", "st"], "حالة 5")
