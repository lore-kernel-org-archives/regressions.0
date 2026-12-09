Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825752;
	b=vXPkJKtDJ7Ey93ifvyq5vNZuN1iea89UGs1R4A0Q0RYLiRBS0rxr2FSDPnVdbeP2M6DK
	 o7sbPND/XvhXuzxypADjdeBSK64+TTttx2CBarO9s4M0XD0JYeUoamuuxNpKYl18K4hAO
	 aWZKMK9PxisTkOfALipo1y3vT16m1VD2ua37dCEkrk8pKcttCulm9MIt/wQTfctCFIyFZ
	 zeEwSJQEDhm2dnA4GbW98GDjhCAGn7wVUTEYQ5WLaIJtCk8YEbHYxsKFFqKWmSW8hd5sq
	 WHQZjRmFAgVRO6yqmkd9jQXTFFEQ262TX+GCFgASu6j1F7/5GZFZIH6JVrS/XuxWpuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825752;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wb12n7l6qbZYAPzqMatynFEpyM2fq24GfinECZG0FSE=;
	b=hewbQKhLUksBGpl9KCAFxnNBafZIF8VDAgLhXs9aCufGCxiawwyGVZlT3vekuB4FusY6
	 rMR6KORwTSkahThxcAUTVy090Z4SCS+b6SDrQ01cEx0giBfe0tzECB18vyYZtTIxcgBER
	 0i2Vt/q2n7uIdWbZpxv4TVIzq4W1RaL1axS7UiBoWIxjTFj+jl12oHQYUQ/QUBJOicOoC
	 Ud72OQT6c3iVCAa3R2aHDNIpKrK1r2nRyDfom5KvrTM3cMi0Ub6XXjBgKlaiqnu9o6XZ9
	 802Ewh6hiH3r5iGSxltJLkKxo8wlDbky8W/pK18xVLy+0jeTbiKqdy2frqihZR3GXHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWjZB7gy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2565A606A31D;
	Wed,  9 Dec 2026 14:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWjZB7gy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DE8A61F0092B;
	Wed,  9 Dec 2026 14:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825751;
	bh=wb12n7l6qbZYAPzqMatynFEpyM2fq24GfinECZG0FSE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iWjZB7gyHi2Ax+F0f7ZHZxKpA7c6mtIWaYfoaryCtsEVuIJ6cUtsrAwT/YtkXS3z/
	 kfKNXRWu4s71JGHVNPEl+xH7hF/CyeVVEffIKBrusTjPP4oBlU3tdAuyOQ/DyPwNda
	 biTe2WIaNWJ3gQr/Zgbt1/xaAZ/l3oVoxfUe8Z4uWXHxhPrKGYJUP8Ojm2AFle9yat
	 0IkDLZ6Thxg7OKrwOW7iVsZM6KHoY2nP9Ci1My/F/XXSvc0MYZZWlgBRuJR/cq7o2V
	 IS36PexMw3bPGCktS+FTRyNiuKkDdFldL2eeVgjQeI+dfOs4NY93K5QpuX6Ji5s0Ev
	 hD7pQGx+P87iA==
Date: Wed, 9 Dec 2026 15:15:48 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Arnd Bergmann <arnd@arndb.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, James Clark <jjc@jclark.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Kaehlcke <mka@chromium.org>, Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
 <20261209080241.628879-1-jjc@jclark.com>
 <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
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
In-Reply-To: <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>

On Wed, Dec 09, 2026 at 10:10:35AM +0100, Thorsten Leemhuis wrote:
> On 12/9/26 09:02, James Clark wrote:
> > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> >> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> >> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> >> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> >> same problem with a 7.3 defconfig kernel.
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
> Please go with the revert at the start of the thread. This afaics is the
> safest option at this point of the cycle. And I might be mistaken, but
> I'm pretty sure that it is what Linus would prefer (among other from
> what is quoted in [1]). And he will be unhappy with all of us if we do
> not fix this for -rc7 given that we are way past the target time-frame
> to fix regressions he mentioned on [1].
> 
> [1]
> https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-how-quickly-regressions-should-be-fixed
> 
> Direct links:
> https://lore.kernel.org/all/CAHk-=wheQNiW_WtHGO7bKkT7Uib-p+ai2JP9M+z+FYcZ6CAxYA@mail.gmail.com/
> https://lore.kernel.org/all/CAHk-%3Dwi86AosXs66-yi54%2BmpQjPu0upxB8ZAfG%2BLsMyJmcuMSA@mail.gmail.com/
> 
> And sure, the real problem is in another subsystem. But the developers
> there didn't get around yet to review and merge the fix -- an applying
> it now is likely more dangerous then this revert (or is there a bigger
> risk?), which just brings us to the established base (which Linus
> usually prefers afaics[2]).
> 
> [2]
> https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-back-and-forth
> 
> Ciao, Thorsten
> 
> > [1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

If a revert is what happens: can I ask whomever will take care of
getting the actual fix upstream to Cc me on any discussions and
preferably include a patch re-reverting the defconfig change in their
series?

Bart
