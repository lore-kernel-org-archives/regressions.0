Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.59.206.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323396;
	b=kMcij4NuZaWMbYLzb8D8YIfGgtDIPw3ePfZ8fKB9YFeCiLPFOLQdY3v3/erZMNHIVHQ0
	 6TvCVIDOfsAJyBFO+EXV4+atfMXxUK0jahAzLDbH7id0jyKnVdGlcOy3fWd88oueJq2J4
	 XCunSifFHOKeAClONyLhMyNtbWrAfleF06R6Djpkvd4s8Uv+U6W9J/DtrNiEDrJbhjful
	 y3L6plpe7IrxIlqdcUJrO7JXfeLvvotslkcOphe1RNhvbBCUCEuoFg/AZGZruYagjy+Nt
	 8BOxt3ldGBcmfiTIjSTMSs4agm8ByRK+qYManFmoxSqiWd4Q/jEbjWCMNzS1SNBR2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=8pnN+S5Uc+teaKySDg5GDxa7046DQmUr7cuhJyz2jXk=;
	b=dmmHRJGvnKud3esJ0GWckof7AdX5rQCoghSiUDY6fXxwoLspjoxxrQyR0jZfHCIXSbUn
	 Iwa/Nc4k2//kj1xKgmG5jFpGkkHQWWPpopaWK0AW3I8k3HzpcUMFiDq2hmNu9W2GhR/iM
	 j3RQbz3odvHnI2Bv/f6i7L/eddiLsFdf5/U1eYRDXKHRrYwOqqJqH+VcWGerGtBENUQX1
	 JteoFgEaZYssdByOxhOS1RAeqltn06eNC6Xfmgr/KgAeNNWk/mnu2xq6txCemDo9fW5Wo
	 KRkupQvyjZ8FUQLLvc0/DJJWfBW/kwEsqXvuOzSr8f94a0+9zDhcGqp13m8P4AujpMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="GLRPsh/o";
	arc=none smtp.remote-ip=194.59.206.189
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [194.59.206.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE15D606A31D
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 08:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE15D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=GLRPsh/o
Received: from relay02-mors.netcup.net (localhost [127.0.0.1])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jpVbF4m4Zz4MCh;
	Tue, 15 Dec 2026 09:29:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797323385;
	bh=S8RdOGLu8v9YuAu25R5DArdv1yVn92GQG8+beP8GdqQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GLRPsh/oQ68TdZ7PfhOp4W1UqE3bnTm3LeWxkLbcMp5M2VsDP6e9x6OFJiKO72Ig/
	 HzuJRoBxmQ2FhMKbIhHUQJfFggJSn6VTBemmnoBsvAD+PBKIdcBIP8w2GjKiJII6nj
	 YzPwCWNn9liLhb2t+A3OU+JCvwJO9hHnkTIO6Dkg+8TLfvLfacvz15BvXGjDR6PHfR
	 O2YrerqaJ0AJat9mjJ7DfUwltm5d6LRzBQrrPf5a/bFhBXBv0rLfX4RkerB1JC/48l
	 uf2sBLzhMb+qguSLw7zwfk4/Q125sguQvhPUSkzoRqfp+jGL8PixzxWixdLhKwWNni
	 IFeTz4VCZ+wEA==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jpVbC2S0Dz7xGY;
	Tue, 15 Dec 2026 09:29:43 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jpVbB2mn5z8sZd;
	Tue, 15 Dec 2026 09:29:42 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 1785D5FB5B;
	Tue, 15 Dec 2026 09:29:36 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <63c8e138-e6c7-424d-a0c0-da390586557f@leemhuis.info>
Date: Tue, 15 Dec 2026 09:29:35 +0100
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
Subject: Re: [REGRESSION] wifi: mt76: mt7925: 20 MHz rate power limits set to
 0 at probe since "add regulatory wiphy self manager support"
To: Will Hampson <hampsonw@gmail.com>, linux-wireless@vger.kernel.org,
 Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>, regressions@lists.linux.dev
References: 
 <CAN=pWWT-XZaXEHeFx0dRVyKx1DOq+OGiQrxCxL=LgHXoQ2MLOw@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAN=pWWT-XZaXEHeFx0dRVyKx1DOq+OGiQrxCxL=LgHXoQ2MLOw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179732337651.2753826.2732374903914010508@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 1785D5FB5B
X-NC-CID: dhdq4TVgF9AkyfRLqqlXi98HzxcRvH6L+d8IHFSeswatk3B/NFw=

On 12/11/26 22:13, Will Hampson wrote:
> 
> I used an AI coding assistant (Claude Code) for much of this work.

I really need to sit down and improve the documentation to make sure
they do a better job, as one important detail is missing from your
report (unless I missed it):

Is mainline (7.4-rc7 or later atm) still affected? At this point of the
cycle it might be even wise to check linux-next.

And yes, claude maybe have looked for fixes and found none, but these
things are sometimes (accidentally or deliberately) fixed in other
layers and thus easy to miss for humans and AI.

BTW: Charlie-cy Wu, the culprit afaics is a commit of yours.

Ciao, Thorsten

> It
> drove the bisect, wrote the test-only debugfs hook and the test fix,
> read the traces, and drafted this report. Consider this a proof of
> human: there is a real person behind this report, and it is not casually
> auto-generated AI slop. The bisect and root-cause work took about 11
> hours of active work with me in the loop, over two days and many reboots
> of my laptop. I ran every test on my own hardware and checked the
> results. I've been living with this bug since August, and I've tried to
> keep this report to verified facts so it doesn't waste anyone's time.
> I'm happy to answer questions or test patches.
> 
> Since Linux 7.3, Wi-Fi on my MT7925 is very slow. Pings to the access
> point average 300 ms to 1.7 s, and tx retries and failures are very
> high. On 7.2.x the same setup averages 8 ms. I bisected the regression
> to:
> 
>   e9f3f1cc133f ("wifi: mt76: mt7925: add regulatory wiphy self manager support")
> 
> Its parent, 9ddb7487aa7, is fast. Loading mt7925_common with
> disable_clc=1 works around the problem. I found no fix in
> v7.3.6..v7.4-rc6.
> 
> Setup
> - Framework Laptop 13 (AMD Ryzen AI 300), MT7925 PCIe, ASIC revision 79250000
> - Firmware: WM build 20261016233029; patch
> mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
> - chip_cap = 0x132 (REGD_EN and 11D_EN set)
> - Country "US" is set from user space, so regd_user = 1
> - AP on 5 GHz channel 48, 80 MHz
> 
> Symptom
> In the slow state, debugfs txpower_sku (units of 0.5 dBm) shows 0 for
> every 20 MHz rate:
> 
>   OFDM  : 0 0 0 0 0 0 0 0
>   HT20  : 0 0 0 0 0 0 0 0
>   VHT20 : 0 0 0 0 0 0 0 0 0 0 38 38
>   HE242 : 0 0 0 0 0 0 0 0 0 0 0 0
>   VHT80 : 28 ...   HE996 : 28 ...
> 
> In the normal state, those rows are 36 (VHT20/HE242 MCS8-9: 35).
> 
> Cause
> With MT7925_REGD_SUPPORTED, the country is first applied during
> wiphy_regulatory_register():
> 
>   mt7925_regd_notifier("US")
>     -> mt7925_regd_update()
>       -> mt7925_mcu_regd_update()
>         -> set_clc, set_channel_domain, mt7925_set_tx_sar_pwr()
>       -> regulatory_set_wiphy_regd(US)    (asynchronous; reg_work
> applies it later)
> 
> When the power limits are built, cfg80211 has not yet applied any
> regdomain to this self-managed wiphy. So every channel still has
> max_reg_power = 0. I logged this just before the US apply:
> 
>   wifi-test: band 0 ch 1   max_reg_power=0 max_power=30
>   wifi-test: band 1 ch 48  max_reg_power=0 max_power=30
>   wifi-test: band 3 ch 149 max_reg_power=0 max_power=30
> 
> mt76_connac_get_ch_power() then returns min(2 * 0, 127) = 0.
> mt7925_mcu_rate_txpower_band() sends a limit of 0 for every rate on
> every channel.
> 
> The firmware seems to keep the lowest limit it has received. A later
> rate-power update with real values does not raise the table. Only a new
> CLC download resets it.
> 
> Before e9f3f1cc133, the notifier ran after cfg80211 had applied the US
> database to the channels, so the same messages carried real limits.
> 
> Reproduction in one boot
> All tests used the v7.3.6 mt76 driver built out of tree. I used a
> test-only debugfs hook that calls the driver functions directly. All
> steps ran in one boot, with the driver loaded once:
> 
>   step                                     20 MHz rows   ping avg (50 pings)
>   after probe (stock order)                0             1772 ms
>   mt7925_mcu_set_clc(US,0) + rate power    36            9.5 ms
>   all channels max_reg_power=0 + rate power  0           271 ms
>   all channels max_reg_power=22 + rate power 0           322 ms  (stays 0)
>   mt7925_mcu_set_clc(US,0) + rate power    36            9.2 ms
> 
> Tested fix
> In the notifier path (wiphy_regulatory_register holds RTNL), I applied
> the regdomain to the wiphy synchronously before the firmware update, in
> mt7925_regd_update():
> 
>   wiphy_lock(wiphy);
>   ret = regulatory_set_wiphy_regd_sync(wiphy, regd);
>   wiphy_unlock(wiphy);
>   mt7925_mcu_regd_update(dev, alpha2, ENVIRON_ANY);
> 
> With that change, max_reg_power is 22 on every channel when the limits
> are built. The 20 MHz rows are 36 from the start. 300 pings averaged 8.2
> ms with 0% loss and 0 tx failures. No warnings in dmesg.
> 
> This was a test change, not a finished patch. It only covers the
> notifier path. The other callers of mt7925_regd_update()
> (mt7925_regd_init during probe, and mt7925_regd_change from scan work)
> do not hold RTNL. A proper fix may belong elsewhere. For example,
> mt7925_mcu_rate_txpower_band() could skip the max_reg_power clamp while
> the regdomain is not yet applied.
> 
> Separately, mt7925_regd_update() hardcodes max_eirp = 22 dBm and 6 dBi
> antenna gain for every rule. The firmware rule data may carry the real
> values.
> 
> I can test patches on this hardware.
> 
> Thanks,
> Will Hampson
> 
> #regzbot introduced: e9f3f1cc133f

