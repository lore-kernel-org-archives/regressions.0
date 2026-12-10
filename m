Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895804;
	b=Jes2iwpyYxEx/+7p30TQw/F+d8dBtykxvBLMmIT4EcqGL5TaV/1FyiBz3DwjQ432y7cp
	 hRWceJ0YL9OtYx3NtDSyxOuJrLIsBwJk2cAWUPuvq7we4aPC9HVIeCey1Uygyv3A+Mb0d
	 4RTPMWbmIcVDeGd4zEC9GH56QEFaB8BZnx4FqvEabU5ow1NrMzFEynB209SOhyz/S+O3c
	 /NYp3A8+xfUH1+c5gia2/ISKoZ9Pwd+ADeYpKwTN0cZRgW/xxb6AvD7VbzXdyh1qI3/pn
	 vL6Ek3oJJ7VIJLoP4fxxoCFEejbjEOYIU7HFcalsOZbbgcUyfzMtVQxGOmz09x+8BMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tYa4yxeN9EQw+0Gw0J6yNZ5SLBN/4zu1WX2O0Ox9EsA=;
	b=N9QAzC5YV/hsPVLPnKnFLAHw3H396piq8EKIduzqmZeVOqyBFQWrbY5qU+pMH5dYVEE/
	 hneLZFy1afWNE506OQtczl06dPfNfxNiYbSTIpv4+iXnb9eApYah96VKlrF5ze2FfBPUT
	 7NDZyfAqhbot6IZI/jnfgAa/OAVIg30SfAnQVmUMNHyvf3Yi4L3dwdlj+j3iqfJVF1IhQ
	 AAntEQEhKpuGlh18tQkYNi2QzBXOZC4uSLluZuLTVv1XO9NaPHHHu4kIJDbwhciQuZCp5
	 c7cDaqv4Wu6Z9/58w/hZmb06OdUTdsA7kXoYogwKbtD0VJEWEAIom4leGA+TkEK2VaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNEoRvMs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7BE90606A31A;
	Thu, 10 Dec 2026 09:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNEoRvMs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 40EED1F0092B;
	Thu, 10 Dec 2026 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895804;
	bh=tYa4yxeN9EQw+0Gw0J6yNZ5SLBN/4zu1WX2O0Ox9EsA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gNEoRvMsetkAx1nYoxZ7zZFM8GIAPB80Iq7bapGm7zjA+2U5kJRUxcdM6oLFaKpex
	 /V+tkUGncnVYFCFr8ZunxheU/4CkZr8j8KHEpwgnbg1cJW5deR/qgnc4B/82SEqWLg
	 zdXbX3TcFJaFEisqp6FntD50+zlWvH7xQXnoGkuN60fjths/b2YIvyn5AhcMOSPtce
	 BNskY6wt1TkemR2WLlg6nJRP+qDh2rWrzyFwtroiccd89Kl2Syi9ilusjIhad86b6T
	 ghYA65hAFIFiisPIO6uwRzKpzX2BiDhBKX+RV6CK7m6oBzH536/QUOXADLLMlRsJFf
	 rHmfv1cYwll1w==
Date: Thu, 10 Dec 2026 10:43:20 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>, 
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <ms3rjh6wzagmtxgz65rc7szs4m4t4gczxkuq2ifhgow7s7zbnm@c4abevgyjfhc>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
 <20261209080241.628879-1-jjc@jclark.com>
 <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
 <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau>
 <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
 <20261210094139.870791-1-jjc@jclark.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210094139.870791-1-jjc@jclark.com>

On Thu, Dec 10, 2026 at 04:41:39PM +0700, James Clark wrote:
> On Thu, Dec 10, 2026 at 10:24:57 +0100, Thorsten Leemhuis wrote:
> > > If a revert is what happens: can I ask whomever will take care of
> > > getting the actual fix upstream to Cc me on any discussions and
> > > preferably include a patch re-reverting the defconfig change in their
> > > series?
> >
> > Sure. Can you maybe quickly mention which "defconfig change" you mean
> > exactly, I looked and was not totally sure which one your meant. Or
> > James: do you known which one Bart meant exactly? Then it would likely
> > be good if you could submit a v2 that with a second patch that reverts
> > said defconfig change for now.
> 
> Hi Thorsten,
> 
> Arnd has already applied the revert to soc arm/fixes (2b7dcba3ac9b).
> 
> I think Bart was wanting me to include a revert of this revert in a v2
> of my onboard_usb_dev patches, but I don't think that works: the
> onboard_usb_dev fix goes through the USB tree and is a candidate for
> stable, whereas the re-revert belongs in the soc tree and should not
> go to stable.
> 
> I'm happy to send the re-revert to the soc tree myself, once the
> onboard_usb_dev fix is in mainline.
>

Yes, I meant to say Kconfig, not defconfig. And yes, please do re-revert
and Cc me once the fix is upstream.

Bart
