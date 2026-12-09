Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805608;
	b=VQWyrGLcQ0Vn/FhCUUWMA2NXSNl7u4IfWCZE0VGvxY4hQXFrD8BzeetoisLFpzvbUygK
	 Q+KlguDet21E7y7Vz1URvcGMV9pYO+mtBbxn4Iu3hvTEP30C4w0k42IkAkmieQjX3iZ57
	 A0Gam90n0xSLIvxxoV9L9qNryPHWWr2fu070oVlbTxXpYJuo5mRmXnEl7sZxioIiO4/8t
	 W81KFbeHt5lO+Z/ee3ijCz4QqW/FZHaNFRSm5MaJlL38t+a8BKYp8ijc0WZp0wXEvd8I0
	 7ZSoxOoSpuJPKmWPG3S9+K6/kICh8VSNNHaAaSqOZMXWNSlQ2wway5Vs7aPGOSwRFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805608;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 Subject:Cc:From:To:X-Mailer:References:In-Reply-To;
	bh=EmiPWyc0uf7Y2h4S6EZkR9mOREugyAUTwhGc6I/Pk7Q=;
	b=Oft8WOkApqZiopCgqYJxZeqwTwK6XoCmrEPlFAWHcnBjfoJpVgo2YuJnrrHLbgGelRzV
	 RS8gb8FscjyIyL0s2XZYDPcH+B7wFXLKZ5TSHyg95g5M4gpwCaBl+o5JHwvyGNdUu0JN8
	 HK5e/uF897pwD/4ZyUmBrtK3GNzb4v2G5hFDYBUlZeTyTQsOYdrj4tnjdgkgxGEdG6Xbj
	 LkK6HcAUvs1v7VI2WpYjRdOEzjvIPYVSH1wn1mr5kV9l8iqW6Ss42QQ/vY99GS0grkxM6
	 htXJDlg7t8jEpSX59uOK8rQ/QGmypT1+6bBNVhS6sdU4YvJ8nTV8/VYqcBbiOfjNtqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTsdNFwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 84D99606A334;
	Wed,  9 Dec 2026 08:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTsdNFwv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9B1551F0092B;
	Wed,  9 Dec 2026 08:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805608;
	bh=EmiPWyc0uf7Y2h4S6EZkR9mOREugyAUTwhGc6I/Pk7Q=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=eTsdNFwvJM+PRyVYRGqnGPfyiFeHG4cQ/0dqhVwF8FTFp0ySWoXOxjRQmaQcC23iG
	 rb5KyWWvqyryA0krp/3nc3Crx6ZgsSBTXhDdxroCa9x0GEfxOCYdq5fgYyBbUADcCj
	 OWl7kyk53o1anUR65fIDSbXh/MvVnFd9IoayBsIMCxF8k82nvOxXUqIe+EIMeih+pt
	 4elkzmxDUSrORkTetq8mKU+6DkxFjtzjdfE/NQLqTXbWfmjNj1uv6pFVn6WCfG9bkN
	 cpWmT42oHx40BsjzB0eQ7fOa0c9ERtOc3NoOOCtbbNYWPX46/pzcF2JuyfOOG12a6l
	 zImsp0kwyBgXA==
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=860b015cc0861f006f68ab07281639f37a05fc677e8bcbf9375db7f3cc9d;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Wed, 09 Dec 2026 09:40:03 +0100
Message-Id: <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page
 programs from 4BAIT
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Pratyush Yadav"
 <pratyush@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
 "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger"
 <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Alvin Zhou"
 <alvinzhou@mxic.com.tw>, <linux-mtd@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <regressions@lists.linux.dev>
From: "Michael Walle" <mwalle@kernel.org>
To: "Cheng Ming Lin" <linchengming884@gmail.com>
X-Mailer: aerc 0.20.0
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com> <20261209014028.233661-1-chengminglin@mxic.com.tw>
In-Reply-To: <20261209014028.233661-1-chengminglin@mxic.com.tw>

--860b015cc0861f006f68ab07281639f37a05fc677e8bcbf9375db7f3cc9d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Cheng,

On Wed Dec 9, 2026 at 2:40 AM CET, Cheng Ming Lin wrote:
> On v7.4-rc6, writes to a MX25U51245G are lost without any error, and
> I tracked it down to this patch, now commit 68d7115d77a8.

Thanks!

> Setup: Zynq-7000 board, the flash on an octal-capable spi-mem
> controller with spi-tx-bus-width =3D <8> and spi-rx-bus-width =3D <8>.
>
> The MX25U51245G (c2 25 3a) is a quad flash. Its SFDP is rev 1.6
> (JESD216B, BFPT of 16 DWORDs) and its 4BAIT DWORD1 reads 0xffff8f7f.
> Bits 31:20 are all set because they are reserved in JESD216B, so
> bits 23 and 24 now look like 1-1-8 and 1-8-8 page program support.

Unfortunaltely, JEDEC missed the chance to make mandate that the
reserved bits have a useful default and just left it open :(

> Does gating on the BFPT revision look right to you, or would you
> prefer another way? I can send a patch once we agree on the approach.

There is also the param header version for the 4BAIT table. Would
that work, too? Unfortunately, I don't have access to an older
JESD216B. But I guess, it should have been updated.

-michael

>
> #regzbot introduced: 68d7115d77a8
>
> Thanks,
> Cheng Ming Lin


--860b015cc0861f006f68ab07281639f37a05fc677e8bcbf9375db7f3cc9d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxkT5BIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/jZtAF/RVCHSH41lKLbCv7qWnVO/qWSZHQUgeMk
nezPfvfCnmt7AsE0bQakTju9c4eWd4ZXAXwK9lwl4As0AGHe6SbFypQOrSquClcb
2a5Wvl8boF9cQVXoWNh7MYcETgccV2LyVuc=
=KZUl
-----END PGP SIGNATURE-----

--860b015cc0861f006f68ab07281639f37a05fc677e8bcbf9375db7f3cc9d--
