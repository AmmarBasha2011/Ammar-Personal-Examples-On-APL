# مثال 189938 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter long, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189938-words-long-tag-initials.apl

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
    لو طول(w) > 4:
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak dog the"), "k", "حالة 2")
تأكد_يساوي(ف("list item bridge star bridge level"), "bbl", "حالة 3")
تأكد_يساوي(ف("ocean night kayak quick tent night eye forest"), "onkqnf", "حالة 4")
تأكد_يساوي(ف("yellow over silver kayak ocean bridge forest"), "yskobf", "حالة 5")
