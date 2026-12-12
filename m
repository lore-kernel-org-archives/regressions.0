Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063318;
	b=JMz7ve0HFP0wjvcYI4/6epKqKT2mbpUeq2K0Ly32azzv4Lx5PPojpygSM58PXuigN7oA
	 zPL2IVDqHv5jEkGNRhlETRxcBU8irqoyNRrFqIShYLYE+16tl1wKrS6s9AJJzz+1szybN
	 8QLMZ1mBP4mWpqlmwd/T6y+iXHvfe9y9EJtOtOIUO34D0Yl0y5hazqaw7w7k65cSvkzrL
	 b1FWnGw9AwnSXYDNsGlgZ+JtisDpKY/XepzKdEXR890mxPtF/9ijg31JnVNMXsVRbYAhN
	 4LPT3+UN/SdNWCaSaWiG+GkFeBkrNbW657dQadwEBofhDCryrFG/BQye+Hv+sC6sKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HkZHHTLV/q85h6qlC/ifCT34C4rNLWXXaNvITpnsHJA=;
	b=EMU7TXO45Dp5fjbuGNjfwglxeVquhdNHn64mlhs3UqD48bJ0XFaBsxutpLUkjVIlmWCE
	 rJoLsW+/WJGeoP56frigR82DkN87zyhzTZowv8Snm0KbgOAV46NQ6VdvFgk39dxTuzX/x
	 TZOohcWatFG9q0dgMb/Yxva8jwWG0HBIndmafFJjQwW5GbEUKxad2BeMZcsgmMzILISSR
	 uJbUO9clqcp+8JQ2mROZ+4C5JEFrYZYZitq/jmSzPOGSV82PEr9VKmn2HjeLgP5SdUfUG
	 MhUXo+tRxsq/MmBvNlO+Zvnp6s5DzNc3IL0S1O60e1eC6Ao7Uqh9AOajwVR8jMBqsxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YmDyHWOU;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839C5606A325
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 08:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YmDyHWOU
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so808796f8f.0
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 00:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797063316; x=1797668116; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HkZHHTLV/q85h6qlC/ifCT34C4rNLWXXaNvITpnsHJA=;
        b=YmDyHWOUNTbaLXhpUxvzMucGhZEFiwnn1hHIwutsx8WTGEhfb8AYkOzM/1GZ6cj4By
         AMZ26a3G3Oz/uYcnT6lO09+zY4Ps3r5m75u/1WLx3ojXcYKf+KH1B42T2+1L8O5OgOqR
         RrizSHJmI0XGA302OrFR+D0hP5weAnMMiYnM/Wep9RhuA1o9zqGQRc/J6vOEza2z4Do8
         l8VfSTfRuBAyiv3nyau+iyh+6zZ6qi77H4ETtGHD5F5hIn/IMgCKL/7516uV7Kbbvu7Q
         mBXdluB6Ikty16qolT4wvV72weyJId907LYMgy1mebbNeY80ieGiN2ierjXyeaskT6w1
         PXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797063316; x=1797668116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HkZHHTLV/q85h6qlC/ifCT34C4rNLWXXaNvITpnsHJA=;
        b=V6sy/EIvuRtxEMPHtThbL4pVG0TF9qi5s8Z3LzYq2UaYFQDGxC1kRvPta47RYN1jZr
         Cq+yMcXvIXE8H3ITu9GfLckqucdTPiyDC4aC6r7oAo1ixOz6XJ+J/Rhg5xl6wH3w8oLZ
         n0kZwk5j6HtNiDUcZQ/xIGmlAtgLaEFXhJa7AsN6R16QaAWZgBfRNDI0a836/zKcJRoT
         qkwKt7GDDN2geZkKsDgxEg5WPs9zzQTKSluHePFGhhEjFoTpYl9b7LZk9BpULxJKh4YI
         1t5h+N/kqCBc2NGjk0lXRsqZuLeYs/t2OauJaArZtICBEk8ui9aTJird5pY+M9Yrqikh
         SAoQ==
