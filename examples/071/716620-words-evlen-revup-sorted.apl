# مثال 716620 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716620-words-evlen-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over"), ["REVO"], "حالة 2")
تأكد_يساوي(ف("yellow ocean jumps pencil dog"), ["LICNEP", "WOLLEY"], "حالة 3")
تأكد_يساوي(ف("quick the summer item item market"), ["METI", "METI", "REMMUS", "TEKRAM"], "حالة 4")
تأكد_يساوي(ف("purple quick brown star pencil banana moon"), ["ANANAB", "ELPRUP", "LICNEP", "NOOM", "RATS"], "حالة 5")
