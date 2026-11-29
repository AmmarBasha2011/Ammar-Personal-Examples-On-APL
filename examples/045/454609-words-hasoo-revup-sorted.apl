# مثال 454609 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasoo, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454609-words-hasoo-revup-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter moon"), ["NOOM"], "حالة 2")
تأكد_يساوي(ف("pencil moon item kayak bridge garden"), ["NOOM"], "حالة 3")
تأكد_يساوي(ف("noon garden market jumps orange"), ["NOON"], "حالة 4")
تأكد_يساوي(ف("dog forest data yellow garden silver silver"), ["WOLLEY"], "حالة 5")
