Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463116;
	b=XR2sRYmRWTYyYTxtH3u3PgRu1A9JOIrgfxNx8wysUO6SOWQ9u8+PzSuDgqBOO12qd6b0
	 25sXEhvvMMvbMBi6SVEywhb14m2fD3CUXBTBRBtiq4Uno7YsaktkkXdYioyFuiL/s9C+B
	 UHRRuRl6FYaF2qnH82jLq9eEVlTRr2UYh39vxdSlPVDeKZh0JSlvr/BYiOztjZADp0QFD
	 LIOWcPZdrnUKul2dAWJkiozROscbUKtpL52nMk7CU9s+MqRIiCS8hhVm1KAZSHNtXB/uy
	 jlKAdfhD+T8mEdWIDu7USASQOA4D0o1tI8EOeU30bEOKUz1oIgvOL3EQaaTbBSn8CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
	b=m5xXuKNh/Pn1QHWqFPCY/rWv1wNnq7Wg9E8AL8RdZM1lUekR0MHiB0HMAZhjX3Rbg+Y2
	 odaGtM9kbhto39hVwpTg4+tkS4GfXsiXFIvV8oaFy+B7zXmg1aRitwvwDwipbRL90O1Ca
	 C4Lv5eTlk9MkIYvbUlD92Kjh1LW5QCnfv/appkn6A0VFIGELkiNVgcfpsE1nAWImGr3Nb
	 zn0Q5rQ5H5kYNoyHRNTYt6+Ivdn3xzFE0l82nVLPWHRpCcJTq3iNurSOQHvX1eQlZSPxc
	 X6oFqesYDwEJUDIqzprQmeggE9Wjsmb0xHP+NA7UAd7T1pOp3SmIDLegaEPYDrix8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="POF/WL2k";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9D8606A68E
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 13:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9D8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=POF/WL2k
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16819c856so801096f8f.1
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 05:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798463114; x=1799067914; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
        b=POF/WL2kqaOyPHG5KIGO3GYaPHM73w3ZWXp3F0Tuypc92yTYl7WcF4gkmRQ43qSRJp
         p0zV8SWDbKhl2Z0T/GH5vMBZzm8FKBKycmnOCMBY7QkTj7ZeBDU0QEv1ktdzx7Va20WV
         RTsl+pOw+3pufgRTleF3eM1vnu1/16D4YtZPxUcSbwKxbUpAAluFZ4gWOq0UzwWjnxHM
         GXKJr3IXEThUawgzN5qvSIsPyBD95xdvIXMlInaB1W4Wt3LE85yHDeO+zOLG9s07dNFK
         sFSN5eM+oNbw73QqtmQcg6tMnMUpn0lfiuxPild5jJyO7WW2eX/iDS6Savam3BkV5Vga
         E7aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463114; x=1799067914;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
        b=s25ltUgh8AdQwO+6UDnZx7MCzp6IAD2ygSNAeUV6aJDLaoxQasr0V2R9TxFUXu5jBa
         7639Jk3T3ouojBp5rKAbt4Ie9nq3xWn5QtA/daPPvRNGWz+CyNzIRt2V3MFzCJS3QbsV
         eKFLaVzTQmVIjVllIQv6oMJWa94eXF2gRMM0b8x3z13oxLJdb/lWbEoyB4tEmUCdI78J
         qYUCJQ5BZo6v+9oRQa2RLJFHGEdrHw3fKWGcIGfeiFmdNszx9/OEt43sylwh94ka9poz
         IGqX8DeU9S2kNT3I32ARHTd3UvFJ4OJUu13Sa84AlZZcqLSHY+nZqYh8fTR4WOBJTLUj
         4gOw==
X-Forwarded-Encrypted: i=1; AL+hErGQwFtQn9HvQb2H+LECfAwuyo4YGxGdZWmmTv1VXsk2FXvj9s9eh0zHncJAhyx+OE6uIvwP31jinC7meQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF4SaoC/2Fg/9GWuTxRGKwMKHxiKfYFWFk2o0sqlxfDVdyrQvq2
	A1OllZJG1h3GzzmNxCyiWJHuZiQWyDZEuDmkjw7JTEtey8M3eAJydkoTNUnH1MrS+lU=
