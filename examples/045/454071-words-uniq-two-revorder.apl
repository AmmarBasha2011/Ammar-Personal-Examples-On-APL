# مثال 454071 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454071-words-uniq-two-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden market"), ["ma", "ga"], "حالة 2")
تأكد_يساوي(ف("over level the planet planet brown"), ["br", "pl", "pl", "th", "ov"], "حالة 3")
تأكد_يساوي(ف("forest night data jumps banana yellow moon data"), ["ju", "ni", "fo"], "حالة 4")
تأكد_يساوي(ف("eye item rocket bridge star fox"), ["fo", "st", "br", "ro", "it"], "حالة 5")
