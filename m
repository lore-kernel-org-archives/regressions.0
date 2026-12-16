Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443047;
	b=slvYn6fiw2qUGbXzoCl7DzWOyusVz0+vRQUtK+YIvx9yimYWVTIFubhjcVa3kq4PQKgE
	 PfH9FkTkxUz6EBm1DrrGey5eKMd7E57CwMa6BppNrs9LVD+1hSCsczu1wipY2oCOIzwcf
	 4F9jw9FXAy/ftN8DJ+bDASn0z9qyxvwu4be0vRb5/1aFIMyOiB3rnI87QSdZ2bBwymPz0
	 8HkFysTOxM3l7tuVrTMkxDtc/eBexYa7+dSgDdei7sxAOePOXK0EMejbXzxgvCZnyIN/4
	 HEKxmZnIhQkXu0RROwzojoll2GDT4QedSlaPjW//j5BrYIqEo+W6JugmKomBiorqyMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vp7MvhHM6GprmES4R4AmTOeqSxHO7nJ2i1/rALPXGdk=;
	b=IcVwbFOTd54Yxb2kwNezFKk0OoPUJhEMGjM+0Oe/8/1ZJUvXxZemVb3EUvv79sCt2QbC
	 xISRO1Cru28e3uRQZ9azVpcq9+NRian6O4otLGnwnMvzmISr086ly8VEG2eWzahbeyTvI
	 JPvUk+QzGmK1Skls89Y5n3YqQnlZjNZSrc8JwoVigkgdrmDF5izJJHQtUgbWQhKgj5CzR
	 ZEGHXxudU2QcNJu6it0rNStomRlZtm7KNqbSQlxZbEsgpgsuTcfnnNk9y7v7g0pEpMq1i
	 hmOZGGrleQ11ZBKiZPMpAp1uxF1dguEFRVyJQ+0VzCccBAjjMN/idULEScQvBNpexIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HJwVyWl6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D79606A329
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 17:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D79606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HJwVyWl6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1814226f8f.2
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 09:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797443045; x=1798047845; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vp7MvhHM6GprmES4R4AmTOeqSxHO7nJ2i1/rALPXGdk=;
        b=HJwVyWl6uYD28GSiLmG0kIwH8cFl+5uyRwfQZjoIK5MHgSi9qtFM0noxJThwLO/eO4
         FcfQjodSJm3U4eAmYXunArki4oBi+LKecYjm5xhNUfcqtwFeCtXlarZInDIqlKq6/F/H
         672bAva3+vvqwePzJiC1+12uNW7HPuAO14AFafZ4PffkMKlWij4mbycTBadc9tqJGbL2
         6B47hJcMY3bhuoouk5zVkAtJHDdWeXvmygU25BUxhklQI8zbR9erB2LMqCcV0N6ymW+x
         WqmHtMyNgw6GTDagk7XxDijEWpcqmiYfUxbHUYp5sLYwOZvuQdklIrj4fPqcg2JU4za9
         ferA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443045; x=1798047845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vp7MvhHM6GprmES4R4AmTOeqSxHO7nJ2i1/rALPXGdk=;
        b=VXOn4OofxXOccP1ikNnV1EfjpyLPcGoMhWtT/0bokiEGCB9lS4qAp11/zBmlpp4sQL
         fZL1paFal+WATlUuo9N4OFEIUz5poSSvkfaSeaEfOWd1BoULjpBqCrmCVXea62OUu/7G
         lyIcKHu9GmfUAkgJKuPJK+sTWKgxlWV7io/KlrqolQ18DYcMb3GwDhsv7tzFzjrxiaCB
         rqSFMhAFZh3cLFveiaBACFOxCQ2FPIB8peihYS7SeUSfs9+n96IICrdo6VxrEyOehaMM
         aUZDgPfju1Tiy4MoVhYSV9h64qAoPTRi0Yzqb2KLsjEYvf2tuCNR1gPqEfHWWrnTD8yA
         vO+A==
X-Forwarded-Encrypted: i=1; AL+hErEtZdcjJwLu5wLnU0iZNO1tUeLIRj0xNFxp7cDzQYKBLCdUaN3e+QSnGnCLqDTIX4fma5RyYFvMKsrQMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH+M6UqbOEzsCX6r/rN/WmDRMhLxxIw4Y6ZAWWumduyIuZUoszD
	Xb+g7O8gz+affhEkBgRNqQwyLwB4UJ+9T/JX+5iiHuIUL+fdsayjKrw0oQ57NTaOAplI7faCAzj
	Ta8b6Fcc=
