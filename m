Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894755;
	b=KamxuKGnuqszuzW7HJMFbheSagMWKAEWJILVY2tsKlmdNM39eLutxdKToV96FmGUOnj7
	 M1OT43QFMf3cN1KfLObKZTwnOQvKoaKwjjzv1kELUnk0mbS7aG6QjBVzb0Pgj1GlLQ4UX
	 Tqqm9BUZYWxwnGBly8oUTkL+GWtEM4bPQUjpweYQjHCp2OGvJHNMu7dwb9KUNsRwjXxIG
	 3bphMQPQnZqgQHIjpRJjYkzyc4/PtSpZoTQqYOgv7LSp+gTsPuL355g04uEXGs4kKsLgx
	 Hk0sqV7DMxjilcgLeuMZtvV7M6JqFwhXE3+0aY3sn6KQbRAR/oPOwT1zjqKTTPzc56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=bpMMny1Y96INd4oe3X0HaHcb79yLhbSS4RIBG7Kmfzo=;
	b=XRNx5OkzUeJ1v6gNNxjdf+eingPwDaztNf/MntfAg10Zt0G4WpRR+zVHvnzHXGQBjV6Z
	 s96Zh7SDyrTysX2u85XPtQxnykqZlzYNc1rR8wUtLgLNhpbv38umiok5+WPNUIdYdT7fc
	 XDieK8O/cK9cPhDEgqz37853h9z45J2wkaeniz6iJ9OK5ghoEEq509EUlQq3rOCedL4SF
	 R/BErp/x/DgMgl5BLkH//S4i02f0wqRWrW8sh0zoPVWvtUbnuJ9ICy/b/PW79RYJyeh9y
	 bCqSHX+b8LK3AqRhLFP4fAI7a57IeaoTfF9IyuL3kSsfI1v8MBTfhvZDc2qi0UwHhOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=FFPdqxJc;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB18C606A31D;
	Thu, 10 Dec 2026 09:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB18C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=FFPdqxJc
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jlS3T1WSBz4VZs;
	Thu, 10 Dec 2026 10:25:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796894709;
	bh=Kgny97FH5fCamUEwdSMvKZuil3II5ri2w6GBJRI9KL4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=FFPdqxJcVOu0F4bmrQS18FzQEb9L0AQ2yVyCTvz5aUnAaKSQ6a1MK9GNAQ8YOtg37
	 B6exPpHCRBLw2HjfoG9wmID+S0HKXpM/CflF+r2KPh3GzgOlZS6erwUfn0uZgVWV+O
	 xFZ4YP0agDx4o6RWQwPVyN5zwwok9NCm+Rraq7jHnr5FHNrizYvIGXlyWiv5dniiWd
	 r7PscCjG/tsq1b9UqzBorEtFma4kQbGkEgNDbCw1JRGVnHgPbwt40LjRdSUi+YDihE
	 CTwvdzL0dszF5zVLzrYRP1WTYjwlklClTlmqwNPD6Px2o3LUJjcod9FHyKZWy+0MAH
	 yEjFY11EXh5vA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jlS3T0mZNz4VYQ;
	Thu, 10 Dec 2026 10:25:09 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jlS3T15pDz8v1w;
	Thu, 10 Dec 2026 10:25:08 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id EB98C5F9EF;
	Thu, 10 Dec 2026 10:24:57 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
Date: Thu, 10 Dec 2026 10:24:57 +0100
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
To: Bartosz Golaszewski <brgl@kernel.org>, James Clark <jjc@jclark.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>,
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
 <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
 <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179689469861.2079576.11471522050079232197@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: EB98C5F9EF
X-NC-CID: lEx8TIWGGA/sWb7jeEdnBm7VChwQrxNBTiY93eGKtxBNMtG0fQ8=



On 12/9/26 15:15, Bartosz Golaszewski wrote:
> On Wed, Dec 09, 2026 at 10:10:35AM +0100, Thorsten Leemhuis wrote:
>> On 12/9/26 09:02, James Clark wrote:
>>> On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
>>>> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
>>>> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
>>>> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
>>>> same problem with a 7.3 defconfig kernel.
>>>
>>> That is true of defconfig, but not of kernels built without ARCH_QCOM
>>> and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
>>> BeagleY-AI, and a 7.4 one does not. For those kernels this is a
>>> regression in 7.4.
>>>
>>> Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
>>> with the basic approach; 2/2 does what Johan suggested, dropping
>>> generic_subclass so that the driver's probe can defer before the
>>> device is configured; Sashiko found no issues; I have been running it
>>> for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
>>> not been reviewed by a USB developer, and USB is not my area of
>>> expertise.
>>>
>>> Bartosz and Catalin would rather not revert, Arnd has not commented,
>>> and Greg offered, as a fallback, to take the onboard_usb_dev fix for
>>> -final. But nothing is queued yet, neither the revert nor the fix.
>>> Thorsten, could you help get a decision?
>>
>> Please go with the revert at the start of the thread. This afaics is the
>> safest option at this point of the cycle. And I might be mistaken, but
>> I'm pretty sure that it is what Linus would prefer (among other from
>> what is quoted in [1]). And he will be unhappy with all of us if we do
>> not fix this for -rc7 given that we are way past the target time-frame
>> to fix regressions he mentioned on [1].
>>
>> [1]
>> https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-how-quickly-regressions-should-be-fixed
>>
>> Direct links:
>> https://lore.kernel.org/all/CAHk-=wheQNiW_WtHGO7bKkT7Uib-p+ai2JP9M+z+FYcZ6CAxYA@mail.gmail.com/
>> https://lore.kernel.org/all/CAHk-%3Dwi86AosXs66-yi54%2BmpQjPu0upxB8ZAfG%2BLsMyJmcuMSA@mail.gmail.com/
>>
>> And sure, the real problem is in another subsystem. But the developers
>> there didn't get around yet to review and merge the fix -- an applying
>> it now is likely more dangerous then this revert (or is there a bigger
>> risk?), which just brings us to the established base (which Linus
>> usually prefers afaics[2]).
>>
>> [2]
>> https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-back-and-forth
>>
>> Ciao, Thorsten
>>
>>> [1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/
> 
> If a revert is what happens: can I ask whomever will take care of
> getting the actual fix upstream to Cc me on any discussions and
> preferably include a patch re-reverting the defconfig change in their
> series?

Sure. Can you maybe quickly mention which "defconfig change" you mean
exactly, I looked and was not totally sure which one your meant. Or
James: do you known which one Bart meant exactly? Then it would likely
be good if you could submit a v2 that with a second patch that reverts
said defconfig change for now.

Ciao, Thorten

