Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519777;
	b=ZdCFGjbPDEnK3Muc081WAp6BcdnLp3Qg2uzvu48ZtZ5incIMlgSG2vOima0ZuF0MjHtJ
	 wdzbOx4Z0d0WAn6dxG4ioG5eos3KmjNVGD9LDGyi9sf+yGuRU+09rG+1ZgUspCE1SE3aD
	 /LdvgbaFeGIna5tIZf6iFNlnMrmWjMNqt4zcDqoawPHAE5HxWMuB6TmEANAAXmhlsdyJY
	 uxy2l4rSE6WAY/CSeK5G1BrdONANam2ROXha3k9QOk0JIATwukoP3plZxtK8Hv/z9sagA
	 /5vXzGn9Cvi0pX/1uk2TFmcP++aY8iqyNKT7DKeXKbpi0ocuyAp9wzq5ZKZl3iSpe4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519777;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	b=VnhQH4q0Z9W/rIIFaUxkQNHQLIuhYv05ythrgPsjgewoQxfj/g+Ykzv1fEbQnHxn+qu8
	 mrnCNCIkmYNqAi9nikJlTzsDmclf745o9jnRMYuqIp6c+WjkiYCZtHLW34J8IaWkAaxn+
	 aWhDKLUoYu3cqUmxDKdODPbiV/oArFPuTk9QmpNQb7rT0Bbnjc5UEibuuMEEC/hpwfPPr
	 FBbn1/iaPQtRCQtcFd5BnTtZ5PFqJUKznaSaGriGB+2N8o0McPpHztuuh/oOKo6Y3yFte
	 ihLfVDdLIy9lnzMaSpaaufYG3tRVeg6KZMuiSptU/QvAxrMD3ntdf7LH55SOPmcnS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVywE5cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A03A606A32C
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVywE5cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F92C1F01564
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519777;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OVywE5ccaeojjGlqS1uMb4FBNHHN+d3VhijiuxxOuyxIuL/hz3AugO3/FzcxFLIr6
	 BOgJ/vRGcYHy4QMu1tQfCZh9KcKE33qGHu1probcw8+vTCUZxmZYVbn+OlXiUUcbnY
	 1ZW/NHWlKSATqtX85JtWV2cFxN8o77S8B6TMSnvm+ysS2FyJu/ANCcDD3k7ha7Z9Ed
	 RM7rcyonjWCcy0Hxvnwq0iWwJwzt+IV9GTR//4A+NS+QDsH6ZW0vD5HPxYXGOq6epp
	 dltoMRdozn+xN0e9xiAhXWcmtHiC7C8SMpPGOgtPdB/qVZv8kIgJ7eAd7xe2Cx6k+E
	 nb2L1j68MDN3w==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso1260877a12.0
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 07:02:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhcdRwhMI2qvRwn1Fyj7cpE4tS7GWTVcqIVh8/KKyTmDpz3VwNc0rF5nd+BJKXVjaYJsNuTo3wo1wocw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEW7mWJ6beQ7rIRBJCUqO1GUJelmbwfUfOkGeQScttqmXb3VFs/
	ZnsDyVJYh1QDQgZqQOfSlDLakqTb8ZagtnX/rZ15OPfbGK3+x660xcf0N/oySOMJ/9QltblkFof
	XQdmM2AWI1ooEBg/IwRotci9RkLlBeg==
X-Received: by 2002:a05:6402:2710:b0:6bc:a8dc:54d9 with SMTP id
 4fb4d7f45d1cf-6cb345d6ad2mr1192111a12.22.1797519775598; Thu, 17 Dec 2026
 07:02:55 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com>
In-Reply-To: <20261216102159.1434-1-kazuruuni@gmail.com>
From: Rob Herring <robh@kernel.org>
Date: Thu, 17 Dec 2026 09:02:43 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
X-Gm-Features: Aa3M54qUiNoYaPa3HnDqLZs3V2C7gLPvsiDIeewj5bCLoUuaYMnuVAMsLQu30Nc
Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com> w=
rote:
>
> Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> renamed the /chosen property that carries the KHO boot memory range,
> from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> together, so a kernel only finds the range when the previous kernel
> uses the same name.
>
> The property is part of the handover between two different kernels.
> A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> returns without calling kho_populate(). The new kernel then boots as
> if from a cold boot, and the preserved state is lost without a
> message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> The KHO and LUO compatible strings are equal in both kernels, so
> nothing refuses the pair. x86 is not affected, since it passes the
> range in setup_data.
>
> The /chosen binding in dt-schema documents "linux,kho-scratch", and
> no released kernel writes "linux,kho-bootmem". Restore the old name in
> both places, with a comment so that the name is not changed again. The
> rest of the rename stays.
>
> Tested on QEMU arm64 (virt) with the liveupdate selftest
> luo_kexec_simple: with this patch the preserved session is retrieved
> after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> direction retrieves it.
>
> The fault was found with a cross-version live update test harness
> written for an ongoing study. The harness, this patch and its
> changelog were prepared with an AI coding assistant (Claude Code,
> Anthropic) and reviewed by the submitter.

The incompatibility was discussed during review of the rename and it
was a conscious decision that compatibility was not needed. Are you
saying that was wrong and there's real users in production?

Rob
