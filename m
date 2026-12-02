Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219948;
	b=dvsVHead/qqS3HwgkhXMunOdPAccQLhxLyJ4bmqrG0183EotpRPd/g0C77t4ryfhDrYs
	 FGklLSoxmSXUy19eBhpV/DRuGuYnMzB9Wc+jiQFOC3gbLMpL3g86X+duLwWbxBeqOOtIj
	 6/igPXJBhC1WeEpz/f7YRLDp60D1qEcZwiLidQ90FrvKaKVsBvZqaqzo6FWetoqpH2qTa
	 Qm5yGh26Ab9H9k8YcUewiXlOIXAVF0UCBmkUBPYZA2He0/c57DFYKPZYSji4Wi/WhqFI7
	 a37pkPP5y6peubUrQhi8/4ph4gLFYE4nJmUzr8uy1b9wiih5ZSeeFwxN/UdRgCKtxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219948;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Plm7rRpbz92cX/l9ccn3hFcNBlAnAHEEpO9NylTeSMY=;
	b=TnDPfjTWB0BoqiicfvlPWIzHAZ3lC3kdYDldIPRfKAgoitthme/ZqYxmn3bU07FlmRGT
	 GZoALcwkLU0TVOPKuEuLDz7lwWDppTbNrrB4iLZaGQrCwVoFyCLW0ThCf/udJKePAfLXU
	 poiNc5ik42yfXozVS8xIYI3FfCn37JMNQ9Ej1lMBZNFrzY7KVBeAzGSEHC/U74NCvUqlE
	 qhHnepr09IRglNmwtBKyWmvm2x7W+NyqeOO7HjbfVuYVC3utZKYbdMaa59cjsPg1wmWoS
	 MXkJnLFJgv5P8z0QzaejNzRBlVkbGOIGoWrgwqNhUJGsW77zr3t40uFpNJ3ENw5gzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXBCmX2g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 876B5606A31A;
	Wed,  2 Dec 2026 13:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXBCmX2g
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1565A1F00896;
	Wed,  2 Dec 2026 13:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219948;
	bh=Plm7rRpbz92cX/l9ccn3hFcNBlAnAHEEpO9NylTeSMY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JXBCmX2gFicY7BLC0Dw7TGxk3IRqFIQ+dgj/08931Tq3ZUktsM379p034MYW1I27g
	 +hIUpbVx89+COZSQy6IibfhtUr2xw/y05yjbeTDWwMBnm6lWnsbq8r8aavEqDwkMXj
	 bYQfh7ltWcZEoPFvHoOA8rhDhoU2ZRGFWi9SbxI0izT/woQXuBw0QdKEzI4UgIRJTP
	 kQdhEf51tN+oOkB6mSSXv3u1uwc0JcF9plnisCVHxqy8CiFhNpyc6DmXpokwuq9A0m
	 KMt0xIiaFk8/Gqrs6PhtfR4wM+TTlZRDcTrtGG7eJjCgu2Mb+EcMlyzyBSE3jRwpOK
	 MuoFbAZ8dPWWw==
Date: Wed, 2 Dec 2026 14:59:03 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Arnd Bergmann <arnd@arndb.de>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>, 
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
References: <20261202103853.3885406-1-jjc@jclark.com>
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
In-Reply-To: <20261202103853.3885406-1-jjc@jclark.com>

On Wed, Dec 02, 2026 at 05:38:53PM +0700, James Clark wrote:
> This reverts commit f918e380449880824c415a39214b553aa7f64d5d.
> 
> Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
> on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
> This exposes a bug in onboard_usb_dev, which loops in deferred probing
> for about 90 seconds during boot, and systemd goes into emergency mode.
> 
> A fix for onboard_usb_dev has been posted [1] but has not yet been
> reviewed. Revert this commit until the bug is fixed.
> 
> Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
> Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
> Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
> I am sending this revert at the request of Thorsten Leemhuis, the Linux
> kernel regression tracker (see the last Link: above).
> 

Honestly, I don't see a good reason to revert it. The commit uncovered an
existing bug (didn't cause a regression due to its own bad logic) and this bug
has a pending fix on the list (how far are we from getting it upstream
anyway?).

We don't typically do this kind of revert-fix-bug-re-apply back and
forth with new functionalities.

Unless there's a good reason to not queue the fix right now, I'd prefer
to wait until it's in the tree.

Of course it's not my decision to make so treat it as my 2 cents.

Bartosz
