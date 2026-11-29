# مثال 979766 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979766-words-evlen-first-sorted.apl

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
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy level"), ["l"], "حالة 2")
تأكد_يساوي(ف("river moon river jumps yellow bridge"), ["b", "m", "y"], "حالة 3")
تأكد_يساوي(ف("cloud tree planet lazy fox"), ["l", "p", "t"], "حالة 4")
تأكد_يساوي(ف("stone yellow moon bridge item dog lazy winter winter"), ["b", "i", "l", "m", "w", "w", "y"], "حالة 5")
