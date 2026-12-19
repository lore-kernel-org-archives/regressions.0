Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676174;
	b=yXKiuKWzg/P3ovKh/GLEgKO4OURRFsC7rF9xmtltpCxVyWW3/1RYReDnjn5PDmF0XF3s
	 Qe7QPe8G4jqp5McMtxhQgqI8NZp43z3pO9bF2Z9ywusVAnLkSVI6VrCcouL9z1t0j5j6C
	 TA6r9u5B4CWOYhVUirb3IHULed4Dhw6bPvbv+5VlLFDppwi1N2Q2XMa4sMjtj/XySnVsQ
	 astoi6bLKxa2w18VLR/pJpXixyGR/VbZO1YaQgEP4iuun3BO1LuoRpIxR2ptHNvpgUgph
	 txJ/AQIk1cEjudD+Dkq7OMU4U5XP/GC+JR2zxw7Xb1//voPBw9OxiyCUtBMdp3t3xMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
	b=2yeJZ9Q1oQluyRzbmeuTth0yEUrM40QpRQhNDr4WOXRapelNRFv1cPUTb5okVY885yyQ
	 Gh1yEWiNU1AP1EUPNpBNkcN9XeA/Iw34DoH62u3M9Xzrb0lv3Fccj6Gxad+5FKC8v92qW
	 upiIg7GeqREiJuk9YZA4imOdYFT3y/i+83M8SEwUX+re8ndHlrSXoD8bMzaK/INn2NSyw
	 HK4bLzKvKjmF6dHnnECluAwPV5uBdXMt5ElZNVPfLD9Ru56tV3xcDtCYA9wP7nW05g3/S
	 RMypewua88bTaslLy2krpKTYsvfWuAjT9Az6PzURTuaBW6lcObyUuoNSPwWKIy0V7Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoiBLjQI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE67606A333
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 10:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE67606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoiBLjQI
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1242760a12.3
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 02:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676173; cv=none;
        d=google.com; s=arc-20260327;
        b=HYLIuDDYFvMjlDPl5XEHlLMOJl27l/ImIfcs3lmAZHR2UT0p83XsiY8+sHwbdYNgZK
         EXWD0yDIZKNHcXkPm5VopOY3U1khy9RovEb2kUjrhTRzjxFPBXSG731t98Y1M7VpQUKj
         I9RHrHMZe/XZHpyVxSLLURiqnXTcuJo4hr1p9eCA2G1SJBsId/ibskhgcyJn6QhTdCP6
         DWB6oj3tbPMhaqLIMdgY3h35ZFe43OobsdFI6kZGZQ8GbjTScTP0VX07F2D8y0iZcKaq
         4Rp3i7ezpJg9GGuQCRVWu9GRMlPLZKMI3n7KhJUK8fmzFUziOqAtlQ3dOMluJRaHE6gl
         Sxhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        fh=tibJXhhH8a2sxX/kOjsR2FyERDnMAC24+nEt+A3bzLo=;
        b=e4Wuf/V4UO8d8hz/89UU+eo6dqyM+Q5HFBFqAsREGgQIehmCuB0bpaGnERGQtoowlj
         l+gyE0hX0X0rZDXfo06QAc7nGmK7jpv+HnzH43BB64FzjP+Zf2WHrrFoHG4LABjHIE3Z
         HYkTcOmgeVZxtc921cOBydmV4lbn91+qCKgIE9Eh0ZFku8Mt78YuP6KnMHok2CgYOvfQ
         JCYzPjqFGxu8DkSoeL8egD/umMc9SQNL2Yh9BthHNJqfnf9mqvL8Do9Gr9/ZQRZp7wO9
         pyEMz8FECAdAgezDKkXHUX2W7sMTlGG41FbjA3c0NVtMiBSrIpNY9BMJWQc6a+0HEXke
         TJIg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676173; x=1798280973; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=FoiBLjQIX02KAR1yWrI+evtBCTcMeat0sznLvfGI1JoZ0PA+cTWzGQQbq7nr8f/0Nj
         iwwYnI+qpK0hbxgP3ZVxIN2DbtjOsIDTA6sJ6XQj37MjIOBQBIIBPTb9sM8DLT7hJ/R8
         Orjki0NEWgbIKJcejxl0Sr0Z2SYuqvGIHw3Psk4i92JVNmReoehQCl4gEhU9NTjh5PTq
         En+H21fTSXtjnil7C1CvOuRkywap7+EB180H/3Sidu+rGHvk3twai4g5OQfEdcWgO08x
         I1UNdaA2ZteeIJHphOXCyFBzafexaB5JQZDpilN9JKi8N1U/dFVYW06u6VYb6OKNJIx4
         mHOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676173; x=1798280973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=eWNG7tkmJA8tmpXe1at4HsUDy+qmRYjww3lEeL+D5F/Vp3Xdip6bHlYXq/n5d3CUwN
         6prncwhfIExMlKM18CFQOAtsePQqpeBssZIV7rcQk3APBnA1HuPqkpaGssTqWYGjEkC8
         6s8VRyGQ/DH8x0RrkcmL10LZejfz/GEu43PY4TtMwQ08DARvHqb3PUTa22pkBg6prKi0
         YMWzMYyq+TY5I5wxQh64ykP7/XEAqYkbD7dY/unCKto37dj4KpIKrp9jc++ckqj+NiXx
         8dYobqF8yFyu9d4xDYHcGbm1SGE8opI3UmJ5kZfXd+bsUYX8jOC7TBsFBAWJDOLvU8hK
         R7nw==
