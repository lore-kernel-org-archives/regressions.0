Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334782;
	b=yZfI00buJ4mdIiR1NnqgLa7DDJnrI5tmKDjCTTRM704JbwchqZsOp89nO3+GKuy5/idl
	 37/u1yH1DHNm5M8ZEhrD/ezyoQDPzbGqKfZQ+nwLtrxcMhsoykkQ0suaKX2M9zKx3xzKI
	 QjcmshyHsxmgfyrMcUr3/VtrMJYIOZD+/AqP6Nf7j9BJkHZ+3bQyI487L7r/Fc4BchjnT
	 EK4Khe4zj8CFwjJU+JqBNysep4QagoUwDHmplwvNozkVErRd3cvEtlPluE8KyGr5hHJx7
	 3ctLucwztvft0kt7X1DEq+01O/Cq200fzhZSsEh8kVObyGWZLebPhin+03Y2NrvHs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
	b=DRvZ1u+2M5sxiYF18O7ZAg7aaDvd3fvTahKuc0nFeLPCJyzN+wYE77Kvwn22a8XfSkA2
	 YOrLdkxN8s3b/AGDMW87RXq6Q5WPddprBVeB6fQxfFMHDnoFmTpOBgFVUd4Or1zM1dEh5
	 Hde+Up/D7eR4LD9NIdaj/YzpX4Yg3oAvwoRekscnye3CvDfueh4bBh3hkp9LASla6v8xX
	 Es+eVXzJxCoQ3A8M0SVxl25C7v1PLqV0bojA1VtvUJNdVSZiNy626l9c+1Va4651oNv1c
	 Sbpagn312Pel/zr7bC95sCFpv9XvJf0q9uTREn6m5jLac4U7d+b4pDvBd805m0VZE6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF34606A321
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 01:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF34606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so22584115e9.1
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 17:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798334775; x=1798939575; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=pIOFIhp+rBcvb6EWVkag68wB1vvU4EGsR99Gpoic5Tul4O8SCZNmlLMnd9/1YrAJb8
         cKpoqZbLEE6tjacSs7gVjWq/j3J0GZeXfM0ET3DCMvB33QH0REjtOFNTVCLzobg1ec+Y
         uMMafunn/s192OFb6Dh3Fl2oczOKv7JJl5YMdPSZ8VB5jmiuzksycd5Sg3Ix/YQwRON4
         0IP24EryTWjI0DLUjc4HmxnxcycWRRHoTUQYuSmz1aBYxX9OFrx6BRxV4+0VWsDTtqw0
         PAamC0+vpRvjr2V/F4YMrOtkTrFdVhRh/tQpathfxc5FN4W3xZGwvexXdd524RrXv0K+
         uAiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798334775; x=1798939575;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=t1I5YF3YqcS6kGstjzldJAlrWrMr43dTZ8Tqaa9h/7IbQB4RAjEDm4IHYLHlK6ulZ7
         f4Zzc/ZfEVAVZ16aCLNbpSLvsxv1cX4xjTPuOncdFBJAG8sbnmvpx8YpyPhllYSA68Ca
         mB3SbL7+Mt31sD8zE6LVeZuzXoUdRK7+qWHstVRl6fhoIS8J1hxIhC9OgV4kDa/Nz2rQ
         c6u+ahHdeVp1KPguS9ayWO9x6s6q0yoTf/TS1xzawAcGAJAlXgL5FaTFEocSNMgsr+gE
         qIi2dguDIjYfJdiphiFCG+gGXYuzYUsI56Y2SqsPpPWWEaPMR+d8RcvU8x775w+3tOYY
         SYdQ==
X-Forwarded-Encrypted: i=1; AL+hErGJBdDStTfQSNBy7FOdCTofQoiPE3UzJW/SJIUZmdiRHjLExI9tpIsvnDe6lr+QzzZrxkfBUrsBV5O3fQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEEGYfgAfTESRwHJUOhUAJWQKhMySDxmsoPfKckANPneQMGWo0z
	/EWeefWKwNw408jonpEyapmTXyQDZXY7IzzIquhiERS4vkEgbTyUz+mVet5vdO4pEpQ=
