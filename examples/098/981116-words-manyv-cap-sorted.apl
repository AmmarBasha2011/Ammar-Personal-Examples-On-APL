# مثال 981116 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981116-words-manyv-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), [], "حالة 2")
تأكد_يساوي(ف("light noon apple ocean"), ["Apple", "Noon", "Ocean"], "حالة 3")
تأكد_يساوي(ف("purple the silver planet moon"), ["Moon", "Planet", "Purple", "Silver"], "حالة 4")
تأكد_يساوي(ف("river eye bridge list bridge data apple purple"), ["Apple", "Bridge", "Bridge", "Data", "Eye", "Purple", "River"], "حالة 5")
