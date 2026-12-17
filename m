Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505747;
	b=quiwIoddDNEuQkGrtH6oZkPVwM15V4PSV2KphBDXw1OOb15tCU3uO9nvfMta0q8RC1Zs
	 Tq5NLdQGlyu6bj6gCkroChEnjtbFbVV7pJp6ADXwG8B/KlzArk3l1p7joQzpgGU/jzm3Z
	 xlu7OvrBFAY/1/RMpRRqhSzUf4AXCCsG2pogpUd1GrSV9Lhz7KoyX2X6l+XqmYPTqqnzK
	 gzto3lgz9+Dgm4+7Wmk+nehEzoQuxx8fnOZrKxx1fr1E26wBW2tnQIFUWJwofnd22sno7
	 SS8XTxREFdMHPMQzv0PiMfPG1t45RRCjFPEKIercSuuXecu0OiDnz1lcXBbsKPoc1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wPzX0PsGsrf+QHgPbCjQpNh9Q6fsk812j23wcXY30AM=;
	b=GIa/C84B72MTMk4SkwPaiV4etVGVJ/IdYlohyjw+h5Ehf61Yb6sM7jm0zT2niTe1w1UL
	 KHMQFNOxGG5xbLfZutrBsQ1Iwd/Ca8/L2qnFeBpTM6gBdtjtxgw0Yh+O53b1Vn8EZPrIq
	 T9FOgGjYqw2r/0L1z1VxhLwkk25EvDSftStA+IAir1w3XX5g0lE+zcFA9V2pWzTqwWgPQ
	 Hi+vHFqlYfkR5AThhDre95GWrMtuU4LGgCu3X3AxQ+W2kLc4Rzh9LDNf65AK3P78rpA/h
	 YlVj/PwmKcIhbrzSbvBHFyNw7VMP75Xfq0aQaDQwzcAMFZV+wH4RCQA37tg/tscU67A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kA+PuMf6;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FA2606A329
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 11:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FA2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kA+PuMf6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4241415e9.2
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 03:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797505745; x=1798110545; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wPzX0PsGsrf+QHgPbCjQpNh9Q6fsk812j23wcXY30AM=;
        b=kA+PuMf61a3QPW2O5KtCqXV2IMgNUmKWxImVE2SsmUAqJfjfG3SyqXuOEFiIKuIl78
         hZMBc8wygRzXjBfhfecY4Au5O/E5c3SEoGdTBf7zSSzZUbZeNymIMLXL4AZiPw7JC0Lj
         tGT99CivUVZYbqVkd3n/1ncP78NbGdU/60uacMIObLvkIhYHgcI0Kt5lxxkCiogUTLkb
         diVldOUpATSare924wcLNviobIcdWnPekwyBDcFZoLZDal1GXL9lOS7BJ1UVwWUe/jlk
         nmVd77T+lzQklTCe6wJafw54ouxMqrs3vWsfJNiqC4Ljr4RamFEgr8Lkljt1x6qJ63JK
         +iwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505745; x=1798110545;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPzX0PsGsrf+QHgPbCjQpNh9Q6fsk812j23wcXY30AM=;
        b=NNq6YNgQsmFmYdwmHpk4BqZB9IFud0wbrDDTeeGnzx3TKvKB8Nyh3GLS93pjxXDiH3
         a1UOcYC/GKCdU7Ku0JUM3Vcw0CAHMwK0UCs4PbViTFEeOk9DM5pg8Wb+D+eZrH8Y2tK/
         aYY63R/IpL14GOy1KaBm8JCbr67T+dGoAFTKzJgFwqBogm1lOvkUB0/V3VLiY2GTi/YN
         zY0wxLNp7YvISpvRq0XA/azm8QDk42lV1E3lJP7CliiZQRtuWcLW70pvwOPOzyaBGmxy
         oeV58V/Kv+n7TJoNhrfBjtYIhj7T5dDNxfCEelc7ZePam2SZoInitDXmCh9tfObir859
         R52Q==
X-Forwarded-Encrypted: i=1; AL+hErGIaGINliC3/+0kwCC9yjSNd+s7D1Z27Rz62EBhGQX24E9cUo7eEqwVSILOfD41+uMzXv10dzrU5Q9siw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH2fe2oazxKzxbkJjeJVQeXyINYWKfW/vz89SsT1TnC7IgYHiiQ
	MbE9Owqtlh+/NJK6G5GX+6zQ1v37e4W1oRtSH8BekO/+vikNSEC/EgumvpOCpoCKL0Q=
