# مثال 980783 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasoo, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980783-words-hasoo-upper-chars.apl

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
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge bridge"), 0, "حالة 2")
تأكد_يساوي(ف("summer jumps tent silver garden"), 6, "حالة 3")
تأكد_يساوي(ف("tent tree dog garden orange radar market"), 4, "حالة 4")
تأكد_يساوي(ف("rocket star pencil code list the tree silver the"), 4, "حالة 5")
