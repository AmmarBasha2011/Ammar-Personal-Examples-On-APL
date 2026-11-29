# مثال 980835 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasoo, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980835-words-hasoo-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket moon pencil"), ["mo"], "حالة 2")
تأكد_يساوي(ف("garden night apple forest data"), ["ap"], "حالة 3")
تأكد_يساوي(ف("radar dog tree purple ocean window"), ["tr"], "حالة 4")
تأكد_يساوي(ف("summer winter planet river silver garden planet summer lazy"), ["su", "su"], "حالة 5")
