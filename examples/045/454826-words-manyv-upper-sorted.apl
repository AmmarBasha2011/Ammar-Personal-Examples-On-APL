# مثال 454826 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454826-words-manyv-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy forest"), ["FOREST"], "حالة 2")
تأكد_يساوي(ف("loop light ocean river rocket"), ["LOOP", "OCEAN", "RIVER", "ROCKET"], "حالة 3")
تأكد_يساوي(ف("radar market stone dog lazy"), ["MARKET", "RADAR", "STONE"], "حالة 4")
تأكد_يساوي(ف("yellow orange banana code quick window"), ["BANANA", "CODE", "ORANGE", "QUICK", "WINDOW", "YELLOW"], "حالة 5")
