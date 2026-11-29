# مثال 190555 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190555-words-evlen-twice-distinct.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w + w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("rocket night"), 1, "حالة 2")
تأكد_يساوي(ف("list bridge purple winter forest"), 5, "حالة 3")
تأكد_يساوي(ف("purple loop window river planet quick apple"), 4, "حالة 4")
تأكد_يساوي(ف("planet jumps quick item moon apple moon noon"), 4, "حالة 5")
