# مثال 191542 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasoo, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191542-words-hasoo-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud tree bridge"), ["eert"], "حالة 2")
تأكد_يساوي(ف("moon tent kayak night"), ["noom"], "حالة 3")
تأكد_يساوي(ف("fox brown orange eye apple yellow pencil rocket"), ["elppa", "wolley"], "حالة 4")
تأكد_يساوي(ف("jumps silver kayak orange code banana level"), [], "حالة 5")
