# مثال 453842 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453842-words-hasa-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the brown"), [], "حالة 2")
تأكد_يساوي(ف("garden lazy item yellow rocket"), ["yzal", "nedrag"], "حالة 3")
تأكد_يساوي(ف("tree ocean pencil ocean garden radar moon"), ["radar", "nedrag", "naeco", "naeco"], "حالة 4")
تأكد_يساوي(ف("winter window over kayak fox yellow eye"), ["kayak"], "حالة 5")
