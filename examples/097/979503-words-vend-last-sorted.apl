# مثال 979503 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979503-words-vend-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river"), [], "حالة 2")
تأكد_يساوي(ف("light radar summer radar cloud item"), [], "حالة 3")
تأكد_يساوي(ف("brown forest planet tree window"), ["e"], "حالة 4")
تأكد_يساوي(ف("winter moon market tent data silver orange radar"), ["a", "e"], "حالة 5")
