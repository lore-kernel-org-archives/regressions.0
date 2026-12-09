Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829529;
	b=SjRqCUFaY2MS0FUIADrrfFc0rwR6RfCJ9YOWRqAW8CCi6H59Dmmn91zmKeLZKAL0TeuN
	 HuaF1dh4UpSxTOiSV4BVK6KFAdHvXHeGq870RV5/78x/tWuRPic6AnkVuYrtjVs56en6T
	 gGN4ns3Ml0CPwRuu4QKTRJGfKzkdm0smIBg7rTIMaoFrfuSRw33h1oaO0BSXoEtfRBNtz
	 /N33HtfT9GMVx9wveA30pFyWmpj9CJPt2Gtf+n/RFHvxyZTrdFDwxIPku/mGZvIhL4yzb
	 G6TgESVnPeCZIRC2OcBdToBHPUQ6+P8hnps5e4ZFbChZGBVR3BCKIaFggXh/RB4D3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829529;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/FCFJG3XtrKygvnB1fP0GsMO6ugd98jwV/08jWVY1Qs=;
	b=fgTGvkX2Ve2wujpvxATgcHUNqLPY8Mj/nEGSVepiust9kAI4uKddueecFJZyKVVC7fX/
	 jLC4mWAIfu7WMhtUbGGmH2O1F7GBirpwu/c6heaIP9LHPUQdTO9yej+66VG4Fa7uumP3L
	 y6EtB4AE/ymo6w7YIs5vMJFCzYvFuI7IVQtJN3Q3qnFS+plMwZ0WXGcD0Zcb7EPAjJZ7z
	 FBWWuEDWvCksOee15jsmoaYeF1/9rEETQ5vlmTPovxNT+MPsJtkT1tbsFK5G+Jy5s2YHP
	 vHddX+7TRvl5I0AjVK5+CdXjkvg8g3X9boSmNAPe0cXDrbfZMb1s1/oXUTLPmwkc81A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uNZDJe0G;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC67C606A31D;
	Wed,  9 Dec 2026 15:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC67C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uNZDJe0G
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 558E21476;
	Wed,  9 Dec 2026 07:18:45 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D9FA03F632;
	Wed,  9 Dec 2026 07:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796829528; bh=21YdKU++IkWeunfzmvJWJWfVzG8D6Ez37UZgfQGNbTs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=uNZDJe0GJN6WUok4I7QPBYtdaxBMkM87zMCY0RZQLZVgGmBeiqs+HwAR2XmKJuy2m
	 EQhXLPCJHq75efwfwZfwwAoV7AoUrv+0ejD2H0TjG0EqAdiEnKUlCiDVu5B5IZQLeK
	 YSUgvo7vTGgwWQ6I5M4XOy5VMKAZPXqBJM1DIDGw=
Date: Wed, 9 Dec 2026 15:18:43 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: James Clark <jjc@jclark.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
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
Message-ID: <axlxU3dL_SMTyOGo@arm.com>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
 <20261209080241.628879-1-jjc@jclark.com>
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
In-Reply-To: <20261209080241.628879-1-jjc@jclark.com>

On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> > likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> > same problem with a 7.3 defconfig kernel.
> 
> That is true of defconfig, but not of kernels built without ARCH_QCOM
> and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> regression in 7.4.
> 
> Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> with the basic approach; 2/2 does what Johan suggested, dropping
> generic_subclass so that the driver's probe can defer before the
> device is configured; Sashiko found no issues; I have been running it
> for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
> not been reviewed by a USB developer, and USB is not my area of
> expertise.
> 
> Bartosz and Catalin would rather not revert, Arnd has not commented,
> and Greg offered, as a fallback, to take the onboard_usb_dev fix for
> -final. But nothing is queued yet, neither the revert nor the fix.
> Thorsten, could you help get a decision?

Before deciding on the revert, have you tried setting
CONFIG_GPIO_SHARED_PROXY=y (default m)? It should remove the wait for
udev to load it.

-- 
Catalin
