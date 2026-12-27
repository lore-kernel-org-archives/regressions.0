Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380150;
	b=wq3qrQwdGkikCfkd4vJkvYkDXBzbsJDBgcWXK9d/WBadf/Tnb+m6eTrz94Kth/9paV28
	 T5lAgh58i+unA6Pxx2UmMFpMqLkcxnSMpracbaD7djrqaxUqIH975JTHbkWOcTWvXACaj
	 7bAA85qxu8YP0LQktv82l/oVL6wW05/1QTR6ABm2O04tjhS3Sj8HEAEzFA6/rLm4HG8ok
	 afZw86ElpBluhp/r7+eBz8g8FUyFWqpS3QJJaB+2tU2XEGEvKyYifauTtiKE9frMG1jUN
	 2zSEXRXLKTWdcWhx9US9UiLrV3aCCS3mSWrgqD03OpiuWuSTADoHHrIFck66f8KigFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=;
	b=wUZtj2bAEKq3zcSJh7KkiyYgATBhGWPrMP6uzzR7pS/VdIFTITPnwjg2q1i7Km8avhq/
	 OEtpqKCsAfN3Asr8j/L8rFaCcGxLum3EgDb/bMzYHqEXSs5T1bqZe+ZuUregpjH5MBXgl
	 QmG0q+evJ4SIzVGTIeWS3zQwWDTCi6CGersOPeiVxS5/FB1QaYENkM1WpfMY9jdHcWFkT
	 Z57I5RAWdEZ3eukMrUPRPQUfw/S674cmhjl3XRDwfxyCknwIKmRz9d+iGf/mRZ6DJy4zl
	 IjL/QxU0EIQewv/K5kIDPSDlOXuKRLh7s8H1+TSsOXg6LgjapTCEqBMD2YqEttehGsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kzRDN8F1;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6553606A320
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 14:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6553606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kzRDN8F1
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so3642421f8f.3
        for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 06:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798380148; x=1798984948; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=;
        b=kzRDN8F1P173vNBi2hWm8Fm4zlU0DRplLw/zObBCs6NuzvC+YfjfpnYy4Von6UQ4jC
         N0wH/c54sVLkAjcQ82Jko+WqS++Cuy1HO/UY6iXMXhbySshYnrX+Yp5dZ0ITe22GW24t
         yFEJhFDDI84r8o0ZnaLu2NIL4eceBnJUGZtf6dBPntDhqijtjo/W5a+pAupEDJVSSodr
         gyWrHow+tjhJqI+XcSlWnN6qNvqAPWUmEHGT2BRhs6CEAji2msASEhuQP0ieAmPuTVYh
         SayzDKy87ZmpAfk9QhFcmHhB3So1BA7aHv8RLY/dJcHIv8UlBUvEamCt/RRhlO+pvVLf
         OA4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798380148; x=1798984948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34E1ot8SPGzh4OhsxdRJmH+DLvyut6gctsfrvja3238=;
        b=dnbcu1JRquwhgL3mqOcYCG5q8tsGv45lN5+LDwQCkjWlbwCLqo/JgqicKKUQ+mZMeY
         p7IRSRM1KtE4F+bo3aM2WHx3fMGvrz8bCoKUplK23uA1J2GgZU56tfjm3UI4uPgtNMSy
         EwLPIzA1e6nAUocgGIqd3QeqjPk0magiCG07/vbEAGKLqMgZQTICcO5mpPPk1UpZfoE/
         bwjKXzrMK8tngNMQhOWR06bcrydeL/UBPn2SiRFIwn/+j6AD0WknnNFdKYCm4OGjhO/u
         /t5MYallh/GhI/ovcT3OEMRJiXqPYSLve45nPOWQDJH9LMukRTfMBzKdYHNgzLwozHv6
         ancg==
X-Forwarded-Encrypted: i=1; AL+hErHil3kN4b1PigvqT6gkdhGI5OEJdQ+r+qakrlSfVlNo8bhlRmZMSmJsVm3hx0CY5+wv6md5JohkSqTNBQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFrZ5V0kpp6aHSIJJEjGUe/okw/Ta1eNc2aDCaRxHhHVaGCvarT
	leC4jaYuqpi/2YKzfUT0P8xL6s4aL+GYne2DsfZVyOF8Al0SxsGVdgb6g3VwmjoVglk=
