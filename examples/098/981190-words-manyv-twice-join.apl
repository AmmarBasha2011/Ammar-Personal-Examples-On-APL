# مثال 981190 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981190-words-manyv-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick jumps"), "quickquick", "حالة 2")
تأكد_يساوي(ف("silver moon item over"), "silversilver moonmoon itemitem overover", "حالة 3")
تأكد_يساوي(ف("planet brown purple noon orange purple star fox"), "planetplanet purplepurple noonnoon orangeorange purplepurple", "حالة 4")
تأكد_يساوي(ف("apple the list summer forest garden moon item"), "appleapple summersummer forestforest gardengarden moonmoon itemitem", "حالة 5")
