# مثال 454821 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454821-words-manyv-upper-join.apl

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
تأكد_يساوي(ف("noon"), "NOON", "حالة 2")
تأكد_يساوي(ف("jumps bridge apple winter planet"), "BRIDGE APPLE WINTER PLANET", "حالة 3")
تأكد_يساوي(ف("cloud quick data summer dog loop banana quick"), "CLOUD QUICK DATA SUMMER LOOP BANANA QUICK", "حالة 4")
تأكد_يساوي(ف("stone the eye winter radar banana tree ocean"), "STONE EYE WINTER RADAR BANANA TREE OCEAN", "حالة 5")
