Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691782;
	b=qusKMWQ+KgSiRl04zDxJvxa9M8pVpvI7kKp6jSkLYxla1CDPufAWcgAJgufxsvfAlLM0
	 csWn0akypPKvv3R3wRksUEZDLr3IhnDvQLEVHJBjl7/yJbJkuEeaLiVLSjzja+saO08Rh
	 7x6YHo8N7cqYCjowK/4JhxINSX3F31rzZ1bfhsLwSzuNkM8r9eh4ojpCrm+hK/GqoVsBL
	 OhVNnsGkKaJVKwOL5N5VTJ5TvO3WumfvzejpWWerutMeplc5Hnou3ckD5jQgh/zxGZStJ
	 ZzS3UpXi3qCSqLn4E8WMg/qMmoLjgOP1QtVIT9zox6tDzksGABCuCNAhrEIl2or/APg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
	b=mr4WfRSzpw9HYC41MWQlserygdQbD14Ei6yvzRyIUZKp/R8pi2+l1f1KHEZB+NBFtITo
	 6J0Fa7+NwXVLGw7UVi0iINtJqwO+XXhZQHwRvOt2nHHV6sMAsldi3FzqfGC/TVZHU88mT
	 8XnwzU5b/pbBI2pdzqgXlu2XzTUhwImtCDqVgKkO13PNniW9INS/VgXt4XVdWkWj+m+Ks
	 wdIvNcYWu+/4NorWbhpqh/dj1HafQ+wJxDFa6gqwnGNu3bNgT2i97wKqwmyO+yASFGbNv
	 TU5U1Qlg0dr9J9flPHh1VPB39L2cO8bJI+dSYtAUC8as1RXyDqlromMsrzWz00W6CuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="Ir5/ZUlp";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE07606A334
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 14:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ir5/ZUlp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso187159f8f.1
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 06:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797691780; x=1798296580; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
        b=Ir5/ZUlpdj86Zp5mLaei2JAEUQdiScGufEYQaecqCZPdXCi3i5I53X4sGrTiSIid07
         dNExEb/WsK9dGA0JFiTPU4wvH51xNk3xuuZ5w5n8szrNZJOdlji5fkTKkAgjRLTkbTRH
         pE40EZNaA9PBsyRzqmhZkYQchybxkCyaac7JdoWU6H0MqluDXfhlyP/QZ9SUSkjNRgvt
         WBo7xUPQskAQc6M/5k6uX5boTiGkUo/ND/ivDXTw4JywJ4pR7Sqxt/BZwPvYGhEIdEEF
         jP6Iq7RI6W9JeM1vnfIdFzOW5tNYdjIDFev2eLVELV1WVNuCcDmE3bflE4PWVMCN83Ir
         gikg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691780; x=1798296580;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
        b=a/tkfJVZ1r7GbOA3kRyN7GGgdDj9U80J0b8sk1jANCPodAoyAlerhrImLa5ea057aQ
         GZT1wpVimvMJyPnyJC/1nP/RXHngKXAAQz1eskC4dzdWIcMxRpRlxmgfSzf3INhy+y0X
         ruLylxz0+AOGfRnJ7kst34txxQsXfjTYjvS6u7xOy5ztOmPRKOZff1x9ZJpdyZ7a0HYO
         BqlTPMEXlMekpUB/TlQYBZupZlg+O4YOV7uZXk1IGo3gSXE+ROAPy7ixRGRiOpnDtWf4
         zKGF7Gmi5V0hN3W2nbmzW96nh6QzCvVSIs8DAj46nLzm1T52vDhCI+bcA+uynt3O1xxv
         JMaQ==
X-Forwarded-Encrypted: i=1; AL+hErErcQiEpz9JBEsX/6v6DZRhutn9VoLk3yqbqIdaC9bQIWeVfYcGEYl26Yvc3j0zFqysH4jrL9TB4Hto6w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE6h0INQt8/J45cT3yKJ2FEZbWRZV5giDDraIlWBWY355khmXG5
	iB9s5+teur2mghQPlDUr0P2wVP6+AA9Gl1ZQdpkIuVU+3GoqKNzjRb+bLRt6Goyc9pYE75TPOhV
	i7RgoVJo=
