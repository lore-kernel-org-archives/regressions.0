Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126027;
	b=RK7ZwkAQLZktwxZdIHoyys8XTvuEzuvc4gDbF/Zfx8UPQ2sEGDzIK14K7SNUYwWfVDF2
	 ocxT43/81ekuXM2hnupUVnICaYR7I7Eny4jb2ZxkQIEdY0rcNJsMClWXrJj9lwDSC2iGn
	 BmyDywcJchFtMCtNcEADDJ0QNz40BFBDzXkxWyuZz5TSUH0SoM6cCN88lHbWWSi4JffY4
	 ++VwombMTtRpTVxQU9xa0oPJN2WoFm+joNHonXhwI1PJ+7BgTcUgIfik5vd/JEX7Gt3DP
	 5v7N+AOpA2LNW2310IPNuylBi6DzDiMGP3Q9ajturahVwKVYnxruwHCfsxnS0oe7Ugg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=Mv6FHzI8aT2Yvk+eWHeK/yLAolGWXjAckpoPUFDvQQY=;
	b=WWP8687WYmWESoQYLy4k/MelFNwEfez/ETJQ7v+8wA17Wb60VDz3M6o+m3adkawIkv2O
	 X6CHbJZuIqnE9kOCa4rdH1z/xdQg3TA1BcLn3AGgfwPZPwkwAcXUywmUn+/Lisp6G7HFi
	 g/4XXn7Ww77UAYVGRjMM2SC5QtSzi7kJnW0zIIw7oLQwnfezOi4OMuxgHuzgJMo8/PEzl
	 uIEY4BOnqx77nDSsUQoQhTXNbZaHqgAp72b7N2Hzcj0xPDxYh6toFL8mbGdaquY2LR95m
	 Im59RKG4C+eBoWBUstFPXdG4esg28AQYm/KXbSYUN7LF+3kfUXAdYO7EBuLVVLw/WmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=UiHevJig;
	arc=none smtp.remote-ip=188.68.63.174
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07290606A329
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 11:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07290606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=UiHevJig
Received: from mors-relay8204.netcup.net (localhost [127.0.0.1])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jdzmt2gkxz8s0m;
	Tue,  1 Dec 2026 11:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796126014;
	bh=Flm5WV2lGKG80X8ZGCE2jDAY6JW/jKpNEFrRthh2wng=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UiHevJigIuf3T+s6zO5xAIPR+fOdvlNB71eXXViq3nMKWDzCEAik+kwmu9n71Tq8B
	 rzKq5XmiiuidTEaICe+SUt7zeqk56E1669aNR4irACqpElyfqahcEikTiTARMYWQ7W
	 onJpMeOI1aOlVIipNfRzAOn061559NspZjwTJSunHuNSWWA21NZju4nX3QiTryuqih
	 oXPGKuX/yqc+xk5D/ZQQzmpg0y8TXqr1oUdbjPdIYj65a5cl2gDtrHVAOB3xsmNmTI
	 kElQwfa9qM4RdrqPo0TYE7+Ly8D2orbRDtQxpJUZ6OUMkFPUiI0ZeT1zGDDjzJtFm3
	 YA+E2nf6nwkvQ==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jdzmt1sprz8s0l;
	Tue,  1 Dec 2026 11:53:34 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jdzmq6hWPz8vK3;
	Tue,  1 Dec 2026 12:53:31 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 4AF1B5FB7B;
	Tue,  1 Dec 2026 12:53:10 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
Date: Tue, 1 Dec 2026 12:53:09 +0100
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
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing
 after the device is configured
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: James Clark <jjc@jclark.com>, Alan Stern <stern@rowland.harvard.edu>,
 Matthias Kaehlcke <mka@chromium.org>, Johan Hovold <johan@kernel.org>,
 Bastien Nocera <hadess@hadess.net>, Arnd Bergmann <arnd@arndb.de>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Douglas Anderson <dianders@chromium.org>,
 Robert Nelson <robertcnelson@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
References: <cover.1794018128.git.jjc@jclark.com>
 <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com>
 <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info>
 <2026120143-earplugs-cyclic-e886@gregkh>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <2026120143-earplugs-cyclic-e886@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179612599083.482839.5485616272842148119@mxe9fb.netcup.net>
X-NC-CID: 19nnNl3azwgQ31OuvVoENv4fh4A0mRxnTm51z6plLCRJ2SNqWGY=



On 12/1/26 12:37, Greg Kroah-Hartman wrote:
> On Tue, Dec 01, 2026 at 11:43:35AM +0100, Thorsten Leemhuis wrote:
>> On 11/7/26 03:36, James Clark wrote:> onboard_usb_dev breaks the rule
>> that a driver must not return
>>> -EPROBE_DEFER from its probe after it has registered child devices (see
>>> commit fbc35b45f9f6 ("Add documentation on meaning of -EPROBE_DEFER")).
>>> Its USB device driver sets generic_subclass, so the generic probe runs
>>> first and registers the device's interfaces. onboard_dev_usbdev_probe()
>>> then returns -EPROBE_DEFER until the platform device for the onboard
>>> device has probed. On the BeagleY-AI, this results in a probe loop,
>>> which has broken booting since commit f918e3804498 ("arm64: enable
>>> HAVE_SHARED_GPIOS for all ARM64 platforms").
>>
>> Is this patch still in somebody's to-review queue? It fixes a 7.4-rc1
>> regression (the BeagleY-AI stopped booting for James since
>> 8bc063641cebf9, which was authored by Matthias Kaehlcke), so it would be
>> good to get this fixed before -rc6, as Linus by then wants all known
>> regressions to be fixed.
> 
> This says it fixes an issue from 6.0,

See "On the BeagleY-AI, this results in a probe loop, which has broken
booting since commit f918e3804498 [...]" quoted above, which is a
7.4-rc1 commit. Or I'm missing something here and making a fool our of
myself with this mail. :-D

Anyway: one more reason why it might be wise to mention commits that
exposed older bugs in "Fixes:" lines.

> and isn't tagged for stable,

Which likely is fine then.
> No, there should not be a rush to resolve an issue that has been present
> since October 2022, we can take our time here :)
Sure, I'd fully agree here if that recent commit wouldn't have exposed
the bug.

Ciao, THorsten
