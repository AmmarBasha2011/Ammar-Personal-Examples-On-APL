# مثال 981097 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981097-words-manyv-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean"), "OCEAN", "حالة 2")
تأكد_يساوي(ف("banana jumps noon bridge"), "BANANA NOON BRIDGE", "حالة 3")
تأكد_يساوي(ف("garden eye brown ocean quick river tree"), "GARDEN EYE OCEAN QUICK RIVER TREE", "حالة 4")
تأكد_يساوي(ف("bridge brown over cloud purple orange forest cloud"), "BRIDGE OVER CLOUD PURPLE ORANGE FOREST CLOUD", "حالة 5")
