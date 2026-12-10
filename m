Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895870;
	b=WMIqcDQMVV2gNgJmBHehJrcdjNQoydihK/7Qu99Zmn58YJcoVBzig/Ei5gcKwf8IIeRN
	 NzKnJJukD25HLd0L9xOb1wHnrQIqskP0T9PjIHkwTuHd72BybhAKXM6xYhL7JlZsebrCh
	 2H6S/blf7dGjoMHqeLqfU/JBB0lvXlorAO76VAXKV+2EgbIcFZV0Zg2BvD1O2daUOPxAz
	 twELoSZaH7920vRB/zpmbC8zLeUxq5EyfTez+GpCD6rrAOj36A8vhM8aOxbW/V2sLojr3
	 qckttSHCuBbng2yAIVpmf00zOl66SqOOYwklTh2XXV9LIp9PnX1c1tFNYzmoFFYvY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895870;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QYnf0UUofW/whqFks5/aE7igHFwKrahCRQxMMhWXSqE=;
	b=uh3yODBUcIYP6NP1tARc9/UJ71BMlU0a4dbfvcJlaVfdUP5iLbAQ9g3L8SRkFsw+0hEI
	 eoBTBTgvj2RyzDsCv7o18/8QX5zsgkIUVL7tUhAYY3PhqvgcUqd35YMwh/7nyaCJ1wYG4
	 H2kVavNm9jO16lBK+XwdJIa/NGs/9Cna+5TwZciyvGaDOhAm+Tas6zDLgSxTjfLOrU+Ec
	 ZHPyMhMOgkd0nkXl3/NpYysFQ2oGwF+gsce4Ehr1t0jxz4dvVw6oeJ4NXmUyy/PF9bAOG
	 i3oP+qqDMp+D85uHDK74ngRhm5DWunpHFqQkd8NVItTqPVtkWpGC/N7r3c+A0AQHBzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvyRz7q3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D1A7B606A31D;
	Thu, 10 Dec 2026 09:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvyRz7q3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 97C361F0092B;
	Thu, 10 Dec 2026 09:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895870;
	bh=QYnf0UUofW/whqFks5/aE7igHFwKrahCRQxMMhWXSqE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bvyRz7q30lKHxiCKMelL2z5s7SDH3p01GWCMbqyghjn7k7lV9ArtqXZsU/y3MMsvp
	 otqyPsR86UxfIDklCnPDFUou3M10hta8xRzWM1/hw7wGgnPVStIUPjH+KtQDmrMsT+
	 MZdSZOBAPVAU6VqExnfK6HYvARtsR62bRSgg8DkB0a0L/ZaMwvUEOefbUQEaoCHM+R
	 M6/8z3nlG0WI2ClKA3vAEWo7+Zhcu5UT662/IL9ZIO4mDz1QDjIgGQDTjpSUQAzavj
	 XbiAicIeD1bL6fGU0boH1Gql8F48q5nBzay88LyCaLHnQFqXYPgqS7CiX+Z9+QydsY
	 GD7jrlyvNilLg==
Date: Thu, 10 Dec 2026 10:44:26 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	James Clark <jjc@jclark.com>, Arnd Bergmann <arnd@arndb.de>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Kaehlcke <mka@chromium.org>, Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <tx6ogborh3xlrz24giltsf3zjadqdwd6welanb73yalymalyol@zsyiixck4dyt>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
 <20261209080241.628879-1-jjc@jclark.com>
 <axlxU3dL_SMTyOGo@arm.com>
 <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>

On Thu, Dec 10, 2026 at 05:35:54PM +0800, Chen-Yu Tsai wrote:
> On Wed, Dec 9, 2026 at 11:18 PM Catalin Marinas <catalin.marinas@arm.com> wrote:
> >
> > On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> > > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > > > I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> > > > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> > > > likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> > > > same problem with a 7.3 defconfig kernel.
> > >
> > > That is true of defconfig, but not of kernels built without ARCH_QCOM
> > > and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> > > BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> > > regression in 7.4.
> > >
> > > Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> > > with the basic approach; 2/2 does what Johan suggested, dropping
> > > generic_subclass so that the driver's probe can defer before the
> > > device is configured; Sashiko found no issues; I have been running it
> > > for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
> > > not been reviewed by a USB developer, and USB is not my area of
> > > expertise.
> > >
> > > Bartosz and Catalin would rather not revert, Arnd has not commented,
> > > and Greg offered, as a fallback, to take the onboard_usb_dev fix for
> > > -final. But nothing is queued yet, neither the revert nor the fix.
> > > Thorsten, could you help get a decision?
> >
> > Before deciding on the revert, have you tried setting
> > CONFIG_GPIO_SHARED_PROXY=y (default m)? It should remove the wait for
> > udev to load it.
> 
> I think that would equally work. That is what I did in my local config.
> 
> The problem with CONFIG_GPIO_SHARED_PROXY=m is that USB when builtin
> scans and enumerates everything, and if say a USB hub has a shared reset
> GPIO, then the onboard device driver is going to request that and get
> deferred probe. The USB core then fails the whole USB port / parent hub
> probe, and retries again (almost instantly). This gives you an USB message
> storm and probably never gets to mounting the rootfs to get the shared
> proxy driver.
> 
> I did send an email asking about this, but no one answered.
>

Would you mind pasting a lore link to that email?

Thanks,
Bartosz
