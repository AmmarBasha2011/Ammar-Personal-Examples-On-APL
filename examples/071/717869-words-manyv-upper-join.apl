# مثال 717869 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717869-words-manyv-upper-join.apl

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
تأكد_يساوي(ف("bridge"), "BRIDGE", "حالة 2")
تأكد_يساوي(ف("ocean bridge planet bridge"), "OCEAN BRIDGE PLANET BRIDGE", "حالة 3")
تأكد_يساوي(ف("forest winter stone data level"), "FOREST WINTER STONE DATA LEVEL", "حالة 4")
تأكد_يساوي(ف("noon cloud forest tent cloud code market yellow planet"), "NOON CLOUD FOREST CLOUD CODE MARKET YELLOW PLANET", "حالة 5")
