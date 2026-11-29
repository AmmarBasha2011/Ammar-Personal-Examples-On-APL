# مثال 190536 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190536-words-evlen-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item"), "it", "حالة 2")
تأكد_يساوي(ف("rocket yellow bridge star"), "ro ye br st", "حالة 3")
تأكد_يساوي(ف("stone loop stone river apple planet night light"), "lo pl", "حالة 4")
تأكد_يساوي(ف("tree river tent the loop summer star winter"), "tr te lo su st wi", "حالة 5")
