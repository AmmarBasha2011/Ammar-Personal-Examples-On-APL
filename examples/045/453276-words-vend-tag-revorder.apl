# مثال 453276 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453276-words-vend-tag-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star eye planet"), ["e3"], "حالة 2")
تأكد_يساوي(ف("summer planet loop level silver market"), [], "حالة 3")
تأكد_يساوي(ف("fox winter tent purple tree star code"), ["c4", "t4", "p6"], "حالة 4")
تأكد_يساوي(ف("pencil cloud code radar level purple purple brown"), ["p6", "p6", "c4"], "حالة 5")
