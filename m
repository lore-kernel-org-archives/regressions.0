Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871347;
	b=sODP60qjxCwC92e5jmQVVnnU7GhF3qBYecdVPIzZJRzK0FfNH2SmCAkfBTCmx1n3siHv
	 fINZI2DjIQyIzGo0kOekT1PRArCeuMQQmhIjX6wjePIkG82xG0YxNXZlKonIGIuHURgOW
	 NLcPO8z7jmmky8C68FGsEiXzvEacMHHT9TY71ncamiizHMQMPkofutqOWrXhAeml3U/wn
	 kHic6fwZ2z6+1gpiopA0n4cLJZRsoBYnuqXpu0ZsW20mZBS/3CmzOvAg+b2kOPe99hnuq
	 90gvl5ujvaUD6NStGJFDqBknQC5fDFvPPEn3b1dFs48T84UfTY1jfddYxH1FOfv6cYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871347;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Rspamd-Queue-Id;
	bh=L/yaAF2ePjGo94d7oSveKIXlbourmxK/XRkUrNuIDqM=;
	b=V/Iejz2EzxnF6Rt3rjL84pZV5+iNng50h7tVKnEo8sjRFl1XxiEM0T7wUxBqGHBONela
	 ZErPac8Ks1h3xBM7LMsP/GNAjx2pVbRBqxVh+6zmpNZQFjOCYp3/hgdbhdJ2sMSblAKq/
	 3OvZ6hsIPopG8cIdACcl7Jd6g8bRevp2HzJ2bg/5yjzS9Zj5c3pZKKPtfQ5M+PqHJHQiR
	 egLKtFW8HtayTsvq0xivbds3rAHKNaAzyKbkNzOK4WrbBkjqxFnh7GyGlXJ2MBOQ6PIGl
	 iyGCf6XW/D5SbE5iIvK0ZivsJVxllsVcbidUX3sMOx8vzWKA/kpVKeus/orRMYVxAeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D7B606A31A
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 16:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jtPDn3ghRzKmcF;
	Mon, 21 Dec 2026 17:42:17 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=listout@listout.xyz
Date: Mon, 21 Dec 2026 22:11:53 +0530
From: Brahmajit Das <listout@listout.xyz>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, 
	Johannes Berg <johannes@sipsolutions.net>, Benjamin Berg <benjamin.berg@intel.com>, 
	regressions@lists.linux.dev
Subject: [REGRESSION] rtw89: 8922ae: no RX data on 80 MHz channel since v7.4
 (rx_status->freq is center freq)
Message-ID: <aylWeshoVHjM_LYY@listout.xyz>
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
X-Rspamd-Queue-Id: 4jtPDn3ghRzKmcF

Hi,

Since v7.4, my RTL8922AE [10ec:8922] associates fine but receives no data
frames: ping to the gateway shows 100% loss. v7.3.10 works fine on the same
setup.

AP: 5 GHz, channel 161, 80 MHz VHT (center1 5775 MHz).

All data frames from the AP are dropped in mac80211 with
RX_DROP_U_SPURIOUS (0x10005). A kprobe on sk_skb_reason_drop shows
rx_status->freq = 5775 for these frames, but the primary channel is 5805:

  spur: reason=65541 len=134 freq=5775 fc=0x4288 ...
  kfree_skb: ... location=ieee80211_invoke_rx_handlers+0x2df/0x7b0 [mac80211] reason: 0x10005

rtw8922a_fill_freq_with_ppdu() sets status->freq from the PPDU chan_idx.
On an 80 MHz channel this decodes to the center channel (155) instead of
the primary (161). The driver has always done this, but commit
6d531b9af16e ("wifi: mac80211: rework RX packet handling") added
ieee80211_rx_valid_freq(), which requires
freq == chanctx def.chan->center_freq. The station lookup fails, so the
frames are dropped.

Reverting 6d531b9af16e (and its follow-up d765df59033f) on v7.4 makes RX
work again.

Other rtw89 chips (8852a/b/c, 8851b) have the same fill_freq_with_ppdu
logic and may be affected too on 40/80/160 MHz channels, but I have only
tested 8922ae.

I'm happy to test patches.
-- 
Regards,
listout
