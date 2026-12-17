Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490496;
	b=V4E9n3K7BnfXT7s/jZm583knxaukE19+5ycDStFOputTwVWpZN76so5WYeUrJ1i2mXNt
	 pR7cRm/3Ax8lmHhgGndbFnT5NvC7Zu65L+kurUHi0nN3n3mSzKnhWVmhvBqIGhpIcYjnb
	 aCpQdqnWfg6RL1jweJBP0RhkmWrBodHf70++c27XMUa9Jny6+f004/eZHHtKspOWiGqP6
	 SIXQ7a8TvTKBJ1nbAwG3Al3/ABjBUo/g5H7l2lXsb0LQ+Is4t2qiCyOzCF+2gpMf8N20V
	 qGSqWPkZl1YoaYPgaET5WdFOzuQLuzYNxP/5k5vXJBisV+uxYD10bcnkI6QcEM8jYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=m5fJqS33G1XTLsDAgeOaRuDuwFMfi7Ed4D9DlEzIoYo=;
	b=PgzkjH9tg7qkDVwkXoqmxGhv0Z2cscOxQnCvRO/3r6L6rDykiSZDDfwT0TM1bSq+RFUU
	 1e7TQ1LqOLJrNGgL2NNecKNCsn1AdsdEKFw0A/FjLbniRB3MDOV2KEM2oKkSA7zDv47mA
	 j3L3IT9PCJPN7NTo7CE6KwDdWzQ6P2feond4vGqCczc7nUixvHiwz2EoaNDOvy2uLv7gw
	 oIF7t39XQQhpR4wQFzu0o7ev/hVC+TbFlGtG9s7J02al90GNGRkrzI+dWz6e+kLBH0pUq
	 JRxGonr9CFmifB9casdr5WaHKRflSEBGTKg4urcHZ4ISW9F1EFlGQuxLvedPKf7/Zvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=NLv07NPK;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65F9606A31D
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 06:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=NLv07NPK
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jqhNj6P73z4Rky;
	Thu, 17 Dec 2026 07:54:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797490485;
	bh=s17oIEzEbyhEVi7IP/X01fWMsxfnEduUBMUjierUtF0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NLv07NPK24C6e0t0IeBNmACUAPW+jVp+t2FLgDrR/spAZ1BhzN1WEbbmnz+UpoAmU
	 DNmSOls1+vNtg8z3A8I6g3cDuV9L142YcltMXyWTCgS03bTCKrGnegojXxtccHrg91
	 4TuIx/dmOKUVqYQJQMOkvOycJFS8/nxyH/MILIoVcKex62vykEY8a0Q5uLZrKyMG0L
	 p55mGqspkP//HvTLwayGAkynvZdWoreoO53VMusx/hIJ7AnWbzRLPBrtGxxvYebqjl
	 XL+ZO1h21si6bZivjtBbd7cUxtmykG/OidZ/P6dLOgNqP4IJ/G8GdirOEfP6ZHj5xT
	 Nf+Hyzj5EFgMA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jqhNj5gDzz4Rkn;
	Thu, 17 Dec 2026 07:54:45 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.898
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jqhNh2Vqdz8vMD;
	Thu, 17 Dec 2026 07:54:44 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id E4C605FB7B;
	Thu, 17 Dec 2026 07:54:34 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <5e72f496-1dbe-42af-b9d7-b8b47f52fc58@leemhuis.info>
Date: Thu, 17 Dec 2026 07:54:33 +0100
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
Subject: Re: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
To: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org,
 regressions@lists.linux.dev
References: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179749047527.1809361.11943023692942900443@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: E4C605FB7B
X-NC-CID: dzwEvgVdAxbZsEx7W1p20Ypq/CTd6QIgKV2DNhhAlSMFycAIXdY=

