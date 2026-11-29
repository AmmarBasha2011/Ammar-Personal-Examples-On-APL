# مثال 717881 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717881-words-manyv-upper-desc.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter cloud garden"), ["WINTER", "GARDEN", "CLOUD"], "حالة 2")
تأكد_يساوي(ف("quick garden dog tent"), ["QUICK", "GARDEN"], "حالة 3")
تأكد_يساوي(ف("summer window purple list star list"), ["WINDOW", "SUMMER", "PURPLE"], "حالة 4")
تأكد_يساوي(ف("summer apple garden ocean loop the radar"), ["SUMMER", "RADAR", "OCEAN", "LOOP", "GARDEN", "APPLE"], "حالة 5")