X-Forwarded-Encrypted: i=1; AL+hErGvRkA6qseqYAR9Uhx35MpTjxcooQraIypkaDA8S0Lp9iMA5lLzCscwg0QvrJeE8PCr9ddGsjEU6c/0kA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHv6XoB4Sr0HVh/6ju2Tdtbe8U8LLDcoGHWmmcJHcWjoAn1NjAe
	k3ZB35sXX+XnlmQPRgQqOQNAaNZx44QrE3n5NkPzj7VPG6OcqnsZoUkr/MdQ3pvXjM1jBuyZcll
	Ae3WDzuAL/tdWTJVTIGiiHUTjVrf2LLg=
X-Gm-Gg: AZFdTZevRHgyjhJIjJF1SPvOCAc70dFRTepeZaxVlpe1JkGjluuA0ojZx50z5RA8bGv
	25w0Zcz7IRdtV9nMslXfxB9rrYuUppY7H9llJtMBAje0BFPYiqHRQT8/8hN9RQ7EGYLwVhylMop
	VOgjZ7NosUiS8VT2FoNwVuWu/fMqwBNsdLqMENXIAbRh50yJDYZBFUdDfhN2aBYEXduZTtn3QP1
	S9//zQVx7kBnt08Uz8LMx/BOFYT7XDDwGs8nxSoqSIjZ1wol/lDesz2/KDnouIgyNix4cULvznt
	dCDMm0uC9sMJWt4Mz7u2NArOKkQ+Q9i1AcdJ51SDD7p3PMfB/PSePFFLXFy9EJsqpnzXh+Oniro
	AV6tZVWSdAn4YRoTXsdF3OuzwXT60Vhgdhjd9xvCc7QcjZ7d7VeVjikHUQlOMbwO3gRPJgCnZzp
	HTgjBW/acQ9UsuRprNLWC6KOd5q9iKGtotCKv12yTOdv+iwrtSZasPJZW+oMWsZa7vmt0QFuEyT
	g==
X-Received: by 2002:a05:6a21:e097:b0:3e2:9187:4679 with SMTP id
 adf61e73a8af0-42cb748d869mr1282296637.53.1797676173263; Sat, 19 Dec 2026
 02:29:33 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
In-Reply-To: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
From: Seke Kazuru <kazuruuni@gmail.com>
Date: Sat, 19 Dec 2026 12:28:57 +0200
X-Gm-Features: Aa3M54pAY61HigwpMaPzlyTs49CNynu-t6nJfulZxa4Oq83logubArKo4gkt3KA
Message-ID: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Rob Herring <robh@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rob,

Thanks for the reply.

No. I do not know of production users, and I missed that part of the
review. Could you point me to it?

What I would still raise is that the failure is silent. The new kernel
finds linux,kho-fdt, does not find the range, and returns from
early_init_dt_check_kho() with no message, so the preserved state is
gone and nothing in the log says why. When the KHO compatible strings
differ, KHO does say so ("handover FDT ... is incompatible") and
disables revival.

If compatibility is not wanted, would a v2 that keeps the new name and
only adds a pr_warn() for linux,kho-fdt without linux,kho-bootmem be
acceptable?

Thanks,
Seke

On Thu, Dec 17, 2026 at 5:02=E2=80=AFPM Rob Herring <robh@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com>=
 wrote:
> >
> > Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> > renamed the /chosen property that carries the KHO boot memory range,
> > from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> > (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> > together, so a kernel only finds the range when the previous kernel
> > uses the same name.
> >
> > The property is part of the handover between two different kernels.
> > A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> > "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> > returns without calling kho_populate(). The new kernel then boots as
> > if from a cold boot, and the preserved state is lost without a
> > message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> > The KHO and LUO compatible strings are equal in both kernels, so
> > nothing refuses the pair. x86 is not affected, since it passes the
> > range in setup_data.
> >
> > The /chosen binding in dt-schema documents "linux,kho-scratch", and
> > no released kernel writes "linux,kho-bootmem". Restore the old name in
> > both places, with a comment so that the name is not changed again. The
> > rest of the rename stays.
> >
> > Tested on QEMU arm64 (virt) with the liveupdate selftest
> > luo_kexec_simple: with this patch the preserved session is retrieved
> > after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> > direction retrieves it.
> >
> > The fault was found with a cross-version live update test harness
> > written for an ongoing study. The harness, this patch and its
> > changelog were prepared with an AI coding assistant (Claude Code,
> > Anthropic) and reviewed by the submitter.
>
> The incompatibility was discussed during review of the rename and it
> was a conscious decision that compatibility was not needed. Are you
> saying that was wrong and there's real users in production?
>
> Rob
