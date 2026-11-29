# مثال 190846 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190846-words-hasa-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak list loop"), ["KAYAK"], "حالة 2")
تأكد_يساوي(ف("purple winter purple cloud"), [], "حالة 3")
تأكد_يساوي(ف("light the lazy list level night level"), ["LAZY"], "حالة 4")
تأكد_يساوي(ف("item summer moon purple orange winter kayak star"), ["STAR", "ORANGE", "KAYAK"], "حالة 5")
