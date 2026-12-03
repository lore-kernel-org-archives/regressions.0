Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298640;
	b=oj4Z/kaso89GuZIoej42jh16uzNpMJvUao8i5t8jYtZ9MlSGLFtDt7XJJY37J7zWIGCL
	 IY8QhE+6J83H6nGVI3Pp+YK94FR61tFdDZHs71wLeWaxmxX5orRvDDNmN2bx4Do2uEyEr
	 HJc7GIQcGJNdXDK+t+PnmvGBzlyTYBW6TOAYTGFhrBMxXAkbxwc4OERqAYOIry4JTWIVy
	 48QDeoRbvy0F+raW8SLGVTg4U17qbK+BS0bCK6ZAGW1DBCOimeRKFJDbsXMPlhYbHMrkK
	 LOtPkwTLerrwMaIk6qZ98IUV9qe8SB/+cjRY9x6hWfivP90NBzeuDcYDuEwu4gJ40dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298640;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lfkti+PL0ZImLlIP/jEKgSju6802MOYVoy+tnAcckxE=;
	b=e1IsRxsPLl/VEfdeCfyTRP45wsIY9lwIxkfNw2OfAKuHtYLBk5R9nhrmf/2M0OrAFsN0
	 o1RCn9555J4obz7yOlirNr4qfiqHf4TPKAO5U3DTWYB6erDtmcz0LRjpRbED8zyE71/EL
	 BIkgw34BrOsD3bjmrbvP4RrIJNopKUpoXFtq5xvOR88PvN0X1i8JAhJpcJf1LCZKYuSDA
	 /SAiuCV02NOWrwaqyJYQ7IyIF9trNsm9rL4j3enzw7vdk72KUooI48DDVEWRM83AF/8jd
	 Jpr4Ss+OF7ELl+W+nFYa1QHe3KL3sRnvMMlbQ7pkDqiqlNv/04ZMTLd+vtdhnmT4QTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mxcVOQwP;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F365F606A32C;
	Thu,  3 Dec 2026 11:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F365F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mxcVOQwP
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4270314BF;
	Thu,  3 Dec 2026 03:50:35 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A37123F7D8;
	Thu,  3 Dec 2026 03:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796298637; bh=F9SuLOB+h9ALBD5D/S1/N0J2y0IFkfKH3FQsWzYuTm4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mxcVOQwP4KcwrlQSFfUysQup7sWc2x26E3GF7rV9eIyzwaocqwaRZZlcyIk6ew2+/
	 LPreHTwip4Ylt8EWx3VC3RVIjPkKUY8c0kyqv8P740CJzPM125u8jQRLzJfyRzBabh
	 adLdQEv/Lu2YTx0KXZ6WfxwLZaE9R84Fj7qpI5TQ=
Date: Thu, 3 Dec 2026 11:50:30 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: James Clark <jjc@jclark.com>, Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <axFXhmo9SIPVT_F0@arm.com>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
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
In-Reply-To: <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>

On Wed, Dec 02, 2026 at 02:59:03PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 02, 2026 at 05:38:53PM +0700, James Clark wrote:
> > This reverts commit f918e380449880824c415a39214b553aa7f64d5d.
> > 
> > Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
> > on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
> > This exposes a bug in onboard_usb_dev, which loops in deferred probing
> > for about 90 seconds during boot, and systemd goes into emergency mode.
> > 
> > A fix for onboard_usb_dev has been posted [1] but has not yet been
> > reviewed. Revert this commit until the bug is fixed.
> > 
> > Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
> > Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
> > Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
> > Signed-off-by: James Clark <jjc@jclark.com>
> > ---
> > I am sending this revert at the request of Thorsten Leemhuis, the Linux
> > kernel regression tracker (see the last Link: above).
> 
> Honestly, I don't see a good reason to revert it. The commit uncovered an
> existing bug (didn't cause a regression due to its own bad logic) and this bug
> has a pending fix on the list (how far are we from getting it upstream
> anyway?).

I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
same problem with a 7.3 defconfig kernel. I'd rather get the
onboard_usb_dev fix merged.

However, it's Arnd's call since the patch went in via the soc tree.

-- 
Catalin
