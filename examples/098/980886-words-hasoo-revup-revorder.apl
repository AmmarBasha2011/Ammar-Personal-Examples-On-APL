# مثال 980886 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasoo, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980886-words-hasoo-revup-revorder.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver winter item"), [], "حالة 2")
تأكد_يساوي(ف("cloud level banana apple brown ocean"), ["ELPPA"], "حالة 3")
تأكد_يساوي(ف("list apple cloud orange cloud rocket tent data"), ["ELPPA"], "حالة 4")
تأكد_يساوي(ف("banana winter moon forest planet summer winter"), ["REMMUS", "NOOM"], "حالة 5")
