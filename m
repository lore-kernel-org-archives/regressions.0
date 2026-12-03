Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298131;
	b=S6ZzNTX8OA9RhBUU7rQ+4ukFuPoldK0q9tu616Wo0/4ite4nbRGWCRW7j63nZy2Fy6UX
	 y5LfboNUIrCLb6W4HsvYlG7Cnu9KnhRTymnk1TdONDvxytR6SNinKQcyIydA8IkwFOCUt
	 esO5PWlogWsMdpAqGKBKStZICueejcLX9iUxiaUqM4EBP/4O6slPciGxdY6e1q9Y5IF+b
	 ConT31QbSGXPE0rMYQkXLvpg08tOF/ETxiFA37jtB8krjQRKX+QMRg/7WqQMFJOprzTwh
	 z52riASdqk8CnKZ4zEFeAYjsqVxSnMq8l7HJ/0WJKtwk3jRrGIekVKOSAzDDgLg8ilQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298131;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nNw86f0FHiEE0bONuwJtub5+RVXBPgsNLoUpW2ERZ70=;
	b=IiJPhbkKsW+sRYgE57LZ8n1enTIeI7WT7qnHmG5mg2k4jJpZM1y1XlzgYWhQVenqkY1g
	 7wq+bWNgMPcSnHWte443JotcWMVy4zZmcK+5fEa3IigI0NsBn/6vcAWxHBKYzMpH1v0uZ
	 GAaNimueZNmRJzBSwJBSHSDrdQY7PdLhXp6jlhsX/aTcOFHnChFwGJgPJavMcmaeygRpP
	 7byDCuHfK3H2mRCjYIVM1UO4mGAWjAeiz22CugReB9rKoJBA8BYi5K91CYtDE+R4HDEms
	 P25IjDyDxzaaI/IGEdIjJXdDPAq00cufS/qW/shC+AtJyfmOV0Hy7jX5XmPmDVMaDaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSkQD5R+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318F6606A33E
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 11:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSkQD5R+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38B91F00924
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 11:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298130;
	bh=nNw86f0FHiEE0bONuwJtub5+RVXBPgsNLoUpW2ERZ70=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jSkQD5R+4bQMUlNpQ0pJshIqxCQpQkyLV9xkAgTJAPvtUcizztT0lRXvTfrJxqagz
	 vji7H+OrC+1Mxb7jUtOEAWpiDq7AmvATgecvitnn3sZqjVMQ3QVpW1hFGdgFFcKY0y
	 k/okVnEX03sCsYStnR/tAnCMStiL1xn5vTPYCgz81RraN5xZX0XIIoHTUEd9ySaYpp
	 qsGIbZu/JXDGK0AnEVsDYfxqVAui3VHfLSzo95gZUwpMQ7l2pN/mQbM/ARgrY/hdLM
	 SR4NlhyXrrYDXwV4eTQSy+dOHtCLlgtWv8IZ4uIQ3GnwpVE3/rgvGtzmCtLpD8IgpG
	 ETpNQgnrAlKuw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3afebb70b8dso12094561fa.0
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 03:42:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCFvRk075XHfWpFQA62imsw+ALgzgwMDQGUvqRSZ0tpe5MM1H6SgrkOstHU35ZU1ZUOG5FI+uH6YYmTg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/975qJxNfbpgUuSbcjO8rK+h6s4Oov9MapgDNjv9ezaea+8yU9
	tHqgvInK5OaXC2RGRPAewVWziooEaeJvbJ1IbyWpI+IBBpiRDtF7FKUOfnFMwOqzBW2beBdl99W
	vhBfPPycI52OQFbVZW3J6BgjKJkdujkc=
X-Received: by 2002:a05:6512:2313:b0:5c1:a403:60f with SMTP id
 2adb3069b0e04-5c1bc802107mr14362204e87.39.1796298129182; Thu, 03 Dec 2026
 03:42:09 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAGyO31sRCoq3LXVAM2fMbQR5HUv5X0_g+NMW3poOEVqc2h9=4g@mail.gmail.com>
 <2026-12-01-1-daily-reply-0028@kernel.org> <CAGyO31viq_3Eh1hq_4EEOL24WHZNomH8P=9HojzSoJbVdpBZGA@mail.gmail.com>
 <CAGyO31s6PVLZsAKZZVnAGEO43bYY9T6phmVizAz3_t3uiwK6fw@mail.gmail.com>
In-Reply-To: <CAGyO31s6PVLZsAKZZVnAGEO43bYY9T6phmVizAz3_t3uiwK6fw@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 3 Dec 2026 12:41:56 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gTmDTNnRTaqH_v=KQQwHZB7AP6scRCA2HTA=5CCZGgMw@mail.gmail.com>
X-Gm-Features: Aa3M54pG3fP4NmW7vpJvgDEmBZGmSVTzoPNL1uS5PcIk71l_IzdH9K1MnhF3Fxc
Message-ID: <CAJZ5v0gTmDTNnRTaqH_v=KQQwHZB7AP6scRCA2HTA=5CCZGgMw@mail.gmail.com>
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel()
 / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
To: V SS KARTHIK <vsskartheek@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>, Greg KH <gregkh@linuxfoundation.org>, 
	linux-efi@vger.kernel.org, stable@vger.kernel.org, x86@kernel.org, 
	regressions@lists.linux.dev, rafael@kernel.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:27=E2=80=AFAM V SS KARTHIK <vsskartheek@gmail.com>=
 wrote:
>
> Hi all,
> The full dmesg report is attached below.

Did you apply b91ad39f29ce on top of 7.3.6 as Sasha asked?

If so, please send a boot log from the same kernel with dyndbg=3D"file
device_pm.c +p" in the command line.

> On Wed, Dec 2, 2026 at 9:03=E2=80=AFPM V SS KARTHIK <vsskartheek@gmail.co=
m> wrote:
> >
> > Hi Sasha,
> > I will look into it
> >
> > Thanks
> > Karthik
> >
> > On Wed, Dec 2, 2026 at 7:19=E2=80=AFPM Sasha Levin <sashal@kernel.org> =
wrote:
> > >
> > > > git bisect between v7.3.5 and v7.3.6 points to:
> > > >
> > > >   d201427d0319 ("ACPI: scan: Stop calling acpi_bus_init_power() ear=
ly")
> > > >   (upstream 2f4ddf2bd1ba)
> > >
> > > b91ad39f29ce ("ACPI: PM: Avoid initializing power management for abse=
nt
> > > devices") is a fix for the commit you bisected to, and it is queued f=
or
> > > the next 7.3.y release. Could you test it on top of 7.3.6?
> > >
> > > If the delay is still there with it, please send the full dmesg of a
> > > boot with initcall_debug (the journal log doesn't show where the 8
> > > seconds go), and try mainline as well.
> > >
> > > Adding Rafael and linux-acpi.
> > >
> > > --
> > > Thanks,
> > > Sasha
