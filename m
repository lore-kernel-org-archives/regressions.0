Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895370;
	b=ANOi5vr6ocWKKZ33s+3SzPQQn/G0a5E2rbYzDZRxGIpUxT4Ed5MHQrplyLpRk2hZdGQN
	 QauH/nBni2wgLqghXv3J6xtm8YsG0EwbMGRN8WUsNLIfJIVf3TwWxAjoXvxOD5bZckspR
	 HZ0Nu3IxLA5RFDAiY3y8EJDIUrrTRSlcStRLMnQbSoJgda2jkRGVmrYU+gfzEYkS7JvKs
	 7WqNhM4/ykRT2NhWjJyQER67S6w9baexgiS4B98yqBIv/njyCcSOlCky3FNTahWt9HxpL
	 qHK+F9/BoxL4cfRtoGoMn7mwL9Q4w2xejkoucGJLa8p8gljHLoeFZb979YQviwfn8Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895370;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YSYg6PdgycBPvh1IDZ/kN3lfmMumLP+Ty0dE5GGDx7E=;
	b=yzbJ+8QpqzIw6IrGtCF42HVrDlfA9rTioGSVy+dx6tsyv1N58yjvlYJhqbZyEZ3rRqMK
	 +E2RkNCO65STTGKnvAep4h81xOMzVDzt3B6TtjsSKrKbL+HEcIDKZPMK4GcJI/1Ee2z8l
	 qPqrHXoAfiTGWU/bW9fgAf9WeURXx/ESwU314N+GnX+MUrx4iXZtvWV3DU0/4r3b/t1kJ
	 T2rClTH12qH22oh/Kgh/cqJhjPsNaCqI4RRTAazOwkp5XBML1EYjRn06yOntIf+bGhfIs
	 4p56v9D+UdDfU9KdK3R4tm0gKR344ThvTOzcy1D5elIavAmdrT6ShWzSmJEyII6lKBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfw9hYhV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCAB606A31D
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 09:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfw9hYhV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246791F00A15
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 09:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895370;
	bh=YSYg6PdgycBPvh1IDZ/kN3lfmMumLP+Ty0dE5GGDx7E=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=gfw9hYhVqoUnUtfu6fT9zvXOQ2uNT+anMxZCfOL9gHWpW1AWfUh29kQNVDbt69uNH
	 1cMhPfGVK7RXyR+z/a97tCSOPm7Ujf3xB2HjI9zUoZeK8NUgAzAfQp5A0uDaNNtSIh
	 cJPQkXGeXAl4rVycIHfQptSv3GvaAQkMXfEaf/ITHNCFRGsTxPFmIhfkVun0u4KHTR
	 /ZevAs4TeqJy+OvNHRzxqVEGs6faQwgigIMQn4PjKWIyDyn/W3g2SuN0d5JVp+FHkX
	 Lntv0dcVb7kSnT9rWz11DZOfhXwcQKYRqkN4si2/jawsUTFkgHQhmjcGCLTt9V4SDB
	 q5i7VMGiePviw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b03fc6c85aso2456241fa.3
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 01:36:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGX+HOJreAVmP/j//A7rCz4y/i4Otz5Kmt0AP1OGYVVdCmHkbats9l/OrHDSmhYR9UKTjXLhgk2jtB4+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7J+7U7TONRyqrngKVwOsLIKGtOeJkUC8f1vu0bHo5CqEnNfGX
	12pLvgtG1tg//6ERjKa9MOiNjvD2Rw9Z1IgACac6tZXpxuCOSbS3Rxcggkja6ymodtF8jSurD3X
	NqYpYNJ0YuqAZvCelWhdTHvyIRtyZRW8=
X-Received: by 2002:a05:6512:3184:b0:5c0:160:6dae with SMTP id
 2adb3069b0e04-5c3b4bb20f5mr1475567e87.24.1796895368407; Thu, 10 Dec 2026
 01:36:08 -0800 (PST)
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
 <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <axlxU3dL_SMTyOGo@arm.com>
In-Reply-To: <axlxU3dL_SMTyOGo@arm.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 17:35:54 +0800
X-Gmail-Original-Message-ID: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
X-Gm-Features: Aa3M54rOyL0fCynz308kR2SYKP-TbxHNsbcRaKrq_GNvUfZNRuRZbgEGDmRBAvU
Message-ID: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: James Clark <jjc@jclark.com>, Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>, 
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:18=E2=80=AFPM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > > I agree. Before this commit, HAVE_SHARED_GPIOS was already selected b=
y
> > > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> > > likely in most distro kernels). So I'd expect the BeagleY-AI to hit t=
he
> > > same problem with a 7.3 defconfig kernel.
> >
> > That is true of defconfig, but not of kernels built without ARCH_QCOM
> > and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> > BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> > regression in 7.4.
> >
> > Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> > with the basic approach; 2/2 does what Johan suggested, dropping
> > generic_subclass so that the driver's probe can defer before the
> > device is configured; Sashiko found no issues; I have been running it
> > for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
> > not been reviewed by a USB developer, and USB is not my area of
> > expertise.
> >
> > Bartosz and Catalin would rather not revert, Arnd has not commented,
> > and Greg offered, as a fallback, to take the onboard_usb_dev fix for
> > -final. But nothing is queued yet, neither the revert nor the fix.
> > Thorsten, could you help get a decision?
>
> Before deciding on the revert, have you tried setting
> CONFIG_GPIO_SHARED_PROXY=3Dy (default m)? It should remove the wait for
> udev to load it.

I think that would equally work. That is what I did in my local config.

The problem with CONFIG_GPIO_SHARED_PROXY=3Dm is that USB when builtin
scans and enumerates everything, and if say a USB hub has a shared reset
GPIO, then the onboard device driver is going to request that and get
deferred probe. The USB core then fails the whole USB port / parent hub
probe, and retries again (almost instantly). This gives you an USB message
storm and probably never gets to mounting the rootfs to get the shared
proxy driver.

I did send an email asking about this, but no one answered.


ChenYu
