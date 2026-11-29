# مثال 979376 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979376-words-vstart-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown"), [], "حالة 2")
تأكد_يساوي(ف("forest noon level light over"), ["ov"], "حالة 3")
تأكد_يساوي(ف("item the level noon apple tree window"), ["it", "ap"], "حالة 4")
تأكد_يساوي(ف("rocket jumps noon river apple rocket market tree"), ["ap"], "حالة 5")
