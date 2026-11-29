# مثال 192008 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192008-words-manyv-same-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level radar"), ["level", "radar"], "حالة 2")
تأكد_يساوي(ف("lazy orange yellow level yellow lazy"), ["level", "orange", "yellow", "yellow"], "حالة 3")
تأكد_يساوي(ف("over over star kayak over bridge quick tent"), ["bridge", "kayak", "over", "over", "over", "quick"], "حالة 4")
تأكد_يساوي(ف("yellow tent the tent eye item the"), ["eye", "item", "yellow"], "حالة 5")