X-Gm-Gg: AZFdTZd0iBTEL8rSr8+X6hRA8zc3luchunl2VHAatKPOcD0bddCTyRjJmvKkb+UUjh1
	yO21/fX/9cQRJ+NG6oQCmurF8QlVkRNnDqZL8s0HKo2PU9NDroLvOc21COpvJSLdvIz4sxfkQtD
	QWppFcpmG6JUC0EHWltlLr5dyrjFQbMFp7g6sA5DMsB8hQlPQfO52wDc5TaHvpCLD+ZNhJnjC1I
	IhGSShN+GYdgOZO6I/fqlzbhOxoFQa8kAE0QCPMT8JN7PeIOJSc/kzjjRcdWKNMBTfpJPR5nQ5Y
	vpi1Ft+Ngwzr7lIjTQCPIGOyKQHxDInBGcWuFh8yQYszoqtu+380qGvPzUK4+jw1wtIGvjsotbF
	u25TDzr+Q7oxC09Nw8VDprS6hkbiqlbfXRD7w95y0F87zhu2SZOqwul77wYgf3i+VEjhpoyOlEQ
	SOmOMSKrcgRgkWlEe1j9f8pV3WHGigEgWCoAxxSx9kX1kfdvs4iB1EbhkJ1dcVnqCLlRBVUeLY2
	CHmwDC8FBVhtTleld/Z4NIIq9fYlwZoR8lhhxCc2/9pRHYyqd02WQYvttXQg+wIxIMkUgJ6aJlo
	GaiSUboDhlTPgWpwtLdPYGjmFgmp9pvbFhTqyTlKudckxN2O49AUFCXx
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr248031195e9.11.1798334774942;
        Sat, 26 Dec 2026 17:26:14 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm52128977f8f.40.2026.12.26.17.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:26:13 -0800 (PST)
Date: Sun, 27 Dec 2026 02:26:08 +0100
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
Message-ID: <azBmJwDKBRqGDbs7@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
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
	protocol="application/pgp-signature"; boundary="cqtue2je4m4gjxsz"
Content-Disposition: inline
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>


--cqtue2je4m4gjxsz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hello Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?

While the documentation suggests this would work, it doesn't.

> Do you use U-Boot?

Nope.

> I don't have access to a RPi 5 D0 board, could you please test if adding the
> "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

# fdtget -t s /boot/firmware/bcm2712-d-rpi-5-b.dtb / compatible
raspberrypi,5-model-b-d0 brcm,bcm2712-d0 brcm,bcm2712

is good enough to make the machine boot again even after removing
os_check=0.

> I want to understand, why Gregor needs "arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible" to fix a crash during boot.

I guess the use case is U-Boot (or another boot loader different from
the rpi boot rom) then can refuse using a c stepping dtb on a d stepping
hardware and vice versa.

Best regards
Uwe

--cqtue2je4m4gjxsz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmswaS0ACgkQj4D7WH0S
/k6XUwf/RwmVXf6i/rSoP0ysM25BPOYfs+onFJiT3Jb+1FJe9p3BEJwT/K5AanDG
HJopUh+h+xKAVLkAvMGsrAFfJC08AbrqMHnYqNh68oSbXENZ8vIdxjquBrf9hBWl
zNWVEWAqWNtyLrJJyCE+UI7i3f3nG6xhLWxTLhgfJTFs1+ZwN9uD7Famw4OmV+o6
cNng8mY05yzsIwTk0nHBs08wucavXvnK446thNVEiTGXmjruLycbCPF5ZKZXhvEl
wkHErZp+fTn5aL0D8BAN0OdPA9b2RwA1sVykro41bt1mNTsndzbqsvrKbz3NevrZ
/yrWd0nVwV75SiZpWJcdFlMz0VuVhQ==
=IIWT
-----END PGP SIGNATURE-----

--cqtue2je4m4gjxsz--
