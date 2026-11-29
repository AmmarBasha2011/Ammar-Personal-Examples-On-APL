# مثال 981000 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981000-words-late-two-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level forest"), [], "حالة 2")
تأكد_يساوي(ف("jumps forest the fox garden"), ["th"], "حالة 3")
تأكد_يساوي(ف("orange pencil purple orange level fox market"), ["pu", "pe", "or", "or", "ma"], "حالة 4")
تأكد_يساوي(ف("bridge silver level bridge night list window"), ["wi", "si", "ni"], "حالة 5")
