# مثال 981218 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981218-words-manyv-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone"), "enost", "حالة 2")
تأكد_يساوي(ف("jumps garden lazy data tent"), "adegnr aadt", "حالة 3")
تأكد_يساوي(ف("tree river garden quick fox tree"), "eert eirrv adegnr cikqu eert", "حالة 4")
تأكد_يساوي(ف("summer kayak orange window code forest summer purple yellow"), "emmrsu aakky aegnor dinoww cdeo eforst emmrsu elppru ellowy", "حالة 5")
