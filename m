Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125045;
	b=lIA3wSOoKXQFceX0JVpQexCvxaYGfQWvABjezlv5dXbwCcxVFI5/DlaT4CTKnv3tm10W
	 zILeTtXtKGC1C0XnmUBF+5MRq3iKzTG+2FB7w3obqBOjSSnacF7zzjM44Nd+AgsLskynO
	 BPEhVV6Z5ySY9VynYbMnIgGxCoDlWRIvgVJtsWttiHpNwJjpIW68+6cYbTDsIAi9aRqSm
	 vYqfV6pogf3eBpGRYINGVG6yoTm9HYN4W7Vuml9q1IeuG42OCytEykaUd/kuXojmAW9LZ
	 MKqFoCpuxCgeqL7oZoJ8AKqvlKkXvBZEBkwUcABPqQZ6W+/DJJCMZ/XLrzs9xQ15ATQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125045;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ouDeIiGwCxkALCSew/AP5B4hKIdmkA7HAyeM1Z3foUg=;
	b=kZwAsd2IZOCzMl4oncjp2KMmBLujYaCozNhYr+VK7kqy7RpJ1YmHvXxcmuZyMv9THRzE
	 6yKLtRS3F1nzlgBswIjje/6ZA0EUp5OsTdKw8YnbiCCIFTyHhnNkzoNMWdw21wRqu2Hbg
	 PZhIn40wLKYMAimmysZCIKHp+knFs17xJ8FfuHIp9LnH1pR11pG1Vrq5mag3pZw59YeWm
	 XjwOK4fJcwej1hcV6aL0uy3NjQ2R/ibm4PXihTQ6CulrjCJFo23XPMpocIBKEx2TwGwyP
	 Gho8QlN1e5DASaSUuQLOFOu6fagIf2sPNSdUwYC0EaG1GvXL6sYAvEZ3gZ5i93eggBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VVw0q3aL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766B1606A32E;
	Tue,  1 Dec 2026 11:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VVw0q3aL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193B71F00893;
	Tue,  1 Dec 2026 11:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796125044;
	bh=ouDeIiGwCxkALCSew/AP5B4hKIdmkA7HAyeM1Z3foUg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VVw0q3aLa8sCSdy98R/dh0Ey1ed6cvqsVBGJx+j/Nkk0cxr6Z4xyzs348YS3H00dw
	 FfWUlFKb+ssrYH/veWYwuPnIk44FAcr5srimHMXtPZ3TfY2MrW8rvbJGb71V5pdUfo
	 k5ZJrfBokHT3C+//bN8HrTzrQMX5vEREKfMQMZpU=
Date: Tue, 1 Dec 2026 12:37:20 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: James Clark <jjc@jclark.com>, Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>, Bastien Nocera <hadess@hadess.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing
 after the device is configured
Message-ID: <2026120143-earplugs-cyclic-e886@gregkh>
References: <cover.1794018128.git.jjc@jclark.com>
 <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com>
 <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info>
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
In-Reply-To: <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info>

On Tue, Dec 01, 2026 at 11:43:35AM +0100, Thorsten Leemhuis wrote:
> On 11/7/26 03:36, James Clark wrote:> onboard_usb_dev breaks the rule
> that a driver must not return
> > -EPROBE_DEFER from its probe after it has registered child devices (see
> > commit fbc35b45f9f6 ("Add documentation on meaning of -EPROBE_DEFER")).
> > Its USB device driver sets generic_subclass, so the generic probe runs
> > first and registers the device's interfaces. onboard_dev_usbdev_probe()
> > then returns -EPROBE_DEFER until the platform device for the onboard
> > device has probed. On the BeagleY-AI, this results in a probe loop,
> > which has broken booting since commit f918e3804498 ("arm64: enable
> > HAVE_SHARED_GPIOS for all ARM64 platforms").
> 
> Is this patch still in somebody's to-review queue? It fixes a 7.4-rc1
> regression (the BeagleY-AI stopped booting for James since
> 8bc063641cebf9, which was authored by Matthias Kaehlcke), so it would be
> good to get this fixed before -rc6, as Linus by then wants all known
> regressions to be fixed.

This says it fixes an issue from 6.0, and isn't tagged for stable, which
is why it is way down my review queue.

This "regression" is quite old and so really doesn't belong in -final,
right?

> Or is a quick revert a better option? Or was this fixed already, and I
> just missed this? Or is everybody busy or afk, so we should ask Linus to
> pull this straight from the list?

No, there should not be a rush to resolve an issue that has been present
since October 2022, we can take our time here :)

thanks,

greg k-h
