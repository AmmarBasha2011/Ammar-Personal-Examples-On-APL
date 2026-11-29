# مثال 718031 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718031-words-manyv-same-cat.apl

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
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana star"), "banana", "حالة 2")
تأكد_يساوي(ف("tree ocean banana over radar eye"), "treeoceanbananaoverradareye", "حالة 3")
تأكد_يساوي(ف("purple jumps kayak garden item river jumps"), "purplekayakgardenitemriver", "حالة 4")
تأكد_يساوي(ف("quick radar purple pencil stone tent star moon stone"), "quickradarpurplepencilstonemoonstone", "حالة 5")
