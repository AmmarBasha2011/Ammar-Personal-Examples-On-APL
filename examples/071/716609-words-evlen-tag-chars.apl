# مثال 716609 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map tag, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716609-words-evlen-tag-chars.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud level"), 0, "حالة 2")
تأكد_يساوي(ف("loop star jumps lazy"), 6, "حالة 3")
تأكد_يساوي(ف("river item item bridge stone orange jumps dog"), 8, "حالة 4")
تأكد_يساوي(ف("quick tree tree stone pencil cloud winter winter purple"), 12, "حالة 5")
