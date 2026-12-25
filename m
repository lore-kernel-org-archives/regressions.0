Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203985;
	b=3C21c4qPlgw0tkSWOwNZZDjswZZD7LNTdx03JVr7AM6gq1x0iQwXJqCvux+g3F4O+h10
	 BLEQN007F/lhP3ljNt+xQNEv8dn4XmRRPsj4xWHiDnoZWHMBzwdLNpguXZ2Nyb3jvVlX9
	 ss8nFsUxwYgGxaUQjq05ROJbK1f7SaG8v9fYuEOrbqCqnXaUtGnMdcHRdFLkk35rCvv5g
	 FJ47itEujp3zTZjp6eUmAYDKy8MHnXcD/mCYtZWPTF6Wli2HuCY6wD3puEpg0I11ROCX1
	 qD9xbzwASLYfUjSfRoFvU5s0pqgiY97fZTfnf7OPm0AikduQOt10l3+DqbGLu0r6L3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=;
	b=cofDS+N0Uc/Xtk3wiISy258PrbLt6ZiDcSf8I7SSdkAMEyVDbYWAUtA4WqO+fIxFBmIT
	 Aq9foDOKggdut2XtirBmp1jvTXoivpVqtwjtEKV6Mj5l83/FAkQoHjmoki0qeK4Am83v5
	 T4oCdk4sWqEcSZjvTT4YomltqMQtdd8nqiM8cGixSwmfVCRGCZJPAu7WBdfgt/3yF9q0L
	 Fzs86fKUU3TI+TdagM+cu9q3QlDBM+Br0UX6AiQNcz0Np6m+6Y+HzATrrRMt945Re86oC
	 zv7BWq+nhnqZVgosvxcGyuerpfBDNw2P/yDSGutQBSevAvDm9vFTVJ3LR2AXybPDqCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENsqvMj6;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA3D606A320
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 13:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA3D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENsqvMj6
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso24572305e9.0
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 05:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798203981; x=1798808781; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=;
        b=ENsqvMj6MNgil4TZZOp6CIVKwtDUVYn7+BtZEazj0GWMIEz4SH94XUsbfIe97iACC4
         fSx9KTAd6QbN96D8whrOo8CrVmwA8bP3LJ+6YAmYwxrvl+LVq53jfRI7P33FqHNTi+3O
         5mp7/op0EJ5DWbTGIhLtQKWtFvNWpmUNxlkGwLqBEa/txNl1sFgeNXKh0UtGxZODYYra
         mXy1Aj7ps/eyVns1qZWi2Xo5uolkbTKFZeBGdEiMny5C0TR9HDVBVfI83WkyzPI2Iy1u
         cXwCze0hrCY9gFN2GvDOxHRnX3HwyMNv+aZoLrQ7knhXq/Qo3vvWmOM4japmmogFd5rv
         M86w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203981; x=1798808781;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h8KvdIJbkP6v5w19kdzjTTH9reMnaeLlJR9Jf9LtdRc=;
        b=POXpgR1EB+L6SUR9UNk0NbMUTv5FKhmjG5+4ItBg6lRuRnwWD9+ZXMzLDOw8TsFY0E
         3pYfXNoC6EVkoJWK55FdyBPLAVwNyDFqGJv9WPufWn6CXhCMe95ntEJ4i1Z+SdXl6/V6
         bsjrhwAnpblW9d8nEcWkqUDsJ1dTxkDhyRKXD1kjl6k+d8vppvtrw1axA96Q6YG0gKFP
         OCYKDTywT9kuwMGLnvGTFJbx09DxvPK81QoZ35SeVAm0WOsqvWuvXGXpJL/WKHta1nQa
         g78H2dRMPK9wLf2nEf9KM2o888e1Rcqm36ZifmrH5qMhhqa7K5/ONJZiuGii5AjopZ03
         v4+w==
X-Forwarded-Encrypted: i=1; AL+hErF22Hq0fVApkcnmdjzkiNsHybdS9Qftgr0AoWwaf4AKUjcmTuEAKEedUysmJpITrlr6ERam+3YAYT+Arw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFaw1dXsKTeiEdwpIAuDMKud+3FXzP5mObflltR+lkFOqv0ZHgc
	aDJNOuBZqzDL/ZNAW02EywNE6YqdSp+I+o0LAEFKNyTavNZYtmobBIG8chp0YeXodfw=
