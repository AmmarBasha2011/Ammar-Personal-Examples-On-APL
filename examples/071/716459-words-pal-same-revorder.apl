# مثال 716459 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716459-words-pal-same-revorder.apl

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
    لو w == w[::-1]:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox item noon"), ["noon"], "حالة 2")
تأكد_يساوي(ف("yellow tree radar yellow lazy market"), ["radar"], "حالة 3")
تأكد_يساوي(ف("dog stone window night eye"), ["eye"], "حالة 4")
تأكد_يساوي(ف("stone radar cloud quick eye moon night apple stone"), ["eye", "radar"], "حالة 5")
