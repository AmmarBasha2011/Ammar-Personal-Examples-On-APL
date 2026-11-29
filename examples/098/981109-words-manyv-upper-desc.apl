# مثال 981109 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981109-words-manyv-upper-desc.apl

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
تأكد_يساوي(ف("silver night"), ["SILVER"], "حالة 2")
تأكد_يساوي(ف("tent brown eye night ocean star"), ["OCEAN", "EYE"], "حالة 3")
تأكد_يساوي(ف("eye winter banana night code tree bridge"), ["WINTER", "TREE", "EYE", "CODE", "BRIDGE", "BANANA"], "حالة 4")
تأكد_يساوي(ف("kayak cloud rocket data fox light summer"), ["SUMMER", "ROCKET", "KAYAK", "DATA", "CLOUD"], "حالة 5")