X-Gm-Gg: AZFdTZd+/Ay7/Y7+e9RQfyFCXk5M/pcyJN/5SEz+TdNsO89N+GQKrja++6tzyfNn+Fg
	1NU7KEQluxJ65A3q80ZuFiQKhGV5mDe/PdqYANAmA9FqrvUKN6+7nakpMyA68QClXW3KSh0GKXM
	ms1LTadvCIF2TGdhTjMVAmdCQvw6DvkTulty/0GPQZn39GL9ugN9RKrMKPNeajp1eTPIFtkM1SN
	XfvWcXBT9avqcWJs2aJeLy3Z8Uw5kPa/r/JHeMXiEosr3xPabbXMTITMREPRTw3rPbDBla1fhUu
	23/RXyXgedeGjlGTJ9FNNvMb0PxKBEI5m0y9cycRkKSMHZrFs+lTs1N7nOLN9rRLsnomEW4Qztd
	i9k6H9YCUrdxl4Bzrq6rrKal0ZzomPpJOlakLtCsXd73Lae5COQcX9lCKcBaMqeJ3BY99cFWJNX
	vkPj77r7ETgIkgDrPLf23hpTyKmIBAPx0X6lXKjl1DrH/QdjBxSdJ25J/eRdtZHWtMh2U9lpfgz
	6BE5sTtKrSL+rBDRrYLPn+UBkUZ8J6RDLiqRk95+Tpec0ZhWf4sY0pUeEGFx972gqPrVS6TunVQ
	LSvZehca5ikQQMHj0ZP7Ck3SQVQR6BIZna6Bk59Kg7dQXRvHkKykq9RPzFvSsJ6zKXDgTapZqt7
	G8JsxScpcn/QtAVN4prdc9WZoLwkO8EVr+KYKLaCZSdKMHngFDnHxngrVWg==
X-Received: by 2002:a05:6000:40db:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4ea5c2316b5mr7124728f8f.25.1797443045291;
        Wed, 16 Dec 2026 09:44:05 -0800 (PST)
Received: from localhost (p200300f65f125a08b6cce7510b401125.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b6cc:e751:b40:1125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm7820348f8f.38.2026.12.16.09.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:44:04 -0800 (PST)
Date: Wed, 16 Dec 2026 18:44:02 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Mark Brown <broonie@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Daniel Palmer <daniel@0x0f.com>, Thomas Huth <thuth@redhat.com>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Linux Next Mailing List <linux-next@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, regressions@lists.linux.dev
Subject: [REGRESSION] Re: linux-next: Tree for Dec 16
Message-ID: <ayLK_VgvwdSZITco@monoceros>
References: <ayK0NugVhE9_u9Vt@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="2u3jelijv4uq5x2k"
Content-Disposition: inline
In-Reply-To: <ayK0NugVhE9_u9Vt@sirena.org.uk>


--2u3jelijv4uq5x2k
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: [REGRESSION] Re: linux-next: Tree for Dec 16
MIME-Version: 1.0

Hello,

next-20261216 fails to build ARCH=m68k allmodconfig. The culprit is

fafe6f4bfbb5 ("m68k: Add helpers to read and write the 68060's PCR")

(from
ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/geert/linux-m68k.git for-next
)

conflicting with

625b37748a14 ("treewide: Stop defining __ASSEMBLY__ for assembler files")

(from
https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic master
). The first introduces a new section protected by `__ASSEMBLY__` and the
second (together with it's parent) is changing `__ASSEMBLY__` to
`__ASSEMBLER__`.

This can be fixed by using `__ASSEMBLER__` in the m68k tree without
further coordination (as this is provided by the toolchain and doesn't
rely on changes from Arnd's tree).

#regzbot introduced: fafe6f4bfbb5
(Marking the m68k commit although the first actually broken commit is
e44feefdf971b8ee26e22fa2820e36c2b579e80d. That however is a merge commit
in next and thus not very suiteable to be tracked in the regression
tracker.)

Best regards
Uwe

--2u3jelijv4uq5x2k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsizd4ACgkQj4D7WH0S
/k7+0wf+Pp5THMspscmxIpwZHzU+m+fhpwAvYUFzlcqJB2af9/NSZCMFdt522mlJ
jXSIkHeRmPKT7TZ0q3QnuJWgvBdpHcH5rzEGivRSRnJ8XhtlvXY+B7HQesFQx0rt
+T3D5jjMlKNx+8PJ/r/3KyhQunOoLV0QU7SZx+P24j9ALCtSwwuN1J9Yao+8P/NJ
AJWx37drGLE1rEiypsxMVcfGFJRY5b9sekVP07uYlYXPMhF292IOwPUKjhaGUbZa
Wg3bCdKJ2mhi4eh/07yt5RG/2rOipphW2v+DlRNGd/xriE8VWAr+LHoB2B7UXR49
6W1JfrleKeV9lIv6AdftJZmm1uw1Lw==
=NWsi
-----END PGP SIGNATURE-----

--2u3jelijv4uq5x2k--
