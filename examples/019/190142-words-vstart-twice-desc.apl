# مثال 190142 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190142-words-vstart-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket"), [], "حالة 2")
تأكد_يساوي(ف("orange radar bridge fox"), ["orangeorange"], "حالة 3")
تأكد_يساوي(ف("night purple eye yellow the item loop river"), ["itemitem", "eyeeye"], "حالة 4")
تأكد_يساوي(ف("river pencil item cloud winter ocean"), ["oceanocean", "itemitem"], "حالة 5")