X-Gm-Gg: AZFdTZckZKCFOSsg+CkctQK5PmNktXMTWBXeifu1wj9cuMxvDH9CInq/Mi8/49Kkksi
	VEL9eCLUsGA0vuWenANFzJmoksVRCBrIcMRxyZfQWR+gdeDF4eNmkZ6nVIa8Ozjp8uqrp351P/W
	Z5T1Ysig32a8J1jo6DhK9K+j7oAGUnSlH09o1huAl2ud0kJsnOugNYOc6C+eR7OEvQ/kBEsA6oc
	3Cstox2EqoRJYKQZlqcomhzKO8hTY7tMPMCVh2tVmlCAbl2QusQKX9JPxwArh9ujUtTJkvZKH5C
	GQb8+Nciy9lIxZ+UefDbGPG/nlc/pZwhSWWxTvR1nMW9CFXBKQY1AKUxjRR+fyEogQVr6TK9iZK
	A8PojwBaqaSiN+HOC75U1bOSAzaSPrcfaQEwIgpo1V/6eKh9cUzVwTmvUHQjdkmQ6Pc75HuX5c8
	FWv8RyJ51e498//qBgU7m4EJ+FOKy4dGKdSO8uYd6fNCKFRaaP1wXF+iYwFqEm0deDK8ZgyoKZk
	sAkR9gGSDCJvywa1hIrqRTXvMX0H4mxP2PMK8fnsoZS5tN+u8EK6V9vtBMpeSYJQpAnpHCVKq6R
	VwanDVW4RwYUQ23djVFlqirHM/bHVDDvvhrNnGdG05k7gin3tNlcu+CF
X-Received: by 2002:a05:6000:2109:b0:4f1:490f:d653 with SMTP id ffacd0b85a97d-4f1490fd7a1mr20379976f8f.12.1798463108738;
        Mon, 28 Dec 2026 05:05:08 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm34829351f8f.35.2026.12.28.05.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:05:07 -0800 (PST)
Date: Mon, 28 Dec 2026 14:05:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azJTnz5xJot0kk_C@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
 <azBmJwDKBRqGDbs7@monoceros>
 <azEZi38YEIVuAT5v@monoceros>
 <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gtmpciduthpzgdgi"
Content-Disposition: inline
In-Reply-To: <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>


--gtmpciduthpzgdgi
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hallo Stefan,

On Sun, Dec 27, 2026 at 04:13:48PM +0100, Stefan Wahren wrote:
> > > While the documentation suggests this would work, it doesn't.
> > After some reports in this thread that os_check=3D0 help, I double chec=
ked,
> > and I still confirm I get
> >=20
> >   62.30 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> >   62.93 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2=
712
> >   62.93 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> >   62.45 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm=
,bcm2712
> >   62.52
> >   62.53 The installed operating system (OS) does not indicate support f=
or Raspberry Pi 5
> >   62.60 Update the OS or set os_check=3D0 in config.txt to skip this ch=
eck.
> So it seems your os_check entry in the config.txt seems to be ignored.
>=20
> Nevertheless there was a related issue [1], which has been fixed in the
> EEPROM bootloader. Could you please tell your firmware version?

rpi-eeprom-update tells:

   CURRENT: Fri 25 Sep 15:59:09 UTC 2026 (1790351949)
    LATEST: Wed  2 Dec 07:14:07 UTC 2026 (1796195647)

After updating to the December version os_check=3D0 started working.

Best regards
Uwe

--gtmpciduthpzgdgi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyXnsACgkQj4D7WH0S
/k72Fgf8Cl2n2CqUKeZwS17Ox9sdkZYvE08fZu60Eqw97UMuy8D46V1VN5wMcyI/
SPtMIsruehifOS09DZeEPBdI12poYdMFx8iXdOzXIZIch0ktIqD8eF8I/EtDGxj7
HZP0jYl2++3AkP3L8LZ8GmgUu13fLyZ0Yf4vS3rym6aLhnsOViqhAIDebLgZOBm4
q2c8nmB5WeYFFKmTiqkEORbIN6Ze1ZWnaVnDhl+jnZJReGeM3rBos05dB0DYly/8
0f6mu7Qm8cu7aawIvEW2RZp8dY1gfyFi1TxFuXtqWci7Ra/thJL1R+LRkTuZXMMY
YdLT7zs3TTOMoFBi3B6YBdwrYnQVNQ==
=Q5Be
-----END PGP SIGNATURE-----

--gtmpciduthpzgdgi--
