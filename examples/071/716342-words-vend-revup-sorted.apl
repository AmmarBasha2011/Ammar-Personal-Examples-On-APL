# مثال 716342 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716342-words-vend-revup-sorted.apl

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
تأكد_يساوي(ف("ocean rocket"), [], "حالة 2")
تأكد_يساوي(ف("cloud quick code planet the code"), ["EDOC", "EDOC", "EHT"], "حالة 3")
تأكد_يساوي(ف("noon winter code purple dog"), ["EDOC", "ELPRUP"], "حالة 4")
تأكد_يساوي(ف("kayak market bridge item moon eye apple"), ["EGDIRB", "ELPPA", "EYE"], "حالة 5")
