# مثال 190283 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190283-words-vend-twice-sorted.apl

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
تأكد_يساوي(ف("item"), [], "حالة 2")
تأكد_يساوي(ف("bridge jumps market purple"), ["bridgebridge", "purplepurple"], "حالة 3")
تأكد_يساوي(ف("bridge cloud river quick star orange data garden"), ["bridgebridge", "datadata", "orangeorange"], "حالة 4")
تأكد_يساوي(ف("brown brown noon bridge cloud ocean star kayak window"), ["bridgebridge"], "حالة 5")