On 16.12.26 23:44, Fredrik Söderström wrote:
> Following commit 6d531b9af16e ("wifi: mac80211: rework RX packet
> handling"), mac80211 validates rx_status->freq against the active
> link's primary channel frequency and drops frames that report another
> frequency.

There is a discussion about problems caused by that commit including a
proposed fix here:

[PATCH REGRESSION] wifi: mac80211: also accept RX frames reported on
channel center frequency
https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/

Does that resolve all your problems as well or is yours something
completely or partially different? Ciao, Thorsten

> On RTL8852AE (firmware 0.13.36.2), polling R_MAC_PIN_SEL (B_CH_IDX_SEG0)
> during hw_scan on an 80 MHz 5 GHz link (primary channel 52, center
> channel 58) shows that firmware writes the center channel (58) instead
> of the primary channel (52) into B_CH_IDX_SEG0 during scan home-channel
> returns. As a result, rtw8852a_fill_freq_with_ppdu() reports 5290 MHz
> instead of 5260 MHz and mac80211 drops RX data frames (44-60% ping loss
> across every ~4.3s scan).
> 
> Extend the chan_idx_code center-to-primary channel remap introduced for
> RTL8922A/RTL8922D by "wifi: rtw89: correct reported RX freq to prevent
> dropping by mac80211" to rtw8852a. Since RTL8852A stores raw channel
> numbers directly in B_CH_IDX_SEG0 without rtw89_encode_chan_idx(),
> compare and remap the raw channel numbers. For the MCC case, return
> early to leave status->freq unset as on RTL8922A/RTL8922D.
> 
> Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
> Signed-off-by: Fredrik Söderström <tirithen@gmail.com>
> ---
> Based on pkshih/rtw (rtw branch), on top of Ping-Ke Shih's Wi-Fi 7 fix
> (commit 2e57a53c00d8):
>   "wifi: rtw89: correct reported RX freq to prevent dropping by mac80211"
>   https://patch.msgid.link/20261207071006.45778-1-pkshih@realtek.com
> 
> Tested on my laptop (Lenovo Yoga Slim 7 Carbon 14ACN6 82L0), RTL8852AE
> [10ec:8852] subsys [17aa:4852] (CV: 1, RFE: 1), firmware 0.13.36.2
> (52acc807), 5 GHz ch 52 (80 MHz, center ch 58, country DE, WPA3-SAE).
> Testing v7.4-rc7 (regression from v7.3.8, taint=0), gateway ping during
> hw_scan went from 270/540 (50% loss across 12 scans) unpatched to
> 360/360 (0% loss across 7 scans) with this patch.
> 
> Untested: MCC mode was not tested on hardware (only SCC 80 MHz 5 GHz),
> and other AX chips with chip-specific fill_freq_with_ppdu handlers
> (rtw8852b_common.c, rtw8852c.c, rtw8851b.c) were left untouched as I
> only have RTL8852AE hardware.
> 
> Disclosure: An AI coding assistant (Antigravity/Gemini) helped analyze
> debug logs and draft this patch and commit message; I reviewed the diff
> and built/tested it on my own hardware.
> 
>  drivers/net/wireless/realtek/rtw89/rtw8852a.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852a.c b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
> index 5207df4f9c..aa43db6e0e 100644
> --- a/drivers/net/wireless/realtek/rtw89/rtw8852a.c
> +++ b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
> @@ -2,6 +2,7 @@
>  /* Copyright(c) 2019-2020  Realtek Corporation
>   */
>  
> +#include "chan.h"
>  #include "coex.h"
>  #include "fw.h"
>  #include "mac.h"
> @@ -1354,6 +1355,8 @@ static void rtw8852a_set_channel_bb(struct rtw89_dev *rtwdev,
>  				    const struct rtw89_chan *chan,
>  				    enum rtw89_phy_idx phy_idx)
>  {
> +	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_idx);
> +	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
>  	bool cck_en = chan->channel <= 14;
>  	u8 pri_ch_idx = chan->pri_ch_idx;
>  
> @@ -1371,6 +1374,8 @@ static void rtw8852a_set_channel_bb(struct rtw89_dev *rtwdev,
>  		rtw8852a_bbrst_for_rfk(rtwdev, phy_idx);
>  	}
>  	rtw8852a_spur_elimination(rtwdev, chan->channel);
> +	code->center_ch = chan->channel;
> +	code->primary_ch = chan->primary_channel;
>  	rtw89_phy_write32_mask(rtwdev, R_MAC_PIN_SEL, B_CH_IDX_SEG0,
>  			       chan->primary_channel);
>  	rtw8852a_bb_reset_all(rtwdev, phy_idx);
> @@ -2177,12 +2182,19 @@ static void rtw8852a_fill_freq_with_ppdu(struct rtw89_dev *rtwdev,
>  					 struct rtw89_rx_phy_ppdu *phy_ppdu,
>  					 struct ieee80211_rx_status *status)
>  {
> +	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_ppdu->phy_idx);
> +	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
>  	u16 chan = phy_ppdu->chan_idx;
>  	u8 band;
>  
>  	if (chan == 0)
>  		return;
>  
> +	if (chan == code->center_ch)
> +		chan = code->primary_ch;
> +	else if (rtw89_get_entity_mode(rtwdev) == RTW89_ENTITY_MODE_MCC)
> +		return;
> +
>  	band = chan <= 14 ? NL80211_BAND_2GHZ : NL80211_BAND_5GHZ;
>  	status->freq = ieee80211_channel_to_frequency(chan, band);
>  	status->band = band;

