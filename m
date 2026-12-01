Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128919;
	b=wTAwIYR37mQZaveitLkIGgWzd1+mVwNcAI0SXweRyMAuLZshPwPZm95i2O3Fdc0PzlEA
	 hfk4vIH+Dut1FFyslCEICEfHoWSnR3WhrhU3ogjDPWSdZKU4MeIMqvHHCdMFdLzqyQfK/
	 bt/0tbu+OnRuLEo/MebLBogex47qqqnIyPTWSG3zklQbUDBCbk+N455uty6vxNPdu67M/
	 Dwl3f+TuAGsMLI6eHEuN7Q9s/UcSj3IYWKYOs9tNlEvVlrq0y7dNj14H3ZDLD7MMWP0nm
	 XN6gjHJs2aRxVGl37SoHmtWCeyvtYZBa04hSrLXcRqxzX6yrg+F4AmL+HIfKcRkrPCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gubVhr9QvwryrtjO9/reDH15h94sZr03ktteF5/I6D4=;
	b=t8BpVxyqXQoKTTyL1w/ESTYhMaNzkRidxjcDWslQjgWJB4BAVpI5irEE23Z3Uq7P5aBv
	 nMMfoRWUnUL7gD7ftdMOKzLEH+LrR7oO2BLVjDpnKCm9uku6MAO2aNzGA/2EA+dOQvYfM
	 JHyW906sAPrdLnEaciJXPpA5+Qhfrr4M7JLcMEydHSVfBuOVvApzXBOOZ95XO+htCdQyM
	 4AMP+te5ZbuVbUbOiTo669kqKc912SeS2sW5dUiU+eXFoz3KJ2LUOrhnrYtPerVSaimoV
	 lMHDnq7gbuYap666fOa0NxGR8YWKFdQVDHDxhtBgprKQRWHTLY5oEZ2tqD5RbZFY5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lU5NE4/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2500F606A32C;
	Tue,  1 Dec 2026 12:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lU5NE4/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 694221F00898;
	Tue,  1 Dec 2026 12:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796128918;
	bh=gubVhr9QvwryrtjO9/reDH15h94sZr03ktteF5/I6D4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lU5NE4/ATrbzHak5Eucw9QP8SSacSKN07Dja6lZzHSKvSIb/9cq8DMXBfxNhsDnl2
	 Bamnvq35haSxVBFaaKn74YMAzHJKxYTz7ZXKsGu/Ycdh8gLrB/vbcEmgc4atqBJ6AW
	 VCZnH4Et/x1K6in+W+RD5YC+5ThyIVyMUMIL7ngg=
Date: Tue, 1 Dec 2026 13:41:56 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Clark <jjc@jclark.com>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
	Alan Stern <stern@rowland.harvard.edu>,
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
Message-ID: <2026120147-snuff-praying-afca@gregkh>
References: <cover.1794018128.git.jjc@jclark.com>
 <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com>
 <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info>
 <2026120143-earplugs-cyclic-e886@gregkh>
 <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
 <20261201115842.3173386-1-jjc@jclark.com>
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
In-Reply-To: <20261201115842.3173386-1-jjc@jclark.com>

On Tue, Dec 01, 2026 at 06:58:42PM +0700, James Clark wrote:
> On Tue, Dec 01, 2026 at 12:53:09PM +0100, Thorsten Leemhuis wrote:
> > See "On the BeagleY-AI, this results in a probe loop, which has broken
> > booting since commit f918e3804498 [...]" quoted above, which is a
> > 7.4-rc1 commit.
> 
> That's right. The bug in onboard_usb_dev is old, but the regression is
> new: the BeagleY-AI boots with 7.3 and stops booting with 7.4-rc1
> because of f918e3804498.
> 
> Maybe the best solution at this point is to revert f918e3804498.

That's fine with me, it's not a USB patch :)
