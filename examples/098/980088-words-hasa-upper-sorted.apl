# مثال 980088 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980088-words-hasa-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown kayak"), ["KAYAK"], "حالة 2")
تأكد_يساوي(ف("star silver tree kayak cloud"), ["KAYAK", "STAR"], "حالة 3")
تأكد_يساوي(ف("stone radar tree orange brown window"), ["ORANGE", "RADAR"], "حالة 4")
تأكد_يساوي(ف("loop banana garden window star lazy"), ["BANANA", "GARDEN", "LAZY", "STAR"], "حالة 5")
