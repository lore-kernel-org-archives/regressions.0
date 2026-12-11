Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021067;
	b=FDHthnm8qLL52AArbfY7ZigxObYEwS5Lqk0PZlE5wTsIYYGwG/cyLvV+BsRvAw2/G7wj
	 sGyUZdpx7TAqdckLKjIN2lMzAbN7nsb4Kprzn0RkaU/xJIveMKXsKB6/eQ3cLLPLd/Tl6
	 hu8+fzMKU2QNJhGTiQMhlUloW9zimeprJ3hXASvtcnh6AyvX06C5TM9jILq4I4Y7iIoBR
	 I9MAK7SMfAQrABlA64IKsfBlGOjLpOf4zODpgJTu2UHHlFvm5yv2/qvCbZCwWZkdyuAwK
	 zqU6+QQVEpevkNErPL3uZT4HSnwbWWvc0NoBcxMYIX8i1A9BaG1nSCzRGma6mWQDZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
	b=TFZOUJbrW7/fGVB99g6c8G1Hd6XPPiJetxb7oydM+N6E9kvcBGQEnBBCBkRfIgNt0i2J
	 P+rMoeJLp3lmkQi2SYSrVcI0xTF93q+coft7q0NsHfFRzMkhV1eXJPfv05ewvQkCY18a7
	 6JrWYqzDION+KzFH7hoI3OJjqSQRnIzyiKOtXFbI95hL/PZgzUMy5P3LcinCDpgmA6BEW
	 h5JNnnNTgumvPxwIgtAfwL7uG+E0PZogoWgSTs8Q4KG/pzdrMx+ggI2FLhLievqNYu72b
	 j/uV+BhZthR8R9F0ABg6sRxnay7d655qBzFeFDr2xRCYS9NxdnQ2I2OI/86Ikue0w1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8p+HDUk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C39606A32D
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 20:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8p+HDUk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so12797995e9.3
        for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 12:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021066; x=1797625866; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
        b=E8p+HDUkJJlSkUYG5gi2MOfcO6rJQWLXpcMyf4GsHfoDgWRJea/FbYKf4mQf27oi4r
         9ynNa7CUmNc18J3EuPfb6o+VFItxQ6m6DBfVj4moWZbTkvveEsB5SqkCFeZRY/3o4g0i
         WQjd9mEgSU8tgdhV+QTE1kwv3OOiWDSbtlpoTRu6Ds0KddkqGLcIW1+YTBfNLZ0SE/L2
         UvI/5W7TXDw0Oo+S5jQDQ25RQxxrLDDxU2o3gxNiU20aQZqpBdDsbR9fzf+NAIyw9g4v
         A65rCWBSUHyCmIl1mvhaJthoCVcx7cPDiROdzfaW/904wYdsIwsQUD/odk2coyPxVZmw
         Ox4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021066; x=1797625866;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
        b=dMuB+fKNDDeFthuXgyIkw9qFhJJapMSX3f4stzniySyrcGq3Xe68EjC44bX994PlH7
         h+SltljZQgScKxPLtSvuOyYk0CcUdnAKCRLsDdER9wlB45ZfHhZWZK80tfbnrKQzDPmf
         EIkhmp//FAI7HtI4leliHNLXQyiFGew0raPJCaOgU69v66wDQt51i1Yh00Ix5DN5UeA7
         qb4+uCqZ/dSPXqaWgoHSwAvccKYwuwo9TpZh862DVenU1zkWSdKRFsW2lLO6BnFaPX9W
         aTfTwSJ2TKqh8v7s28aPmH3fFe1WGBnEXO2pD9RPIZOV+ZZn8fyDj8La6TFoHwhh8a2B
         4+Tg==
X-Forwarded-Encrypted: i=1; AL+hErFp1OdeCOAs13g739DD7SC31TADxBrF1DZRYoba0kfmiNaHSXIYkSnezxoK1QvQefMPln4tXEmUKy2UGA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9eQYndwvSx6yclWzaC/3uQC1KPwN3YLUviX+yC9yhsE/oGe08l
	x/2hvOJhZZS8XATSp8YfeWf68kh6HdqWFlXmHHVlCZranQgi90rHWNvf
X-Gm-Gg: AZFdTZeAdmSenLtqOPB3hCzNZlGZyPBi8IIywUk3ruhBMfpRYF0O/ZpLUxtpsiQ0K1o
	Y89Hia03JcdNxSqLh9zV3cv3RcRhVNcu1nSTrmKwEr9zrMPrNN22rklbavcgdpJBW8z3L7Kac+y
	dIdAmUt6nYkUia05TXwNa0Zf4kNNlcWTewL4FtUho+Q5WcNM3pdXeLTSJh3KEkY5tEyvWHSbnTH
	7BuAW3duZ8ZutOsFlgnyoI1oqIilhLtkk2ePfAhbkOAz0+15YLJsHaqSXUOwe4KVkUAD1SKPKtG
	u3gjUNlXWbQGVzERDITHe1zCR7ClQpIq6fZVBRU44xzbLksnxXLQfp/MxP7db9N104blkUPGBZg
	7ebygYFigAYVwtvxis1l80W+F1YQ8N2GTGIadfdDe/NUv4WA+AaigJobTaF6bB23D9t+Rbo6ZIB
	+OPW3W54Y6h7Fw+GPUYZhjg5MAd0Ot3P1NL0t1JHcnTq6vRvH7dXtq3E1WMAn2U8DPWj9uxvK/Z
	oGv8cwprcoCFEicFwVTd6EioVWcH4Qe9EbS3Wh06p1IfqcDNl/EEgSddbZXFNE3I2Agzj159OEo
	M2WtIDnf+tBSMJDC18LL31IiRheUWD2VQwMLNooJg4N7FhZWt0RPOS6jwt0=
