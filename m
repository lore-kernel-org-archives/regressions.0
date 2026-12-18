Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610488;
	b=yE4NdLVrRLXeZc8/1We1O0uOT2j0omXrTAnRQT7BFvmDikhGiji82E1RflLTDvXd3Pj8
	 EiURVJs8OlYVCISb2iMw5AqzIrfdOTjO+AWi0W1eRAXxzxlEAKfW2fUCZh1yegyLGmRGZ
	 lK3GzOpjiQOZ7wajgFfoaXfvF1fi7cBEvzK1GJgI2bokrEovIYf+sJoVSCJ2R34rok6H5
	 Cpc+YdGeVHPklYQoTUQsLHiGyf9CvJH/AYtEh/07eQ8x41qKpOhTOO4FKpw46hUidGwJS
	 XzRX9lKseU60zMjjQZrZdLV9vaZSnyol7v5Hy7lcZvhMKNhcXbqHeh2Uun134Itmnhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:From:
	 Content-Language:Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-PPP-Message-ID:X-Rspamd-Server:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-NC-CID;
	bh=6pXUc8JKlj+m5PgWAGtDnCcFmCmKy8yoCvZMuGr/EnI=;
	b=5dN5CCEXDdX/q28P17RKw4RmbXMqNzL4OTtDU1CSJFYSTmgOxPVCDrX67Mf+Gn7wr4aL
	 +RR53/Uy7avhySK+Mg8AxROUbJYeb045yot/S/gz1Mv7EvLhg7y16BQsAvGZgRp5YR08J
	 huaTVU0D/+QZjKgLIwkv7gQhuZI0MmuP6VJWamiPN/jiTobBTFqx7sDFi9JgjS3FZWjAO
	 3+NHXb/UnpHCf1CHe9jhRRs1e899wx9XjjBf+BaKOOL7rwbUQ2GyiJiaT86k2hXSQaf6j
	 YgYceQRC+AqAMaiXi9FhgWvpjBFXNsad0rG20PFq3B99rcqIBkfSI3cCuACso7C3Yfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=VzdOj6Pw;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E480606A32D
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 16:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E480606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=VzdOj6Pw
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jrXlj1G0Gz3yP8;
	Fri, 18 Dec 2026 17:14:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797610449;
	bh=6pXUc8JKlj+m5PgWAGtDnCcFmCmKy8yoCvZMuGr/EnI=;
	h=Date:From:Subject:To:Cc:From;
	b=VzdOj6PwhiSi4OY0SFdCX5PcED0RkJsmXziLQURwUzhwdy3pmDYfX5EQdOWtOy0Pq
	 /pCsCn2kOHCyjD9YwGhCsG9bktCY9zPGEjxeKVprrucxRL0ab+OIGHjyer/TK/7zBd
	 lUiVZeYT7GrXymT48Tie8iS3ppQbGFilOoFIbQUQdCcO9kHvWyGm9qCQ6yCznDgxu+
	 CbDyV/ByRBaQXUc7Ves0L0Rc7IPRkFBFPh3Z0o9Y0zTCsrz+WgYnaVq82/2qBPHI7b
	 +WXv03w/KH06gyAkiC3L5HHiIou0zmcuHifKFlrXKKJaGE5zEJNxh/HphAllbbzPI8
	 yd7QCNzXo79EQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jrXlj0Pj9z3yJw;
	Fri, 18 Dec 2026 17:14:09 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jrXlk6SYPz8sgw;
	Fri, 18 Dec 2026 17:14:10 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id B12A05F9CB;
	Fri, 18 Dec 2026 17:14:09 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
Date: Fri, 18 Dec 2026 17:14:08 +0100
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
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
Subject: brief and rough regression report post 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux kernel regressions list <regressions@lists.linux.dev>,
 LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179761045013.2818921.4029983608219771860@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Queue-Id: B12A05F9CB
X-Rspamd-Action: no action
X-NC-CID: 3aa8mAy0lKVBLikZ+OBzcK2w7h03wIgrvAl3oYDYwQDvoHZbo5c=