X-Forwarded-Encrypted: i=1; AL+hErGLd1aVVnuhHUtCrYcibEQr8pWKqnL9MrQ5icZ3bYa2ewBcahSEsM4pHMXhZVOQScUR0aTFi/8ini1xQA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7Si3GV9hxWfpt21LQm13vca29f2lv7qvbPnb0dRuD+CeSyVp1
	d9uet9l13RKenELkniDJ2sHfc4h6GN6c5x+RnAaOYJSoWYTEtJ6W9ThXJf0xOMRgCOc=
X-Gm-Gg: AZFdTZdFtdls4CR/fJJFNdPXRhijw5bnKZJJLbUjAPGCXe0FsRAwp2kgXdVFpwGXRWr
	W+pnI9vIvBHSglGeOGxL3FbcqS4bdZEpQA+HzD4HR2SNze6trSd6FiFqiPEFjCve/w4mHUXQxny
	YQ6hD/FspNusSf9E+Ta7uXDfX5rPeX8gbkOpmcZDyEbZhy5h1UUZqg5mR4Vh8nLYVS92JoOwmgW
	E7lF1gCli+QKsy+KfREAsJscfBwNiJtTXziMALz8YRrWQw7Gf9eEByuPzHGSVpTe+PjZz5Y7G+J
	2ozDNKeRF/Coe5/bR0cqZngqf54qzEeAiWt9cQjrMMXHbW4FBJW9uwZ+XmL71OLd047FQqYgjyf
	VpB9yUn1t4BiV6wtdJGICRIOWtGT550V5v/HJWGFghTypQ9609xoF0tN36RgrI5YmGgSer3v5IA
	iz8yAzPyzCifcs8jeSMF/bmbplqYkXQqaGG6pKXINQtreD8k62+Yg5+yvE5l7KIxqqIpqR4yeWE
	5dzL6BPSTzUjWFGrHNWueMK45QxeYOZYg7I4TCAdw6jAQ9KVbBnV6FR365kkFcz1+m8ixMXqBkl
	5nlNiN/gFu2rGNXeQCjdorlDNFIISUvotZ1m5Be8UORmzuMQ8b6ZDE03
X-Received: by 2002:adf:e00c:0:20b0:4e4:7bb0:8ffb with SMTP id ffacd0b85a97d-4e4b5617f27mr2093677f8f.16.1797063315583;
        Sat, 12 Dec 2026 00:15:15 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79951sm10986590f8f.21.2026.12.12.00.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:15:14 -0800 (PST)
Date: Sat, 12 Dec 2026 09:15:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Cc: dan.callaghan@morsemicro.com, arien.judge@morsemicro.com, 
	linux-wireless@vger.kernel.org, Sam Chapman <sam.chapman@morsemicro.com>, 
	regressions@lists.linux.dev
Subject: [REGRESSION] Re: [PATCH wireless-next 4/7] wifi: mm81x: mmrc: widen
 attempts field to hold firmware retry counts
Message-ID: <ax0BNP7t3aPwinl-@monoceros>
References: <20261104012756.510424-1-lachlan.hodges@morsemicro.com>
 <20261104012756.510424-5-lachlan.hodges@morsemicro.com>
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
	protocol="application/pgp-signature"; boundary="ay2klvq3nmkebe37"
Content-Disposition: inline
In-Reply-To: <20261104012756.510424-5-lachlan.hodges@morsemicro.com>


--ay2klvq3nmkebe37
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [REGRESSION] Re: [PATCH wireless-next 4/7] wifi: mm81x: mmrc: widen
 attempts field to hold firmware retry counts
MIME-Version: 1.0

Hello,

On Wed, Nov 04, 2026 at 12:27:53PM +1100, Lachlan Hodges wrote:
> From: Sam Chapman <sam.chapman@morsemicro.com>
>=20
> The firmware reports up to 8 attempts per rate, but struct mmrc_rate's
> 3-bit attempts field stores 8 as 0, so mmrc_feedback() ends the chain
> early and drops that rate's attempts and success. Widen the field to 4
> bits.
>=20
> Signed-off-by: Sam Chapman <sam.chapman@morsemicro.com>
> Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>

this patch became f8db8817e9579a89282fb6fc6e5f75a4a02c45be in
next-20261203 and later.

