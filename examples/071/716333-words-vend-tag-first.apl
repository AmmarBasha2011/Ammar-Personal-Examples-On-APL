# مثال 716333 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vend, map tag, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716333-words-vend-tag-first.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter winter"), "", "حالة 2")
تأكد_يساوي(ف("item banana silver market light"), "b6", "حالة 3")
تأكد_يساوي(ف("loop summer window code data market banana tree"), "c4", "حالة 4")
تأكد_يساوي(ف("code summer brown quick eye silver list window"), "c4", "حالة 5")
