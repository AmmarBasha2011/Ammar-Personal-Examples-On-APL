# مثال 454833 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454833-words-manyv-upper-desc.apl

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
تأكد_يساوي(ف("purple stone brown"), ["STONE", "PURPLE"], "حالة 2")
تأكد_يساوي(ف("kayak list fox brown pencil ocean"), ["PENCIL", "OCEAN", "KAYAK"], "حالة 3")
تأكد_يساوي(ف("moon fox stone light bridge orange moon"), ["STONE", "ORANGE", "MOON", "MOON", "BRIDGE"], "حالة 4")
تأكد_يساوي(ف("radar market river quick apple fox banana night winter"), ["WINTER", "RIVER", "RADAR", "QUICK", "MARKET", "BANANA", "APPLE"], "حالة 5")
