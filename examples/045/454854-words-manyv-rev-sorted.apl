# مثال 454854 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454854-words-manyv-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown eye"), ["eye"], "حالة 2")
تأكد_يساوي(ف("winter brown pencil data"), ["atad", "licnep", "retniw"], "حالة 3")
تأكد_يساوي(ف("river loop tent purple bridge noon light"), ["egdirb", "elprup", "noon", "pool", "revir"], "حالة 4")
تأكد_يساوي(ف("river lazy bridge kayak lazy code tent"), ["edoc", "egdirb", "kayak", "revir"], "حالة 5")
