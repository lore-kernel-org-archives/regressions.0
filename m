Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.6.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807232;
	b=O4DzbSs7Okznrch8JhbMhAR/pHicOG9hvSNZ0RKDJgwBJPURy7MEj7S2k1lWtXWnEMJF
	 700GRZeLHtgRGTRSWj1Cl1IbG5j1z35z6I6KxnHaVHBiatZP82CzN4BaY9raOyiBir3x6
	 XHQM0UygcPknOR83ulVlRiWQOtq6Fs9OIf6UQU3OMKDrk53ckZpWwLZE15bRt+abiEZ+S
	 fLmiPLnc28dVm7YurBg6H8P+9p8tRNLeAtI2Oa/LPcmcKTJnMdRcUzwcTrqK/q9cHJ58H
	 9npw/Z9lxtoEz3p+v54sY+IE7TulHGAHiGRqzUs0BoYnNf1pBFa6EsLjVeVEj10ROeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807232;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=MtkKNrlMHOkoOEBqSFILqBM/Pfkc20sb51o1mhR08W8=;
	b=ovLdosvZCqzC4r+TQ6rF/jXy6IXFOgZlRcGTqGOnHIzqmbfCO5MCB/EgSKhfDIGI+xb+
	 oPuEYEqtISP+SacchuLQA6x8OS2uCkE3zJDmgceVZdRVz1dJ/kamNIOtcOVINa9Rl1Qqd
	 9VkFFnpZKpi4Yn4YMcAWDZreO+KpYr4JW0Nhf04Bvj6Z6g0QthkCqWW+HQvcZ3wwuMWvp
	 Lt70lCs+Z7zjS6b+CJF/jgGrmrigYTuNIL+V5oIt9D+r5kweiCH9CBtUjrlhLehrqRjMY
	 zEBkH5SUYgwS0oMDeQPwfNKOMQ5AxsZqF09oK4+YeRRLS/Qad4kvnGtt53NFlh3PLTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=plamper.org;
	spf=pass smtp.mailfrom=rsend.plamper.org;
	dkim=pass header.d=plamper.org header.i=@plamper.org header.a=rsa-sha256 header.s=resend header.b=m9d7sKH6;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=AaINRAeb;
	arc=none smtp.remote-ip=54.240.6.27
Received: from a6-27.smtp-out.eu-west-1.amazonses.com (a6-27.smtp-out.eu-west-1.amazonses.com [54.240.6.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FDE606A330
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 09:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FDE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=plamper.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.plamper.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=plamper.org header.i=@plamper.org header.a=rsa-sha256 header.s=resend header.b=m9d7sKH6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=AaINRAeb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=plamper.org; t=1796807230;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=ttVbDXAESrUkfdJjfVlf6QFvSf4Y7VNXYlihlhyS+cE=;
	b=m9d7sKH6j3+ukY3URAgB2w90FlNEoGulZjAPzA8u5qawwTNk2k78yDNp07nKO9UJ
	oV5yOoa2bSHgqM1njc33zN6QJiIC5r65ZFXUcBbFwGEelSH3R8qKf09jnhXvmdlpxOn
	nIhMA3Fu30I4UXNh6nFQU4FzA9W9xg9NHvgm3lwY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796807230;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=ttVbDXAESrUkfdJjfVlf6QFvSf4Y7VNXYlihlhyS+cE=;
	b=AaINRAebyWt0UhxuX43Mt2VxNybUPLlqP1V60FbqVcWWLXRBwDlcIaJCYquDQLQi
	Rq6LcYCZw1bFSKhsTScWuEolX7k6WCCCbsYemPwNMzLu7fnyhN2RTD7QAn8WCce5l5q
	r8XIaiAa0uEnRVahtw1uREqgIgYreS13i/evBqN8=
In-Reply-To: <80698ae4-fc25-4813-9bd7-ad423a2ddcf8@leemhuis.info>
References: <80698ae4-fc25-4813-9bd7-ad423a2ddcf8@leemhuis.info>
From: Felix Plamper <felix@plamper.org>
To: linux-input@vger.kernel.org
Cc: regressions@leemhuis.info, jikos@kernel.org, bentiss@kernel.org, 
	edouglas7358@gmail.com, hadess@hadess.net, 
	regressions@lists.linux.dev, bluearch@t-online.de, 
	erikhakan@gmail.com, stable@vger.kernel.org
Subject: [PATCH] HID: logitech-hidpp: map Signature M650 side buttons to
 BTN_SIDE/BTN_EXTRA
Message-ID: <010201a25a0e840e-04673503-7183-48df-b9dd-cdef0c557843-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 09:07:10 +0000
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.eu-west-1.Sw8hhkdcFV1Jv48eoSd9T/PdcdaaGD2FHsmn8ZbG7K5i5ZGicKkVGZpxTgmAo0b8qBT5TIaKIDvLFxUT2JYBzX2mmPYCVr21Q6WrIYM2Ls1QxuEEPO/T918BlhElb5KDJ2Tzrvxrl6s8Q99Dy2uZtmx+6ucyEPUxJX6R7n2EHDU=:1.eu-west-1.mn4CV6NdxyxonKM+/Hjvd874GJxbRQyaS3Zo0NapPlc=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.6.27

Diverting the Signature M650 side buttons via HID++ 2.0 mapped controls
0x0053 and 0x0056 to BTN_BACK and BTN_FORWARD instead of BTN_SIDE and
BTN_EXTRA, breaking standard Back/Forward navigation in Wayland
compositors, GTK, and browsers.

Map them to BTN_SIDE and BTN_EXTRA to =
match standard mouse button
behavior and USB dongle behavior while =
preserving press/release timing.

Fixes: 81a2f7801c11 ("HID: =
logitech-hidpp: enable reprogrammable buttons on Signature M650")
Reported-by: Felix Plamper <felix@plamper.org>
Closes: https://lore.kernel.=
org/r/74ce70a8-8faf-4bf0-8967-e5b4a4418ced@plamper.com
Cc: stable@vger.kernel.org
Signed-off-by: Felix Plamper <felix@plamper.org>
---
Hi Thorsten,

This is over Bluetooth (0005:046D:B02A), not a Bolt =
receiver -- over
the USB receiver the side buttons already emit =
BTN_SIDE/BTN_EXTRA and
work as expected. Since Erik's series targets =
Bolt-connected devices,
this Bluetooth-specific mapping in =
hid-logitech-hidpp is still needed.

Best regards,
Felix

 drivers/hid/hid-logitech-hidpp.c | 4 ++--
 1 file changed, 2 insertions(+)=
, 2 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c =
b/drivers/hid/hid-logitech-hidpp.c
index 60fc6b86a0..b2d756afb0 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp=
.c
@@ -3642,8 +3642,8 @@ struct hidpp_reprog_control_mapping {
 };
=20
 static const struct hidpp_reprog_control_mapping m650_reprog_control_mappi=
ngs[] =3D {
-	{ HIDPP_REPROG_CONTROL_BACK, BTN_BACK },
-	{ HIDPP_REPROG_CONTROL_FORWARD, BTN_FORWARD },
+	{ =
HIDPP_REPROG_CONTROL_BACK, BTN_SIDE },
+	{ HIDPP_REPROG_CONTROL_FORWARD, =
BTN_EXTRA },
 	{ }
 };
=20
--=20
2.56.1