X-Gm-Gg: AZFdTZcpqHLmUxchZuDQ5nsbX8ouUuMnpG3Hrxl40PnEcPnt81AotpNGP+faK0wTbtZ
	wOTPzsX8w//Rote4lIZhZKRCuJl7VhhoqdY/K2EUmJNtYLuQ9UgmRYuUMZXiwoJf3MIOMs9gX8d
	w+dC85nW1Fou+M53F6zz2sNzAcwJaOXLDoy86to1JtJ4q9m/r+FAEYJGS9jXawKwSCSXohZJt+D
	WSJs2e9lLrqt3Gor/HdalAcB2Wy6V40Y7cEcM3qVyRRvIPGEPexmSC4Z8Lf7WpXoX729ocrAKmP
	wNr83zirvjjn+PvFCY7Nw+lM2thHqbyvazfi/O70rhyCxA186ruL3BAyhxJBN9ZIsQOVOl590wX
	CjePu9PP7wQm0BQDUhxCI+e3oyGxuPPOitkTlAGgGQfjzFFFWl6c7a5oQrvHP8fNWVOplsXerKb
	iIP/WwJSaIuHq11DfM3TCxJoX4WDhKTxpbddilQ9GAvX7RZQTtmp289YOQfXFPMkQOnMrxlFMeq
	bxZbmmIDIrUy7u7vw1IEpMTfRjpUjWgLHcjP85nVPJcPjRRYcDSgqZy4DN0tRKwg8fMgq15/7f2
	cBGsOYB7odBCP64V/ca4lMnGidaXO1C6pyHo8Qw8nnwVMSLUycQnf1qPcv3QUD14VnIMZeNKGoz
	LKw==
X-Received: by 2002:a5d:584c:0:b0:4f1:58dc:890f with SMTP id ffacd0b85a97d-4f158dc8b3fmr10995053f8f.9.1798380147828;
        Sun, 27 Dec 2026 06:02:27 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm52625271f8f.50.2026.12.27.06.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:02:25 -0800 (PST)
Date: Sun, 27 Dec 2026 15:02:22 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azEZi38YEIVuAT5v@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
 <azBmJwDKBRqGDbs7@monoceros>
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
	protocol="application/pgp-signature"; boundary="dwodsxigpgly4lu7"
Content-Disposition: inline
In-Reply-To: <azBmJwDKBRqGDbs7@monoceros>


--dwodsxigpgly4lu7
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

On Sun, Dec 27, 2026 at 02:26:15AM +0100, Uwe Kleine-K=F6nig wrote:
> Hello Stefan,
>=20
> On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> > Could you please check if os_check=3D0 as mention here [1] avoid the is=
sue?
>=20
> While the documentation suggests this would work, it doesn't.

After some reports in this thread that os_check=3D0 help, I double checked,
and I still confirm I get

 62.30 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
 62.93 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
 62.93 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
 62.45 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2=
712
 62.52
 62.53 The installed operating system (OS) does not indicate support for Ra=
spberry Pi 5
 62.60 Update the OS or set os_check=3D0 in config.txt to skip this check.

in the bootrom output with the following content of config.txt:

	# Do not modify this file!
	#
	# It is automatically generated upon install or update of either the
	# firmware or the Linux kernel.
	#
	# If you need to set boot-time parameters, do so via the
	# /etc/default/raspi-firmware, /etc/default/raspi-firmware-custom or
	# /etc/default/raspi-extra-cmdline files.

	# Switch the CPU from ARMv7 into ARMv8 (aarch64) mode
	arm_64bit=3D1
	os_check=3D0

	enable_uart=3D1
	upstream_kernel=3D1
	kernel=3Dvmlinuz-7.3.9+deb14-arm64
	# For details on the initramfs directive, see
	# https://www.raspberrypi.org/forums/viewtopic.php?f=3D63&t=3D10532
	initramfs initrd.img-7.3.9+deb14-arm64

	# Inserted by /etc/default/raspi-firmware-custom


	[pi5]
	device_tree=3Dbcm2712-d-rpi-5-b.dtb

Best regards
Uwe

--dwodsxigpgly4lu7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxGmsACgkQj4D7WH0S
/k4IaQf8CxsN1htLgIDfClkzmZuSQKEiDXj6LY8GE08/8RdECwxjNg96zR0FGXgT
gVlnQuqk4QUM646lNarQTs58LTHXdNqfi6jdq0AXgpFgG5dq06mspIiLHy5fIBCL
IMtLEMFvQs97gQdrNvqT6MElVwvlClTZJJBidg2/FexywF6nBwC2/xKYvhbcZ1zZ
xcbZHdvEdN1YAvIhKSLoh5bWe4IeptB4YxO7NWu9OkQiXvldSl0fu/22vhqP7xow
kzAqjtv6kMK5OzbDLY+j0fkP2S66QroIZLtdcgj+5/sZtCps/2xHsQIDOZsqiXHn
Cov0H+LQkSBdE/opnkN13hJ+gb6wog==
=+yhH
-----END PGP SIGNATURE-----

--dwodsxigpgly4lu7--
