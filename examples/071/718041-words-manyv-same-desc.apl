# مثال 718041 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718041-words-manyv-same-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data bridge"), ["data", "bridge"], "حالة 2")
تأكد_يساوي(ف("dog light loop eye summer ocean"), ["summer", "ocean", "loop", "eye"], "حالة 3")
تأكد_يساوي(ف("tent apple purple bridge rocket"), ["rocket", "purple", "bridge", "apple"], "حالة 4")
تأكد_يساوي(ف("list dog moon loop orange banana radar code"), ["radar", "orange", "moon", "loop", "code", "banana"], "حالة 5")