Hi Linus! Due to lack of resources and backing I these days cannot
monitor regressions as closely as I used to and thus also often unable
to prod where needed. But FWIW, here are a few unresolved 7.4
regressions that have fixes available and felt worthwhile pointing out
to you; most of the fixes are even in -next, but afaics not heading your
way for -rc8 or final.

###
# drm/msm/dp: SoC resets
#
https://lore.kernel.org/lkml/20261104072048.3486286-1-burke.cates@gmail.com/

The report from 2026-11-04 (see above) contains a fix that recently
appeared in next:
190629f1cdcd98 ("drm/msm/dp: skip the link teardown after a failed
enable") [next-20261207]

I and the reporter asked for this to be mainlined this cycle, but we did
not even get a reply from the maintainers.


###
# mtd: spi-nor: writes to a MX25U51245G are lost without any error
#
https://lore.kernel.org/lkml/20261209014028.233661-1-chengminglin@mxic.com.tw/

Reported 9 days ago, a fix recently made it to next:
https://patch.msgid.link/20261210102250.53510-1-paul.cercueil@bootlin.com/
d5cc31c0bd0109 ("mtd: spi-nor: Ignore octal PP bits on < JESD216C")
[next-20261215]


###
# bpf: verifier rejects XDP programs that v7.3 accepts
#
https://lore.kernel.org/regressions/20261214100104.4015511-1-aurelien.deroide@exoscale.ch/

A fix is found in next since 20261105 and the maintainer stated: "We
wait until bpf-next merged and then people who care about old kernel do
backports themselves."

https://patch.msgid.link/20261103234104.208239-2-alexei.starovoitov@gmail.com
45d59681f3cc43 ("bpf: Keep the range of a packet pointer when a number
>= 0 is added")


###
# xhci: various problems (poweroff, webcam broken, hang); reported by
# multiple people, affecting stable, too
#
https://lore.kernel.org/stable/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net/
https://lore.kernel.org/stable/CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com/
https://lore.kernel.org/all/20261218014519.33726-1-jearil@gmail.com/
https://lore.kernel.org/all/caba4f94-7995-4e11-898a-f282c76cda21@krc.cc/
https://bugzilla.redhat.com/show_bug.cgi?id=2596433

A revert is in next, but not in pending-fixes, so apparently scheduled
to be merged in the next merge window.

https://patch.msgid.link/20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com
ed33571be24683 ("Revert "usb: pci-quirks: always assert xHCI OS
ownership"") [next-20261216]


###
# wifi: rtw89: wifi stopped working with an 5GHz AP
#
https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/

A fix is in -next since two days:

https://patch.msgid.link/20261207071006.45778-1-pkshih@realtek.com
2e57a53c00d87e ("wifi: rtw89: correct reported RX freq to prevent
dropping by mac80211") [pending-fixes-20261216]

###
### WIP to get a fix mainlined
###

###
# bluetooth: HSP/HFP profiles broken; various reports, affects stable,
# too:
#
https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.dev/
https://bugzilla.redhat.com/show_bug.cgi?id=2596766

Paolo was trying to get all fixes upstream for 7.4, but those afaics
missed this week -net pull and I have no idea if there will be a second
PR with them:
https://lore.kernel.org/all/24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com/
https://lore.kernel.org/all/CABBYNZL7cPwFFrf2EMRpswTrKOzHwL8gn9+EmUVz1TGYxGUZQQ@mail.gmail.com/

a87c215af86834 ("Bluetooth: hci_conn: Introduce
HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE") [next-20261216]
8ea8d85924c3b4 ("Bluetooth: btusb: Fix broken HFP over HCI data path for
Intel controllers") [next-20261216]
+
https://lore.kernel.org/all/20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com/

###

FWIW, I know about a dozen more 7.4 regressions, many of which were
reported in the past ~10 days. But only some have fixes, and most of
them are still under review; and most seem to be about issues that
hopefully are rare. For details, see:
https://linux-regtracking.leemhuis.info/regzbot/mainline/

Ciao, Thorsten