X-Gm-Gg: AZFdTZco22EVNLIjRz8bxacmtViHvLw0dSFFiINq5InRJLJEBS+k8cskA9fhdtYY8yX
	6aIYU6sCt1vGeFv2wKTHp6og9D70eBKA9U73t29MzqihTYAoAWyyPodIIzStrWwsxFLrTb+y1Ij
	FwevteCnST7l2pNMMhB/8ZpDyJfwKpafKojx8Nc0ESvONKz9pneBr7DCsxKygRA7Yd1bsYb6Hcr
	iQSYGPT9ghCNcR2a6VAv+89zccCmXj0bDjjAc46mkr11QT/Z6oN3THGfoihQOf7P4jb9F4+ePJl
	/yF0ol6+V5PxvnMmm9Q4JaX0Em+eWLJpfBhacVe8lpoaFFAVUdeIfeI+oRw1V+OFHSSU511V/MJ
	tSxmo43k2JbGTxDSTTvlu2PlPTicKHNRZs0HMFDvXdZMdRuZ0sHLEZUrLGnpR9T8oWB6/2CsbSW
	lRbCwWmrgMMTtC3cE8ZRJJvdCkHxRWtrQmfq1FL0Y6fq7VtaTuvjrcQh7yuXuVl9kJsukvE1S0I
	Nb/gb5PfpInbv+/zX28tyN0l7qOrE0nOJveaWQcJ45jVkFxbCBTQFzcSHgvWc3wuAVYTCvQK2me
	v/cQc5z490iqoUgutdqnvCOTcIr6XCkg6ciojHwDJvEnFH5/zOyB52U=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr193196975e9.11.1798203981139;
        Fri, 25 Dec 2026 05:06:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm423057925e9.8.2026.12.25.05.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:06:20 -0800 (PST)
Date: Fri, 25 Dec 2026 14:06:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Eric Anholt <eric@anholt.net>, Stefan Wahren <wahrenst@gmx.net>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <ay5oircIf0RCLGqV@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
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
	protocol="application/pgp-signature"; boundary="a5rkli6i5r6sfyam"
Content-Disposition: inline
In-Reply-To: <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>


--a5rkli6i5r6sfyam
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hello,

On Mon, Aug 10, 2026 at 01:46:34PM +0200, Gregor Herburger wrote:
> The bcm2712 found on the Raspberry Pi 5 is available in the d Stepping
> and in a c Stepping. There are two separate dts files. The
> bcm2712-rpi-5-b.dts for the c Stepping and the bcm2712-d-rpi-5-b.dts for
> the d Stepping. The d stepping does not set its own compatible/model
> string but uses "raspberrypi,5-model-b" through its include.
>=20
> These two steppings are not compatible. Booting with the wrong dtb file
> causes a crash at boot.
>=20
> Add a compatibles string "raspberrypi,5-model-b-d0" together with a
> "bcm2712-d0" string to allow us to distinguish between those two
> steppings.
>=20
> Fixes: 44839e2ac8ec ("arm64: dts: broadcom: Add DT for D-step version of =
BCM2712")
> Signed-off-by: Gregor Herburger <gregor.herburger@linutronix.de>

This patch became v7.4-rc1~162^2~19^2~7 =3D ef76568f5191 ("arm64: dts:
broadcom: bcm2712-d-rpi-5-b: add compatible"). It was also backported to
7.3.x (as v7.3.6~2456 =3D e5038c8f5007 ("arm64: dts: broadcom:
bcm2712-d-rpi-5-b: add compatible"))

With the new compatible string my rpi5 fails to boot, the bootrom emits:

	...
	115.27 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
	115.28 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
	115.88 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm=
2712

and then restarts, yielding a bootloop :-\

Patching the dtb to use brcm,bcm2712 again makes the machine boot again.

#regzbot introduced: ef76568f5191

(Not sure if I'm supposed to also tell regzbot about e5038c8f5007??)

Best regards
Uwe

--a5rkli6i5r6sfyam
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsuakIACgkQj4D7WH0S
/k7COQf/XoE2Nc6RQWd43HATcXr9DMVkx3qJyKmKjtYM1uEE2owbPONUFWb6PUQD
la6DGDLe1edkbAmKFvTkCkn/PDjBhwAG8fP8PwjINrGQAggDFMpoG5AmFFKaHta9
h0ZiKrWHxFV2aN9JQ9MCscQNKVge4euFzRQv7dXr3ZJvPmpjaE9T9w5VgoF438jL
S/qp9PXE8zvlLefecoCHhaMlB5UWEoNUvwYcEO6e+B2neMQtCxD2VG4k8zMiW+g+
Is/cXAstiH8JCoTqwwoJOY1qhgaSnOw0kV21Ap7ZZIPpEhvOZFh66qFg6R+AUIlS
ocv7PnP8a+Q9ql8CH0YyLfze5PuvJQ==
=beIZ
-----END PGP SIGNATURE-----

--a5rkli6i5r6sfyam--
