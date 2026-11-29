# مثال 453235 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453235-words-vend-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon"), [], "حالة 2")
تأكد_يساوي(ف("radar rocket banana list"), ["bananabanana"], "حالة 3")
تأكد_يساوي(ف("jumps banana code river the radar window planet"), ["bananabanana", "codecode", "thethe"], "حالة 4")
تأكد_يساوي(ف("kayak jumps eye apple ocean window forest window"), ["appleapple", "eyeeye"], "حالة 5")
