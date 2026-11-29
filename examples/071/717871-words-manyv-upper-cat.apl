# مثال 717871 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717871-words-manyv-upper-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item"), "ITEM", "حالة 2")
تأكد_يساوي(ف("jumps apple code tent data"), "APPLECODEDATA", "حالة 3")
تأكد_يساوي(ف("bridge tree garden cloud orange jumps rocket bridge"), "BRIDGETREEGARDENCLOUDORANGEROCKETBRIDGE", "حالة 4")
تأكد_يساوي(ف("data stone list market bridge stone planet brown"), "DATASTONEMARKETBRIDGESTONEPLANET", "حالة 5")
