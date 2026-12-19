Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715518;
	b=ijOimP1sarF6ovcBu06ldqLaq7illERs5hCBABkl1xXGeHU/qVx9jLzhJwV52fh07GgV
	 eO5rBEVnlRmtVHHGWPnBeurZjj0f6Z5FNrmM31IG/VFm8ISThaMGLNGxhzlMMoMBSQkRP
	 aGgOV4n8JpGihTSY8lb0oRXSbGBzPkdZKhJDNFgtGFrK3bf3oM+v21Ii7gKpvvtFwFBYP
	 xfuY6043TRokpf8tYEOSMvidfIp6oHPhUgmeMw0srCS91qPtO8Bf0obLFAHkV3ntMnyRO
	 5M1/nUOA3wo0hzJLtXK/n+bAeG04N0JguB6ONvE18guJ3R5HgV929YXNXY3hnFNPV2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
	b=BE5IL2O15AU8XvtGQBJWpp3a5YYYJ53loT0UA5e9q5AHumzHi2QlmQM4eqEW5q/td5w2
	 BYkPlW5jiHCrnT88y7u+YLBnjbBrJtcgKM3NlGfd+99zRtCxOiVdaaVPeirOp8Ehjy51t
	 i7eN5ZKuHdmlsKPiSEfHCGvyEk7pf98vIr8FigehEeSY/TdyYGUPGkRb7L4qIl/Sxs0vp
	 nZLxLQaPHVqXsxGWIYq6hrAKjk54bZpAfDpa6BNVibBEoNfgW6BfZGe+MObZDS6NDStH4
	 8UrzIEhl1JdbSycNct794pq3M0Dq7n3PH6KDdSKUAPg0ZbIz3whQNH5QvwQiRN5/fPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JT1CofDz;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16AD606A332
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 21:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16AD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JT1CofDz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so26697545e9.2
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 13:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797715516; x=1798320316; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
        b=JT1CofDzhyVQsqYkGhaUpJUb9OYmuphVfiB7gU4IltCSRbVUTRK/od/9yZonvvUNYP
         +Tc/eMckjK8oMGCp3FYH6thQml8+WCuf2MQ2AWG0DsuKIu9gkqFsa1uOCv79md5i2m46
         SdeDtlh3vWENr0Y2mTIDNWVju/AUsc7ddpeKRwC0BSJZTLb4TAmBFvajJUZiD9jY+yl1
         CgK7wxFC2y2Yy3Mte/JDoYrtnuiuCd2oSbUOCCUdVrODctYfLaRxGnQIyFSGKPABhWuV
         bY1eCjkWNNe5foLtjppk3ug1Kfu2+DNi0lBvH9Z8EK/lJLwq6Gi8p06lwLQn1dfHv2T5
         YvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715516; x=1798320316;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
        b=C8V4l+QgSDSRTAY4WLKpYi4u1j5vqA88PfFxSfE+e8A1He5fSN5rsFSeAYY+oJSOEC
         CkvJce6+M9od3K8dD89eN0q1Sk5K74WOyqN3Nc+yE4Qo9BhLiw/nHseeWfqiMIS67Ya9
         iGSW7mH1DAWlVATyP7O0zjS50y1TPCmj9R6fMssnuQDGwCXb0QZg28JDButg1eL3OV4n
         ZI9By8kXafupTt3Rlpi466r92GBgPLESRbb21kzGdsWuXqWmMcmxPY/JGIl3/vdGRpAE
         au1K+HQAO1RCCCjpCQF48X/6y2QJlk+GDa3O/JOuUKWtSvRIalBfnIdBtpGYN3tlzabV
         saCw==
X-Forwarded-Encrypted: i=1; AL+hErHa6hQ9Z1ckUEX6O/ZYxcgmyIzx2XQ48ngO7ItSz1qGgmrV6ViVXb6Ni/cMPDMLk2Xl6O8S7YQL8rUFgw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFFskNBbD2gj6KxE5EOL4iSKt1yXNEhFJs0K/DD4vq3veEkVeyl
	LuefrPtPMzaihcl11uGULeSsWICqudoeTYf9tDgPmbRmrQpkFWCbIDXIDDkWUTkD4EQ=