X-Gm-Gg: AZFdTZdtK0eMMfxCv1ogIXRl5hN+QGx8BbYARxm1uYQN5ZgybFEVbe5NRHcBP7mGuc9
	3ETVVhhgbZ0TZiD8kXYYZhE2VUJ/UKNKcBhgf0591c1DCoNIwlqRfvxdlEYvBMHmJB9wAsVdSSg
	hsGptzA6lVWA4sM00qzQEgynxCpzIP9wuX3IpoHFqkbEyrIGnmhEnPdfShlPilpz2trqnmnwQO7
	XEvt3/fjJheL4cpsBQnMGNiauy+vyuU4aPv5V9hwQvstpbkCVcRzZdp2ahAAwYWtgyyOW81TT9W
	BViOEBq89JJ9ZWsvH4egZuYuLdJsXXheAl5Lf3m3pqkQRUW54eF/yg+ywffGsPjgtWJfB21tSsN
	jTWh2yHSkHzUg/3ygETOTVVWX9uymU3FzOxrIYcVuDGLhUOYGHBzg1ZpWOqpxgz+8E2FCePPJVd
	XxjfKW5utJkCwqI/JuNjhubcusc2gDpgJDIiUYi4k3rAb6ALG3hc74m477F7Wl+VoUSvlk8NeNw
	zuNJ0aAPW42ANDNkZ/EKp+9t6IIQN3G+BkSkzDyuA0L8hE3uhyDS9Cobe2mJ1t/9uxE8vLNLKsw
	q26/nYJ3rSe/HdQ0Rfl2qYQYMYHwIyloHBdyQvP7fvvd+DxOyo2q63oBSq5FD792A8FrQLsk4eq
	Ct3yaFF7SkOEjGV7LJ4XxAtiZiRdZMFphCgeeZw==
X-Received: by 2002:a05:600c:37c9:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bd9e0b0e15mr24309985e9.10.1797505744854;
        Thu, 17 Dec 2026 03:09:04 -0800 (PST)
Received: from localhost (p200300f65f125a08b4975bf55e8fe523.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b497:5bf5:5e8f:e523])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm11389026f8f.52.2026.12.17.03.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:09:04 -0800 (PST)
Date: Thu, 17 Dec 2026 12:09:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Linux Next Mailing List <linux-next@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, regressions@lists.linux.dev, Arnd Bergmann <arnd@arndb.de>, 
	Thomas Huth <thuth@redhat.com>, Daniel Palmer <daniel@0x0f.com>, Mark Brown <broonie@kernel.org>
Subject: Re: [REGRESSION] Re: linux-next: Tree for Dec 16
Message-ID: <ayPCgkfneyw3mUrc@monoceros>
References: <ayK0NugVhE9_u9Vt@sirena.org.uk>
 <ayLK_VgvwdSZITco@monoceros>
 <0449b3f3-0195-4189-9a2e-06edd5c3457a@app.fastmail.com>
 <0209c9a1-30f9-4aa9-8527-748b5dfab110@app.fastmail.com>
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
	protocol="application/pgp-signature"; boundary="z5apuoxurzboqx3w"
Content-Disposition: inline
In-Reply-To: <0209c9a1-30f9-4aa9-8527-748b5dfab110@app.fastmail.com>


--z5apuoxurzboqx3w
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [REGRESSION] Re: linux-next: Tree for Dec 16
MIME-Version: 1.0

Hello Geert,

On Thu, Dec 17, 2026 at 09:07:31AM +0100, Geert Uytterhoeven wrote:
> On Wed, Dec 16, 2026, at 20:26, Geert Uytterhoeven wrote:
> > On Wed, Dec 16, 2026, at 18:44, Uwe Kleine-K=F6nig wrote:
> >> next-20261216 fails to build ARCH=3Dm68k allmodconfig. The culprit is
>    ^^^^^^^^^^^^^
> >>
> >> fafe6f4bfbb5 ("m68k: Add helpers to read and write the 68060's PCR")
> >>
> >> (from
> >> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/geert/linux-m68=
k.git=20
> >> for-next
> >> )
> >>
> >> conflicting with
> >>
> >> 625b37748a14 ("treewide: Stop defining __ASSEMBLY__ for assembler file=
s")
> >>
> >> (from
> >> https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic master
> >> ). The first introduces a new section protected by `__ASSEMBLY__` and =
the
> >> second (together with it's parent) is changing `__ASSEMBLY__` to
> >> `__ASSEMBLER__`.
> >
> > Thanks for your report!
> >
> >> This can be fixed by using `__ASSEMBLER__` in the m68k tree without
> >> further coordination (as this is provided by the toolchain and doesn't
> >> rely on changes from Arnd's tree).
> >
> > I believe I have already fixed that yesterday?
>=20
> I double checked: commit fafe6f4bfbb5 is not present in next-20261216,
> but in earlier releases (up to next-20261215)>
> In next-20261216, it was replaced by commit 7a858fda92cad89a, which
> does use __ASSEMBLER__.
> M68k/allmodconfig builds fine for me in next-20261216.

Indeed, I was on next-20261215 and in good faith believed to be on
=2E..16.

Sorry for the noise
Uwe

--z5apuoxurzboqx3w
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsjwsoACgkQj4D7WH0S
/k4X/wf/eLcOs0Wx0yHM+VKgJXD2V8EmpH5Tc8eEQJdd9xSasiykoPz3B7ujLKFl
83PaMhzklv+RGeskFWoQa1IbRIo0FCox9Rs3kX8hpADnnBQYaI8Pq7lKThijVzez
gum/uK+e2VhBR4aXgWKAvHDDt409/BbO8I7k+njvSYuYpDq2GeSuOSp2r5wlLYJK
bnMXYmTE6zyZUs9QhOV6NfNAwF0qBU027/LsuXP0Cmt5/4tMCZYkC4AU0Ze47Hr3
fFLjK61I6VQENNRmmgqQqRnpnPeIOV20F29lThmq4+2khZfkGgIP1O9uPZW+FkcX
9bcWleDu0+m8dr/l32oosibYPBvxNw==
=tSRD
-----END PGP SIGNATURE-----

--z5apuoxurzboqx3w--
