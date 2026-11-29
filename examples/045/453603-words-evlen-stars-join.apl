# مثال 453603 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453603-words-evlen-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar yellow over"), "*yellow* *over*", "حالة 2")
تأكد_يساوي(ف("dog loop market yellow kayak item"), "*loop* *market* *yellow* *item*", "حالة 3")
تأكد_يساوي(ف("apple planet ocean quick jumps purple"), "*planet* *purple*", "حالة 4")
تأكد_يساوي(ف("the loop level river orange noon"), "*loop* *orange* *noon*", "حالة 5")
