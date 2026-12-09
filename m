Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807466;
	b=uevrJn7Bus/coYqw5DpdeXvMIQenPJaUmmxU9QUSr1F2xAJRPRKP6nuK7bsc5ytG7qd3
	 3Gm8uVv6B+Q+BSL75m56W+EAwy7waGgXEcu7hWrs2Qu+sfh7O66GP3Tjjpa46YdulC2MQ
	 dK9kqabW1PiWb/O6GVDFAT3wT6V+vTIf/TGO3puitQDu5wZ2b6m351FOnuprr4evS5CeI
	 OQPekyY5Cp72Ker9plaabgDnXhW0zB/3eF9w3kRS1vJKrY3zDhSTeiNY8GwVmVIPYI9eR
	 fgVlpa9AKuUk0zFajRkA+R/+6/p2hetsb9EiyqunKO04V8rJmkfbE/f7USOVrozAnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=b7queJRpajzC9mV1cJ/rAnm0vkpMarVkCSYc4BH5law=;
	b=x8vjivDIFgWSSTAaKoSr9rM2Fcd2/9pbO4MBDBDqV07qjq7tVX3mTth6WGZtDTS3Rset
	 u0o6unxTDIuo29KDh7p73i0NNBcVesiHRZEw7X0RBBe6vTVI6p78EJocZSxMB79+MDbbe
	 4q+9947XevTSIvsJDjeINvLzpdYNZnGR3i2w+wANOu5ox12ylYlERk4y9R7GWBVvMIsoL
	 iVe0IgMNyFuiRFnLWqXDy5kkLDmkAABAQVoHT2RELa1v/N762EKbJk0zB2wGya1ONqVrW
	 UNL0S0LgGWVXcpHX/jvxxBr/Y/kAQrtVnOb3bRxa+n4yp6I+255YFj9JlN0OQT0fLfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=OZ8n5jgZ;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0C7606A31D;
	Wed,  9 Dec 2026 09:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=OZ8n5jgZ
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jkqnL6QGMz4GPC;
	Wed,  9 Dec 2026 10:10:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796807446;
	bh=36MiG8G4T6iB1cXnIyq74kPlJJJorc767CQLLvNPhBM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OZ8n5jgZ6GbfSGOoTlUnS/2yC7W/v+JGSOE//ORb45//IxzWkCyQy2NZ/gZWzwErO
	 eLhPt4iM9204/CkAoaILp6WnxjQwYNq1Pg4qc3rHDK32rKbDKPn/x2N2RItaWDI76V
	 9Rhy42CvVRtG9T5oT83ESEeXTfevFjU1GewLyKLMYrTdjgXAJyDkTV1bAYR45uEGeY
	 b33qSXAYoQqm1kN7jlxxVrZyfVFmiuR7KtIqerESEPFHd6f0NCW2rTUyFcWAnsELkq
	 NNrIDJPvjC/0oVTVhnhhYAkAIgKSld2p1uakRq4y5Jgr/BLOohrV4IKkeDaATDaiTq
	 mFg28AEz6TBAA==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jkqnL0qpNz4G0N;
	Wed,  9 Dec 2026 10:10:46 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jkqnL4ncmz8svH;
	Wed,  9 Dec 2026 10:10:46 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 396FD5F790;
	Wed,  9 Dec 2026 10:10:37 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
Date: Wed, 9 Dec 2026 10:10:35 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
To: Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>,
 Bartosz Golaszewski <brgl@kernel.org>, Will Deacon <will@kernel.org>
Cc: James Clark <jjc@jclark.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>,
 Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261209080241.628879-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179680743806.1903859.2887951350891703803@mxe9fb.netcup.net>
X-NC-CID: gULMRBwsC90WwEA5lkjiKxoDgpZC2H55KTx/cPOYNO3A89kp8gw=

On 12/9/26 09:02, James Clark wrote:
> On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
>> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
>> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
>> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
>> same problem with a 7.3 defconfig kernel.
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

Please go with the revert at the start of the thread. This afaics is the
safest option at this point of the cycle. And I might be mistaken, but
I'm pretty sure that it is what Linus would prefer (among other from
what is quoted in [1]). And he will be unhappy with all of us if we do
not fix this for -rc7 given that we are way past the target time-frame
to fix regressions he mentioned on [1].

[1]
https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-how-quickly-regressions-should-be-fixed

Direct links:
https://lore.kernel.org/all/CAHk-=wheQNiW_WtHGO7bKkT7Uib-p+ai2JP9M+z+FYcZ6CAxYA@mail.gmail.com/
https://lore.kernel.org/all/CAHk-%3Dwi86AosXs66-yi54%2BmpQjPu0upxB8ZAfG%2BLsMyJmcuMSA@mail.gmail.com/

And sure, the real problem is in another subsystem. But the developers
there didn't get around yet to review and merge the fix -- an applying
it now is likely more dangerous then this revert (or is there a bigger
risk?), which just brings us to the established base (which Linus
usually prefers afaics[2]).

[2]
https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-back-and-forth

Ciao, Thorsten

> [1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/
