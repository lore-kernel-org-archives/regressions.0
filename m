Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159659;
	b=j+ac6xmJiplV1B8na1OiXi8ddtlZ563/VOUV3J9fZxS42HLv7fGfDeFalwd0TDp9cx/F
	 37W92TWKfuVr3jDZ45T4NAMF21mVx4Fjvd3oq+3ua+n5Yjaq+62U6yIekmSro0qdNjZh6
	 gRXGZAjd/U55kvatbsJ7xM80WbBIeWFUTtqRR1y7Ec19uELRTHObqNwXXwsYcqFEyFhv5
	 c/CyhiOUlWqyz3Wawqox8X5bF4e0H6Ak9LvfaeAOXx/Zer6NBrRc+yAUnlt43knvbcypb
	 jicQz6fM/EzV6IlbZKHMSEufqAO34DrUb3L443L+WjmQFc3rQsdi9qucgoXmP4p5P2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159659;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E6N7iHowQkTRcH+v/WNteHaFhTv6NA+FgaSrGOZ2NiA=;
	b=B6Q0HqCv7QiY4jaPv4GohA2k0zQykhicV7FJSWwKTV3btYuXDTtIGSeDzeGp2kMIwoCo
	 2KvhLAcHi5fdhHPgePnFwPv4TDEDoyY4jR+/dBL28InJVv3c4++xVi+Ixou4kQkxw0neb
	 cHnKWJ1zxj/Dq+Iwf8c5NI2gsSJKJ+p4OSo3n33uWDDvKeFuWc/2FUgz1/pKBqI/0l3Jw
	 3MakumxxPVJpArbkiAvYS+cq1DuXQ/emIxGeqbKqgK/kDSQK6Q+pJuzbFVBAWARPPfxkH
	 Yd7Kci2nFqAYxIym0onPfqNvVg+nnSQncQeVRES3zadhV25//8CuxCsi4rY0T8L5aPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcZ5ilXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5606B606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 00:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcZ5ilXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5491F000DC
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 00:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798159659;
	bh=E6N7iHowQkTRcH+v/WNteHaFhTv6NA+FgaSrGOZ2NiA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IcZ5ilXuR9Mi2Z4HqOOWCbmthy/TotDE8z6rFm5SvhLsXw0fAvkOyP8D17g6qRfhW
	 PWYw8ftN4iO2fyQKMbYoeMYW4uxVC8pPDtoONuI1k8Uo+XuJ2irjoC3PkU8dJwUdX8
	 nh+N+fan1/d3lxd62lf+K1ZddmAQB+mx+Kd3azb/+EDseVDDnFGerNw1fqxmVn7r1p
	 wv5I+b9tkTsMVVXi1yxLdnXIRG0UaGh8rV4Hx6pURKZKM/rPDLTV2WIj7rT5ChfFVD
	 8no3EPKCNuDlWt2I4LIYH9tzLnvKSh6tgu+7Pm8lhFBYSrqLouLhSmtTBFcRqefS/F
	 /D6Nsol7j/abg==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55e785b41fso509671366b.2
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 16:47:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEm4bq9uQ8VdMF8BHycrw+VPzcGawlBADJ3Y6ER/wv74IcC2gIS5BMVOPPJn1y5xJelzBaIU3ihWVTwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHEY2yNnphYWXw6d/TVRhD6O1zUuVmGsK9wTqI0SXsUQ5WLaddD
	sBX4MSKt67+I8x6j8U1FDR85EKOsU3mzbCWYNyInyEtOk0mSOtZ137Zg67vKu4HagAi8qlwB3cR
	Zw1MUoF7SVoVm4V35f4Fe7uyoswxQLNU=
X-Received: by 2002:a17:907:180a:b0:c55:4b52:67ac with SMTP id
 a640c23a62f3a-c59ea82575emr663144866b.42.1798159657752; Thu, 24 Dec 2026
 16:47:37 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224163013.3317969-1-liubaolin12138@163.com>
In-Reply-To: <20261224163013.3317969-1-liubaolin12138@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 09:47:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd91CwMaj9ernS9tTNA6njfzDuY3RK18Q0_4oOF+0nSZSg@mail.gmail.com>
X-Gm-Features: Aa3M54oyXas_hhy6qp1E2EdXNDzJX64nYYSlMqovEC9vbuHDNgsCRdTHUewlyf8
Message-ID: <CAKYAXd91CwMaj9ernS9tTNA6njfzDuY3RK18Q0_4oOF+0nSZSg@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: accept $BadClus:$Bad covering the last partial cluster
To: Baolin Liu <liubaolin12138@163.com>
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
	d3nchk@outlook.com, regressions@lists.linux.dev, stable@vger.kernel.org, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 1:30=E2=80=AFAM Baolin Liu <liubaolin12138@163.com>=
 wrote:
>
> Windows sizes $Bad to the volume in bytes, so on a volume that does not
> end on a cluster boundary $Bad covers one cluster more than nr_clusters,
> with its allocated size rounded up to that cluster.  Since commit
> 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount") such
> a volume is mounted read-only.
>
> Accept this layout when the volume does end in a partial cluster, and
> let ntfs_validate_badclus() take the number of clusters $Bad has to
> cover.  Mapped runs are still limited to the volume when the runlist is
> decoded.
>
> Fixes: 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/ntfs/DBAP190MB08704041C4667B4CE5B9D4038526A=
@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM/
> Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Applied it to #ntfs-next.
Thanks!
