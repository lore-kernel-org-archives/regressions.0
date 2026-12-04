Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.25.134.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382295;
	b=kf+67L0AD91lgg5dLoADWlIlVyr8DqZC209lVpkRPPzVKAUTxa2uj3kMD/VpNoqOhS3z
	 sNsAAi9lFlPAfyMG7mw3IhIv4IE9k6lGi+0EEdMK3nXXWfhkjeAnxah6zAnCyV00WHx0I
	 ihfE8sjqSYySSOZ7ybNvmjiWJfwgM+2eftRh/rjLNv75XEnzFjYacDkqrXBTCklYR4X0a
	 hmDOi6u+Bsg6AAZ2/FwE4jUeTmkZKoKM9zjIIukHMlnyMA4gfHmJUogCBi8G4WFZPghA/
	 Ktsigiyb1Q+CkXU6PC7R18eIHKC+1IfgcFIxnhsmP1aUmUyw5vBtPQX+m1joSR7KitA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382295;
	h=DMARC-Filter:Received:Received:Received:Received:Date:From:Sender:
	 Reply-To:To:Cc:Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-UMS:X-TOI-EXPURGATEID:X-TOI-MSGID:
	 DKIM-Signature;
	bh=AW8SMZb6W3zms1VUyJ5a/Ff0/XfySZfBBJIdMArE1yE=;
	b=NeIwz0gYiy8Ovcn7UHtG4I68wjnX2AkyzvIYb+Zwdilr/7MD7Cx5uIh4Iq9+8tGJPlKc
	 ksSgqRKX5wdRTBE0suf1cV69wUGQnFILLl0TfVtSWdbzgej6TRfeD3F/cDmDi6jP0nX1c
	 QiiLcvNgLxXZePqTt00UZoPxZVjVUZmEIPvd9rBcTQYPgEDJhfZ66RY1PEpsBCeWHz+Oj
	 1HrKm7Sgo3+l5LfUoS19fWFp8jU87t9x1E8VUVDX5eKJeDsgvTaX7/5fmWo52EDSH7aa7
	 hxZ+/fbYoMnnIZWZWrBtDtccWPhPCEJLTW5ijqdyUZ06/LPNTL+Ibkky8U8zsssClSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t-online.de;
	spf=pass smtp.mailfrom=t-online.de;
	dkim=pass header.d=t-online.de header.i=bluearch@t-online.de header.a=rsa-sha256 header.s=20260216 header.b=owPISVym;
	arc=none smtp.remote-ip=194.25.134.21
Received: from mailout10.t-online.de (mailout10.t-online.de [194.25.134.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC1A606A322
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 11:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC1A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=t-online.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t-online.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t-online.de header.i=bluearch@t-online.de header.a=rsa-sha256 header.s=20260216 header.b=owPISVym
Received: from fwd87.aul.t-online.de (fwd87.aul.t-online.de [10.223.144.113])
	by mailout10.t-online.de (Postfix) with SMTP id 95A1C381B9;
	Fri,  4 Dec 2026 12:04:32 +0100 (CET)
Received: from spica35.mgt.mul.t-online.de ([172.20.102.134]) by fwd87.aul.t-online.de
	with esmtp id 1xZR5S-0eR0t60; Fri, 4 Dec 2026 12:04:22 +0100
Received: from 141.26.71.178:45126 by cmpweb01.aul.t-online.de with HTTP/1.1 (Lisa V8-8-10-0.0 on API V5-62-0-0); Fri, 04 Dec 26 12:04:22 +0100
Received: from 172.20.102.128:45978 by spica35.mgt.mul.t-online.de:8080; Fri, 4 Dec 2026 12:04:22 +0100 (CET)
Date: Fri, 4 Dec 2026 12:04:22 +0100 (CET)
From: "bluearch@t-online.de" <bluearch@t-online.de>
Sender: "bluearch@t-online.de" <bluearch@t-online.de>
Reply-To: "bluearch@t-online.de" <bluearch@t-online.de>
To: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>
Cc: "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	Douglas <edouglas7358@gmail.com>, Nocera <hadess@hadess.net>,
	Kosina <jikos@kernel.org>, Tissoires <bentiss@kernel.org>
Message-ID: <1796382262707.170544.84722c5502e2a4ab2299606885eb75a74ebffa4c@spica.telekom.de>
Subject: [REGRESSION] HID: logitech-hidpp: Signature M650 side buttons  no
 longer work as Back/Forward in applications since 7.3
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-UMS: email
X-TOI-EXPURGATEID: 150726::1796382262-277FDA37-F2D4C6E2/0/0 CLEAN NORMAL
X-TOI-MSGID: 366b411d-59ab-4875-aad2-c5df656b3bfb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t-online.de;
	s=20260216; t=1796382272; i=bluearch@t-online.de;
	bh=AW8SMZb6W3zms1VUyJ5a/Ff0/XfySZfBBJIdMArE1yE=;
	h=Date:From:Reply-To:To:Cc:Subject;
	b=owPISVymtuv7VnR9rD9XqA3yQSsuQ0z82wrwLdEizi/8LedZQHQdBSvI6aFEQ4Mdy
	 NYWnVaLSN3cYAYu/hJ/LRNP+8PwaiCeo7lmajxh0iH5uM55iyYeqg76ZWdZ1dxAD2h
	 SLtt76648VnSODo8rD+jzxfx2FpZjYw3GWGbaWOR59d2ZfTa9DQcD5QNi5crVKBH4V
	 VDPczrj4DiBaYUqBoaYJJHJdE238XaF5ppcVGbXVKZ7JMwWo76G6FAEtEYAN0fUlSv
	 3mahuNzXy4sN8/2t3qdqMzZSgbAhtwznQ0V4ngpLq/TdJXE4oDQ3q1zdDID41zQI0O
	 qtwFD7iDwkt6g==

=20
Hi,

after updating from Linux 7.2 to 7.3, the side buttons of my Logitech
Signature M650 L (Bluetooth, HID ID 0005:046D:B02A) no longer work as
Back/Forward in any application (browser, file manager, text editor).

On 7.3, evtest shows the two side buttons as BTN_BACK (278) and
BTN_FORWARD (277). On linux-lts the same mouse reports BTN_SIDE (275)
and BTN_EXTRA (276), and Back/Forward works as before.

This seems to be caused by "HID: logitech-hidpp: enable reprogrammable
buttons on Signature M650", which maps the diverted HID++ controls
0x0053/0x0056 to BTN_BACK/BTN_FORWARD.

The problem is that userspace treats BTN_SIDE/BTN_EXTRA as back and
forward. GTK on Wayland exposes BTN_BACK/BTN_FORWARD as buttons 11/10
instead of 8/9, and Qt's Wayland backend only maps BTN_SIDE/BTN_EXTRA,
so applications ignore the buttons now. With wev I confirmed that the
compositor (Hyprland) passes 277/278 to clients unchanged.

I understand the patch fixes the press/release timing of these
buttons, and that part is welcome. Would it be possible to report the
diverted controls as BTN_SIDE/BTN_EXTRA instead, so the buttons keep
working the way they did before 7.3?


System:
- Distribution: Arch Linux
- Broken: Linux 7.3.6-arch1-2
- Working: Linux-lts 6.18.66-1
- Mouse: Logitech Signature M650 L, Bluetooth, 0005:046D:B02A
- Desktop: Hyprland (Wayland)


Thanks,
bluearch=EF=BB=BF
