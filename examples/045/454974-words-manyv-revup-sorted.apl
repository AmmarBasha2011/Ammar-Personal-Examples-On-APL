# مثال 454974 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454974-words-manyv-revup-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item market"), ["METI", "TEKRAM"], "حالة 2")
تأكد_يساوي(ف("lazy planet eye orange yellow"), ["EGNARO", "EYE", "TENALP", "WOLLEY"], "حالة 3")
تأكد_يساوي(ف("moon list kayak dog moon purple the rocket"), ["ELPRUP", "KAYAK", "NOOM", "NOOM", "TEKCOR"], "حالة 4")
تأكد_يساوي(ف("moon eye light dog fox purple market"), ["ELPRUP", "EYE", "NOOM", "TEKRAM"], "حالة 5")