X-Gm-Gg: AZFdTZe4CZKGU0u5cyR5ca0NfZhasdIuaZRjN0GuiKhb0pkwDbwL62voku744SXyBJQ
	PeZ2rPyHLzlrosy7Y52BlzsY+ABY1PaXDu0k/qd0xAaa8dYlSP/jkEX+aZcVAw8gnNI+J6Uxc25
	bY4VZsppa2xKpO+SjITwsK+EdB3OnTHCxQgpfhUGoziSkOQGOAuEvg0lq1cslSJFIleL7jzHWp1
	ecyQR94vQizzBXKXB2jdTAItCsfbdyjdltK2E6F6WUJBa1DPQyTHGZy1mmxTKuTyNeWviCoV1n/
	jdTMgvVGTRelt/LpnGsmSDjHHW7xdeRnKzz6EIHTLrZ3bCS3kyykP9tDQf+hHgarplXbWN2rJyF
	6fp0rYfRxCm1lt9O9vWcWrUgpLELAYGVNStpeDhxpWd1TQrLTcno4N3aVXI2ZD7t3uGmyYNeFPg
	g1Lulh598K1w7+DpetGF6gObc0/QBlo1MfzWo2ShbTV6V2wBD5XKi5XnPIJ8dXLbSlsAk3h7HUn
	4vTqLQDoqcT95TfnMZsRaoe/Ehym0ZaKDHz72Tq9PPL58XWYzrrMprU/bZzvhEMb0q7e/yimofI
	90EvQ0nfMkmQeuObbTx6okVjnMhgkPsxE3n/eMTc1b2quJCrPFGRouMs
X-Received: by 2002:adf:e18d:0:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4eee38b9342mr3542681f8f.25.1797691780008;
        Sat, 19 Dec 2026 06:49:40 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm4240957f8f.33.2026.12.19.06.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:49:39 -0800 (PST)
Date: Sat, 19 Dec 2026 15:49:36 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	regressions@lists.linux.dev, linux-next@vger.kernel.org
Subject: [REGRESSION, next] build failure in commit 664c6a508d93
Message-ID: <ayaW_d8BYlI9X970@monoceros>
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
	protocol="application/pgp-signature"; boundary="kyhjju4lpvdomayh"
Content-Disposition: inline


--kyhjju4lpvdomayh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [REGRESSION, next] build failure in commit 664c6a508d93
MIME-Version: 1.0

Hello,

starting with commit next-20261218~57^2~1 =3D 664c6a508d93 ("RISC-V: KVM:
Introduce gstage TLB flush and yield callbacks") (which is also in
next-20261217) a build failure is introduced for an ARCH=3Driscv allmodconf=
ig build:

  CC [M]  arch/riscv/kvm/mmu.o
arch/riscv/kvm/mmu.c: In function =E2=80=98kvm_arch_flush_shadow_memslot=E2=
=80=99:
arch/riscv/kvm/mmu.c:210:14: error: unused variable =E2=80=98flush=E2=80=99=
 [-Werror=3Dunused-variable]
  210 |         bool flush;
      |              ^~~~~

#regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180

The commit originates from

	https://github.com/kvm-riscv/linux.git riscv_kvm_next

and as of now is still in that branch.

The fix is to just remove that line.

I didn't find the mail thread where this commit originates, so this
report is sent in a new thread.

Best regards
Uwe

--kyhjju4lpvdomayh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsmmX0ACgkQj4D7WH0S
/k4V/gf/Xzkqa88GNyEmWlv98UUsg5tdvM/fftFW1mLsv0sr4zI7PevWd5RfDkye
iJspcHqfHtr6aqn+bAbHqxHO8iW35kzQsscRSiefjEgFpYMyS9tVvsAo7E/pIaE2
SibxvCd4hszOd4cfCOB/C2JL72GCTXHe+64KvyHFrpbF0Y5MM4mHoZ7GXQxO1Ae+
5s2ofOR59M7fDCw9MbpoeJS0b+oE7H0eVxndsWHvxtXvduQ8pIHEvm5v7A6ipWQR
U9d2034nUL9ZHz7LkJvtejheX+dD7Ke+ip5na+5DyaNNEG4ghXZauOriG/HUp4XB
UYdE5CKd3fgJ9P5mJfXObq8ukDamIA==
=XmFC
-----END PGP SIGNATURE-----

--kyhjju4lpvdomayh--