X-Gm-Gg: AZFdTZdzrvlzU2M2wwwgN8/gvZTBAF0m59UOYGyii/I7SmvZDCd48b/sDcZd0geq4Mb
	3AvE+c8d3+ZaAbkUfeITtYuo759Xvy7N2IKSOXvEzwUb+62pe0OuqyZR1bl0B7XIE6eWBkMhxF0
	4sZJHcKvc1L5T/J+f/7wYdVYJTaEqe+G1CcFecCc0nnWLXPzEMNx4HPUi7++tSmprtsoTZX1C99
	6LkuSnEmDp0tBmmI+E8FnGxHABCwvhF9CyZCizbhQlpTvW2A36iWfSLymSt9mZeOQke8pk0BNUp
	ImEhd+sDGfEZZ0X0H4cZcaxk1x20hbuJ41xXrpVbBM6K3ehwLqLyypm194DDcfmYYqDT4+5Coz6
	GXqDQ8+A7c9Dc6p4MopD+mmIEy0ZBgru09vAUm5fNJPZalUpQwu5i8YGEC3qoZfomCEN/fyjuOs
	P4mZKnj8sOav/99UNxwTaTWjLKe7Awttg4sZB6OMc8bxnyD4Ku415LSpO8Ot9o3uBCb8dtjBm4L
	zl7rGwUiK6VtTed4GmbELRfDEyLNV54gWR6lKU0v2SOmbKQjHw/Npc4MX4rvR7mSRYpwqypHiA7
	+NcL0/i8bDHDBG3oFUBGDjmz+7exL7GEAcPqFCvBohoOBrD/v5a3FV0=
X-Received: by 2002:a05:600c:3e0f:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bdb256ee77mr45135735e9.27.1797715516216;
        Sat, 19 Dec 2026 13:25:16 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e25sm5892317f8f.7.2026.12.19.13.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:25:14 -0800 (PST)
Date: Sat, 19 Dec 2026 22:25:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>, 
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-next@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
Message-ID: <aybyQT_cgnMCVjXZ@monoceros>
References: <ayaW_d8BYlI9X970@monoceros>
 <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>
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
	protocol="application/pgp-signature"; boundary="6ymlnkw57dkllogx"
Content-Disposition: inline
In-Reply-To: <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>


--6ymlnkw57dkllogx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
MIME-Version: 1.0

Hi Thorsten,

On Sat, Dec 19, 2026 at 07:26:20PM +0100, Thorsten Leemhuis wrote:
> On 19.12.26 15:49, Uwe Kleine-K=C3=B6nig wrote:
> > starting with commit next-20261218~57^2~1 =3D 664c6a508d93 ("RISC-V: KV=
M:
> > Introduce gstage TLB flush and yield callbacks") (which is also in
> > next-20261217) a build failure is introduced for an ARCH=3Driscv allmod=
config build:
> >=20
> >   CC [M]  arch/riscv/kvm/mmu.o
> > arch/riscv/kvm/mmu.c: In function =E2=80=98kvm_arch_flush_shadow_memslo=
t=E2=80=99:
> > arch/riscv/kvm/mmu.c:210:14: error: unused variable =E2=80=98flush=E2=
=80=99 [-Werror=3Dunused-variable]
> >   210 |         bool flush;
> >       |              ^~~~~
> >=20
> > #regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180
>=20
> FWIW, there was an earlier report:
> https://lore.kernel.org/all/20261217183907.GA599975@ax162/

Ah, Nathan was more successfull in identifying the thread. (But that's a
bit strange though, the offending commit has "Author: Anup Patel" while
the patch in that thread is "From: Kyle Zeng" and has a Fixes line and
more people involved in the S-o-b chain. =F0=9F=A4=B7)

Thanks for identifying the duplicate.

It would be great if the commit log referenced the mail thread where it
originated.

> And Anup Patel afaics provided a rough patch for it here:
> https://lore.kernel.org/all/20261217183907.GA599975@ax162/
>=20
> Ciao, Thorsten
>=20
> #regzbot dup: https://lore.kernel.org/all/20261217183907.GA599975@ax162/
> #regzbot monitor: https://lore.kernel.org/all/20261217183907.GA599975@ax1=
62/
>=20
> > The commit originates from
> >=20
> > 	https://github.com/kvm-riscv/linux.git riscv_kvm_next
> >=20
> > and as of now is still in that branch.

And additionally that commit is part of
https://lore.kernel.org/all/CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0=
eMyQ@mail.gmail.com/,
i.e. the KVM/riscv pull request by Anup to Paolo.

I'm surprised that a patch that makes a riscv allmodconfig build fail
makes it that far.

Best regards
Uwe

--6ymlnkw57dkllogx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsm9jYACgkQj4D7WH0S
/k6AzAf9FPxTHiVOwM3ErhEfp0M+G3sjuRkUehn+OgdVLfE+1HCkZwphpENeulq3
ZZqg5pDpfytI8/6M0kloAxcWEqD5tLTcmJ24gAJoqgnrhjvN7BDofHOW4OuMSifl
v6MfwswqwUIop8ozsGjZ7bQ1n497nN97BI1dlJ/Bn/dqRrjDgalVN9ojlrO38C1e
cn18GTY/Gr0tjdbUeKRCkGScVljLqsNTbw6xME8krmF0sY/knQMUbZ5BBQXPdz9u
5joaapm7DSxDNep7RvQ84/Zn7+7rTE7XAFJ3slkSyQcCL8QrArT4KMX4iCKAdNR1
FNJ0LKo9zyx5gWaDKPRB6VlyQrs+LQ==
=17zh
-----END PGP SIGNATURE-----

--6ymlnkw57dkllogx--
