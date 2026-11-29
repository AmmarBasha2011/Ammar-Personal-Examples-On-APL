# مثال 980154 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980154-words-hasa-last-desc.apl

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
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil the orange"), ["e"], "حالة 2")
تأكد_يساوي(ف("fox tree kayak bridge brown"), ["k"], "حالة 3")
تأكد_يساوي(ف("cloud window silver star apple brown light over"), ["r", "e"], "حالة 4")
تأكد_يساوي(ف("yellow rocket garden jumps market market level pencil summer"), ["t", "t", "n"], "حالة 5")