X-Received: by 2002:a05:600c:4e01:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bc290e4118mr74572385e9.33.1797021065733;
        Fri, 11 Dec 2026 12:31:05 -0800 (PST)
Received: from foxbook (bfi64.neoplus.adsl.tpnet.pl. [83.28.46.64])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm36867915e9.0.2026.12.11.12.31.03
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 11 Dec 2026 12:31:05 -0800 (PST)
Date: Fri, 11 Dec 2026 21:31:14 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Philipp Plocke <philipp.plocke@delta4.net>
Cc: Mario Limonciello <superm1@kernel.org>, mathias.nyman@intel.com,
 gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261211213114.749d5c95.michal.pecio@gmail.com>
In-Reply-To: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
References: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
	<20261210204623.0092a2a2.michal.pecio@gmail.com>
	<291bb21a-3a96-4587-a04d-56051da98343@kernel.org>
	<274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 18:39:50 +0100, Philipp Plocke wrote:
> I have now run these variants.=C2=A0 Test basis is v7.4-rc6 (not
> 6.12.121): a plain v7.4-rc6 build ("7.4.0-rc6-d4main") and v7.4-rc6
> plus your patch ("7.4.0-rc6-d4patch").=C2=A0 All VMs stopped, my local
> unbind workaround disabled, netconsole plus a 1 Hz ping monitor on
> another host for every run.=C2=A0 All runs shut down cleanly -- the
> netconsole log always ends with "systemd-shutdown[1]: Powering off.",
> no panic, no hang.
>=20
>  =C2=A0 Run=C2=A0 Kernel=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 Measure=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 Result
>  =C2=A0 ---=C2=A0 -----------------=C2=A0 ---------------------------- --=
--------------
>  =C2=A0 B0=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 none (reference)=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 warm start ~30 s
>  =C2=A0 A1=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 unbind 0000:01:00.0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 NO warm start
>  =C2=A0 A2=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 unbind 0000:06:00.3/4=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 B=C2=A0=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 wakeup disabled =
on all three=C2=A0 warm start ~30 s
>  =C2=A0 C1=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 none (your patch)=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 warm start =
~30 s
>  =C2=A0 C2=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 none (your patch, 2nd run)=
=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 D1=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 runtime PM off for 01=
:00.0=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 D2=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 runtime PM off for 01:00.0=
=C2=A0=C2=A0=C2=A0 warm start ~30 s
>=20
> The three controllers are 0000:01:00.0 (AMD 500 Series Chipset USB 3.1
> xHCI) and 0000:06:00.3/0000:06:00.4 (AMD Renoir/Cezanne USB 3.1 xHCI).
>=20
> So unbinding only the chipset controller 0000:01:00.0 is enough to
> get a clean, persistent power-off, while unbinding the APU controllers
> or disabling wakeup via sysfs changes nothing.=C2=A0 This points to the
> chipset controller, and the regular power/wakeup flag does not
> prevent the warm start.

Right, 01:00.0 must be the culprit. Still not sure why unbinding it
makes a difference. I thought that this was having a side effect od
disabling wakeup, but it seems to be something else.

> A udev rule on this machine sets power/control=3Dauto for all three xHCI
> controllers.=C2=A0 Setting 0000:01:00.0 to power/control=3Don (runtime PM
> off, controller active) for D1/D2 did not change the outcome.
>=20
>  > Also, if reverting 555040535119 or its backports helps, I suppose we
>  > could try clearing the OS_OWNED bit in xhci_shutdown() - see below. =20
>=20
> Reverting the stable backport 1ea683080998 on top of 6.12.120 gave a
> clean power-off in two independent runs.=C2=A0 With your patch on top of
> v7.4-rc6 (C1/C2, and D2) the warm start still happens.=C2=A0 In all patch=
ed
> runs it printed USBLEGSUP only for the two APU controllers:
>=20
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.4: USBLEGSUP 01000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.4: USBLEGSUP 00000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.3: USBLEGSUP 01000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.3: USBLEGSUP 00000401
>=20
> The chipset controller 0000:01:00.0 printed nothing, also in D2 where
> it was kept active.=C2=A0 I cannot tell whether 0000:01:00.0 has no USB
> legacy capability or whether xhci_shutdown() is not reached for it

I suspect that netconsole stops working due to the NIC receiving its
own shutdown call after 06:00.x but before 01:00.0. You could patch its
driver to do nothing on shutdown, or use a serial cable instead.

This xHCI chip must have legacy support capability, because otherwise
it wouldn't be affected by 555040535119. My patch seems to be working
as expected, so it likely works on 01:00.0 as well, but for whatever
reason clearing that bit at that time seems insufficient.

There is one quirk which puts the controller into D3hot on shutdown,
supposedly to fix spurious wakeups on some Intel systems. Does it make
a difference if you boot with xhci_hcd.quirks=3D0x40000 ?

Regards,
Michal
