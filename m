Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896035;
	b=pwqM9oBxFmMbKRNXNfExfooUmakpZ8HNAa24OIArDgZiskmtbMzyECs4+TgVtcdiGy3d
	 uoNn5Waoa71f0QrfddXM/e1sxzMDAU0nRcuEoUJAS31nFIxj8LYTy1Hi7+rWjEQS/cjhe
	 nJKWfihnFSI4ARG1ZNs9BHvoYrYJ7wVwx+sX5nGzLkCgnGFPu3iOpRQNcrhbSNO7v3ooe
	 gV6EItywTYiOpN0LyatAcN3+QZt2HXNG9CbQspibwKVkzSusAOOfFR8orQdzFCWXdokfQ
	 daqrX8NtzA8kZxNHrLWedEBMvVKrW59O1PDbF7f6qSm2DEMRf4jLFkcn+zRxM/0RXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896035;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d252zlJeW28k/sFH/uqU8jyTKHrLke77vcAOIToFG4o=;
	b=GrUY7J9g9dATUxeYoyNi64C3ldHmgPCnyFE/D4CjItifNPoT39wE4eRxMDn6LS9tsrrH
	 u+NiHdJWvoKtgEcZGWaIVmlsEbvGQyc+QmQpXgeIz/T7hlghIbpf+G76v86WbodxzS13W
	 5dJxWK4+ZAOYSZ3XXWtk78jT7nk84tmpxbLfOBC4T3lEfxotXDyco+8OYb2h+r7a8uxhb
	 iZ+0b1X3hCBJLkZzrffuKbr4cKc8JQUxfqwI99Rsi1L8Mnt9TzKJiQs89Quhesgrcq4Wb
	 4hFkhTu42QJ2lewpHQS69bySQVfQxe/L/hRN5SuO2vN0xrUYDZOf85cOYVYkUjRcM6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYxIsQuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81029606A325
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 09:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYxIsQuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41B201F00A1E
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 09:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896035;
	bh=d252zlJeW28k/sFH/uqU8jyTKHrLke77vcAOIToFG4o=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=CYxIsQuNUy+2lJau4SLOsHcHqDPr9m2I0j0UGsKJ1yd8sLnooDjub7fKljnCdCEmW
	 ghGvJTuesL4qJ5vYDhoC+NEGd0f0SQwsN7uZfb6TIXCSJl+N6Df95VbBkoIU9UByB2
	 9+DvJ9pp/TbzJF5kixoquTXzbBqVnKBihNxvoTsJihxGizXQXci7uNTTeo0Fjq0X9s
	 9I0xobg/sAhZMAggrtQEs3Y98kuKREyT1n8BqF8lzlz+QbwtBWPp7nfVJlH1f5QzMm
	 t/MPi13rUNmgAE+4/TDkLXnTYi7fZVNCj2boe6mpLCCVWLGhjF0Z3KB4BOFZC3Gxht
	 5cSseUYixw5Iw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so6572651fa.0
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 01:47:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEEHHY+OgqYptCk4Bnj0Ndtc5BmKvfjBRNkUUWoRDCxmnDn0rf5TBTR2+eBfotDr2q8ChlhPMqtfPx7Ag==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3BZOlwaSrUpfkcH3LdErQGvr4+d/121O+FoUC+fbHi5p/RhH1
	40IheaKrKfLW1aNqit2p1H8egu+HHoTTjjoJcK80z5ZZMGg1ZPmw2BjEUklc2T9TVH7rnHGxvQw
	mMSJtgqwpFcg6BQ631dDbWZ3YEdUueQY=
X-Received: by 2002:a05:651c:199f:b0:3af:ef88:e442 with SMTP id
 38308e7fff4ca-3b079d68d0bmr4816861fa.1.1796896033659; Thu, 10 Dec 2026
 01:47:13 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com>
 <axlxU3dL_SMTyOGo@arm.com> <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
 <tx6ogborh3xlrz24giltsf3zjadqdwd6welanb73yalymalyol@zsyiixck4dyt>
In-Reply-To: <tx6ogborh3xlrz24giltsf3zjadqdwd6welanb73yalymalyol@zsyiixck4dyt>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 17:46:59 +0800
X-Gmail-Original-Message-ID: <CAGb2v64uc-ZSbqTZp_4mnv-y7D3qe+zQDGxCV+yoceDoO5Em9w@mail.gmail.com>
X-Gm-Features: Aa3M54pqURIi_OylA-KGXpAxJ7uVJWvVO52E6ad3-u2I9Mgcy51tiWNncHHlgIk
Message-ID: <CAGb2v64uc-ZSbqTZp_4mnv-y7D3qe+zQDGxCV+yoceDoO5Em9w@mail.gmail.com>
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>, 
	Arnd Bergmann <arnd@arndb.de>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Will Deacon <will@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Linus Walleij <linusw@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Kaehlcke <mka@chromium.org>, Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:44=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
>
> On Thu, Dec 10, 2026 at 05:35:54PM +0800, Chen-Yu Tsai wrote:
> > On Wed, Dec 9, 2026 at 11:18=E2=80=AFPM Catalin Marinas <catalin.marina=
s@arm.com> wrote:
> > >
> > > On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> > > > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > > > > I agree. Before this commit, HAVE_SHARED_GPIOS was already select=
ed by
> > > > > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (an=
d
> > > > > likely in most distro kernels). So I'd expect the BeagleY-AI to h=
it the
> > > > > same problem with a 7.3 defconfig kernel.
> > > >
> > > > That is true of defconfig, but not of kernels built without ARCH_QC=
OM
> > > > and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> > > > BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> > > > regression in 7.4.
> > > >
> > > > Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> > > > with the basic approach; 2/2 does what Johan suggested, dropping
> > > > generic_subclass so that the driver's probe can defer before the
> > > > device is configured; Sashiko found no issues; I have been running =
it
> > > > for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 =
has
> > > > not been reviewed by a USB developer, and USB is not my area of
> > > > expertise.
> > > >
> > > > Bartosz and Catalin would rather not revert, Arnd has not commented=
,
> > > > and Greg offered, as a fallback, to take the onboard_usb_dev fix fo=
r
> > > > -final. But nothing is queued yet, neither the revert nor the fix.
> > > > Thorsten, could you help get a decision?
> > >
> > > Before deciding on the revert, have you tried setting
> > > CONFIG_GPIO_SHARED_PROXY=3Dy (default m)? It should remove the wait f=
or
> > > udev to load it.
> >
> > I think that would equally work. That is what I did in my local config.
> >
> > The problem with CONFIG_GPIO_SHARED_PROXY=3Dm is that USB when builtin
> > scans and enumerates everything, and if say a USB hub has a shared rese=
t
> > GPIO, then the onboard device driver is going to request that and get
> > deferred probe. The USB core then fails the whole USB port / parent hub
> > probe, and retries again (almost instantly). This gives you an USB mess=
age
> > storm and probably never gets to mounting the rootfs to get the shared
> > proxy driver.
> >
> > I did send an email asking about this, but no one answered.
> >
>
> Would you mind pasting a lore link to that email?

This was in mid-October. Here you go:

https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ=
4-Ew@mail.gmail.com/

I got sucked into some other work and didn't follow up on it.


ChenYu