For me this introduces a build regression:

	  CC [M]  drivers/net/wireless/morsemicro/mm81x/rc.o
	drivers/net/wireless/morsemicro/mm81x/rc.c: In function =E2=80=98mm81x_rc_=
sta_fill_tx_rates=E2=80=99:
	drivers/net/wireless/morsemicro/mm81x/rc.c:271:32: error: =E2=80=98rates=
=E2=80=99 is used uninitialized [-Werror=3Duninitialized]
	  271 |         struct mmrc_rate_table rates;
	      |                                ^~~~~
	drivers/net/wireless/morsemicro/mm81x/rc.c:271:32: note: =E2=80=98rates=E2=
=80=99 declared here
	  271 |         struct mmrc_rate_table rates;
	      |                                ^~~~~
	drivers/net/wireless/morsemicro/mm81x/rc.c: In function =E2=80=98mm81x_rc_=
sta_feedback_rates=E2=80=99:
	drivers/net/wireless/morsemicro/mm81x/rc.c:370:32: error: =E2=80=98rates=
=E2=80=99 is used uninitialized [-Werror=3Duninitialized]
	  370 |         struct mmrc_rate_table rates;
	      |                                ^~~~~
	drivers/net/wireless/morsemicro/mm81x/rc.c:370:32: note: =E2=80=98rates=E2=
=80=99 declared here
	  370 |         struct mmrc_rate_table rates;
	      |                                ^~~~~
	cc1: all warnings being treated as errors

with ARCH=3Darm64 and aarch64-linux-gnu-gcc (Debian 16.2.0-3) 16.2.0

#regzbot introduced: f8db8817e9579a89282fb6fc6e5f75a4a02c45be

I didn't try to understand the issue.

Best regards
Uwe

> ---
>  drivers/net/wireless/morsemicro/mm81x/mmrc.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/wireless/morsemicro/mm81x/mmrc.h b/drivers/net/w=
ireless/morsemicro/mm81x/mmrc.h
> index f4a90a50e4bf..f6106384b1ea 100644
> --- a/drivers/net/wireless/morsemicro/mm81x/mmrc.h
> +++ b/drivers/net/wireless/morsemicro/mm81x/mmrc.h
> @@ -68,7 +68,7 @@ enum mmrc_guard {
>  };
> =20
>  #define MMRC_RATE_TO_BITFIELD(x) ((x) & 0xF)
> -#define MMRC_ATTEMPTS_TO_BITFIELD(x) ((x) & 0x7)
> +#define MMRC_ATTEMPTS_TO_BITFIELD(x) ((x) & 0xF)
>  #define MMRC_GUARD_TO_BITFIELD(x) ((x) & 0x1)
>  #define MMRC_SS_TO_BITFIELD(x) ((x) & 0x3)
>  #define MMRC_BW_TO_BITFIELD(x) ((x) & 0x7)
> @@ -76,7 +76,7 @@ enum mmrc_guard {
> =20
>  struct mmrc_rate {
>  	u8 rate : 4;
> -	u8 attempts : 3;
> +	u8 attempts : 4;
>  	u8 guard : 1;
>  	u8 ss : 2;
>  	u8 bw : 3;
> --=20
> 2.43.0
>=20

--ay2klvq3nmkebe37
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsdAowACgkQj4D7WH0S
/k5nswf/UiyYu8y0xtFwQH0dRD53FBlsHSqPZ0AIUsgcWleOC2axSCiNYyN940b4
hVHM6TB/uGuVMpo0OkQZZSLWSl8FCyOfY9HG/pjRNWKmwWCIz6XA4Px9/pScB52I
tkxhS6fZSdjQTo/0IN+JaczXA+dJ7WqRjGgxOMqCPSj6Pm8JpS2xQxvEzUVy756t
qsC/9iJ1arjebBuxQOu/nN1weI294N5HVEwKxfYEJMej3tJrhae5j0DC8jrPacJ9
ZYxR4oLCxB8FmxlX2+DOeVOmM2rJ9K5xt6ZbHwowFCzD7tgVQ3YsreR845LsaPwv
cPezwcq0wJnRUqsn5cPiPZ0weUePGw==
=5qfT
-----END PGP SIGNATURE-----

--ay2klvq3nmkebe37--
