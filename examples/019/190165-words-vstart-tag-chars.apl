# مثال 190165 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vstart, map tag, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190165-words-vstart-tag-chars.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the dog night"), 0, "حالة 2")
تأكد_يساوي(ف("yellow kayak market tree orange"), 2, "حالة 3")
تأكد_يساوي(ف("river garden orange night jumps summer bridge over"), 4, "حالة 4")
تأكد_يساوي(ف("list pencil window tent summer over moon lazy"), 2, "حالة 5")
