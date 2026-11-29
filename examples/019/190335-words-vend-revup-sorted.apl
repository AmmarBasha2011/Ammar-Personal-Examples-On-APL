# مثال 190335 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190335-words-vend-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light pencil"), [], "حالة 2")
تأكد_يساوي(ف("cloud ocean level cloud brown night"), [], "حالة 3")
تأكد_يساوي(ف("loop apple winter tent bridge data market"), ["ATAD", "EGDIRB", "ELPPA"], "حالة 4")
تأكد_يساوي(ف("market the forest noon pencil market list"), ["EHT"], "حالة 5")
