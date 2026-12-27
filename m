Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440853;
	b=NpWNND2i+jmIoeqLzfkkiysmqWofdFmyXBBN2DPrjPxK06v6wOx5Z7hTgA8HX+D+QOZR
	 r75kKIFlGM9CAhs2LX/TIE4b0pnhjYZiB7Qey012xjgYKfk7C3YecFu2jUGD1RMH4wRwy
	 o1MxFKNjekpa7VjcYC5CaHi+xAF86RmQ8QJR5yt0F7Va7JZiyIMPCHd1TE4yWJqFSTDnn
	 RwFmg9zn0BGcmA06EVfjJom7yR0ix3g361bben6D/8Ckp1g63YoW6QiHi2LvZWTOqpFN5
	 tXTRvbBQ1IoTXpIk+8TOqupACp/AmOVA5ASM17Vs2voYCLgkpA/fdg9k1uDwMGSZc3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440853;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=n8aym9Ccfiwfb8+Q3bITyYKfPG8kSx0AQTQxhqmdaQk=;
	b=yawiaapE/7kGBTpMxC72YoL86ls4Ik9Bpu3EBPrO7iFIxWrfNly/EZ+7QmKXwW4xv7lN
	 IH68z2rhEE+azh7KTOrNxFyqosoAlqkKu7vncM0FCDaoR9s1UQmIlvmX9MTlHOMmUl8v+
	 FXfeeuKZAXNkYXJTHHKLcSzSbHXV6c4OeZDvjyj8vWW0dRMmtfBlh24hW3Vg8X36hFgt9
	 bhL2+aoap0s6d1O85w/ldVCGVZcPQzvbOPrl5fO+gEKp5HecmjQIupO1a6IvMs8UapYUm
	 zwetRdgdhaaGDrAJT3u1WwOXnbhmVEd1MsJtMPSAs3fX1ha/oXK5koIUijm75OR/GfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Bg+aA1FM;
	arc=none smtp.remote-ip=188.68.63.170
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55242606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 06:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55242606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Bg+aA1FM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1798440014;
	bh=PrpR2OF4IWFlv6cd4A6/d3nk81QTfWrW1d52T9Pd+p8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Bg+aA1FMVgLcO/CbW2Ax+rmm4JuG6sNuRyp806Nnt1/t02uVVpamjyLd+C+ZAJ2QU
	 oJylcch8ldhQbaExGZw5RDIMdGlh8WTI/J1wOw9vl6M0JGwG/oKx6wKx/xZ/wHtvDv
	 xqF2OI8mz+VtxTl0CsUeSpDB99HL2ZoedGDuaqI62OLOIWr7dOgQmbgJ0y1TNIa2WC
	 D8w6lNRt1PLHO8Mkg9LShNoJ3YY8GvGQefBNX4JUp5pjCcWgbxAtUaQKQvs8rZ1acD
	 6RZqvcCEPqoDNDbUwwtiAIilgDhP4nyBqIlQiEkH8A9Q6b8vefAr8Imp+si5OZ5dyu
	 6L52aVePOKmRQ==
Received: from mors-relay8203.netcup.net (localhost [127.0.0.1])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jyRXt2xhpz8Yrp;
	Mon, 28 Dec 2026 06:40:14 +0000 (UTC)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jxrLV2xw8zCc9y;
	Sun, 27 Dec 2026 07:14:10 +0000 (UTC)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jxrLS4XKSz8sq4;
	Sun, 27 Dec 2026 08:14:08 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id D19305F791;
	Sun, 27 Dec 2026 08:14:02 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <f89f9ecc-bc60-4b5f-8c2e-d246bc64951b@leemhuis.info>
Date: Sun, 27 Dec 2026 08:14:02 +0100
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
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Greg KH <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Liviu Nicoara <lnicoara@thinkoid.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev, Burke Cates <burke.cates@gmail.com>
References: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
 <20261225122724.9187-1-lnicoara@thinkoid.org>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261225122724.9187-1-lnicoara@thinkoid.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179835564380.1873872.7007362697177969192@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: D19305F791
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: WMdGuOypJSl98+2CKXQZY5/OCNsEgw7CQ7SvXFFJ6IVGclhj9CA=

On 25.12.26 13:27, Liviu Nicoara wrote:
> On Fri, 25 Dec 2026, Thorsten Leemhuis wrote:
>> Sadly this missed 7.4 final. Wondering how many people will be affected
>> by this -- and if the answer is "likely quite a few or many" I wonder if
>> we should we ask the stable team to pick this up rather sooner that later.
>>
>> Burke, Liviu, what do you think?
> 
> Yes, please -- it is well worth getting into 7.4.y stable sooner rather
> than later.

Greg, Sasha, could you please pick up the following commit for 7.4.y:

190629f1cdcd98 ("drm/msm/dp: skip the link teardown after a failed enable")

For the reasoning see the quote below or earlier messages in this thread.

> Without it, an otherwise recoverable DisplayPort hotplug hiccup turns
> into an immediate EL1 synchronous external abort and often leads to an
> unlogged hard reset. That is supremely annoying when it happens in the
> middle of work, and on X1E laptops running stock 7.4 external monitor
> hotplug triggers it easily.
> 
> The fix is small, low-risk, and has been tested day in and day out on my
> daily driver across normal use and 12+ organic -16 hits.
Ciao, Thorsten
