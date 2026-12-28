Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.59.206.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463569;
	b=mPKAC9bEDU1Yo80O6lFdOh5i7B+jM8EzvUQYnBi0ZuW/HJncQ8fcQNRahC9sIaZk3dk9
	 LrkGujFVbBYLvQBZ6+A1GC/e0k+pF8LhgYssQe6qTMXndKw1BCR020kt6D4xrWy+t3ioh
	 0qcBsi3iIzDswgVgcovHDM85LulETmqjgG/5dSTLqfeGXzZcORKwYG6zk2alKGSZgmu+7
	 38ic6RXwSvYf1S+LLv55Zg8+j6U+MgW0SPW0eIusvn9PSDewX65R+oGfZmH/eQchSUJs9
	 chMLbYRWgQ76YFhLEHZgOkYYUFwTOY9woUpkBjs2UnN316ZP11nLTeVZvMvGRN0em/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463569;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=5arczomJhB8aFy3Dnb4vVIqmAzsAtbJwqujBu0WRhq8=;
	b=EwemCTdwFB5oyymRleVpI3Iho5wC4e6VzXAywTwUhziEzsAdE8Odc1s1ByVwxwZRtcs9
	 R1jX2uWei689j261/sh/8YeQi8FU/CmbBvyA+LsItYh3LODduS/lnUa587s2KqNEBA7iN
	 5fnuiRx93uvLRKCjeyWuLNFP1h2ZVr2Ycvu+B6ZT4C/G/tB9yKQsMlnGGb2r3XxAVwt/m
	 CMQGFT2iaH4rMtoGeXLuc/vQHI1KdboF9n022UkWyKmxEKIDm5kGm6sqqFLazTwF50vcU
	 CEt0sJv3Rxx9iLpQHyY0SucGeWbyfis1Wk8e8xaTbe+BKvAHYgILS1c0w2qm8hph0sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="WAQK/5SX";
	arc=none smtp.remote-ip=194.59.206.189
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [194.59.206.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE3C606A685
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 13:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE3C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=WAQK/5SX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1798463527;
	bh=5arczomJhB8aFy3Dnb4vVIqmAzsAtbJwqujBu0WRhq8=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=WAQK/5SXywkg7Ev7enB0KVA//yDvqmljRooD/OpLlJpejPhEE/BOr0nDd2mZ/4T7w
	 h+OBXFBCw+ToRzEMCz2G1BkY4qyuEp6bN5OmAxuz57mWTNycXl+QFKjPy8WpizqH2E
	 /uCsTIPI++PtYKvhc4iP7kLeHhyvkwxBKZkV27xELDT7bXLPESyy1wzQAoSJLaj/c1
	 sgxTI3lKAT0FpyabJTts12rTJzmzO7WIkvtLVMVJtgnKQ6xtnvmAemleqPtKhMPEH5
	 7ulKzLz++LUaYcl63tMU7MoY59TOaaHE3gevzyKznd+Y2/jJrXb5axELy+obdsHXMN
	 GjiQZ3U5nXF/w==
Received: from relay02-mors.netcup.net (localhost [127.0.0.1])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jycF30WJXz3xfs
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 14:12:07 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jycF26rM8z84Q8
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 14:12:06 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jycFh681Cz8sdL
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 14:12:40 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id BC5F45FB0E
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 14:12:39 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <dc2708a3-2022-45d0-8b7e-4915fbb8e340@leemhuis.info>
Date: Mon, 28 Dec 2026 14:12:39 +0100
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
Subject: Re: Thread for updating minor properties of tracked regressions
 [consider ignoring it!]
From: Thorsten Leemhuis <regressions@leemhuis.info>
To: Linux kernel regressions list <regressions@lists.linux.dev>
References: <fb0c84ab-5407-4a17-bbe7-832d8c4a51da@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <fb0c84ab-5407-4a17-bbe7-832d8c4a51da@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179846355999.2984147.3337035900561802322@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: BC5F45FB0E
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: xcp4cOx43D8NUPDDGIkJiKaGnUDHMN/+21MNZzSVT/RboVfVcQw=



On 09.03.24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/CAANDXbVamja%2B%2BQricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com/
#regzbot fix: Revert "arm64: dts: allwinner: a523: drop the PA GPIO
interrupt"

#regzbot report:
https://lore.kernel.org/stable/CADM8ODZZZErUQZ1E2f6zawOxaAr-qkEs0rpCqeqUH0Q6_ytjew@mail.gmail.com/
#regzbot fix: Revert "media: adv7180: Do not write format to device in
set_fmt"

#regzbot report:
https://lore.kernel.org/all/CAMSbv=78da4TBE-Sjn8wS-b+fNtrPFnRNWbQ9-Zc1GpO1c24TQ@mail.gmail.com/
#regzbot dup: https://bugzilla.kernel.org/show_bug.cgi?id=222489

#regzbot report:
https://lore.kernel.org/all/CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs%3DCMfs-M-x9ZvDw@mail.gmail.com/
#regzbot introduced: b7b63475903c
#regzbot title: mtd: spi-nor: laptop freezes for 5 seconds on every
resume from s2idle

#regzbot report:
https://lore.kernel.org/all/b2df3351-244a-4878-bfdc-ae1a1c1add8f@11110b.de/
#regzbot fix: rcu: Fix racy re-initialization of irq_work causing hangs

#regzbot report:
https://lore.kernel.org/ntfs/DBAP190MB08704041C4667B4CE5B9D4038526A@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM/
#regzbot introduced: 8506a8031ebf
#regzbot title: ntfs: $MFTMirr mismatches on an NTFS volume with 64 KiB
clusters
#regzbot fix: ntfs: accept $BadClus:$Bad covering the last partial cluster

#regzbot report:
https://lore.kernel.org/all/CANcvtg1-60ekRS0MgeDHxR2A_WuyP%2BgZBuSg1f-WaMW%2Bw_FcRA@mail.gmail.com/
#regzbot introduced: 833cfd0e4a7b75
#regzbot title: ASoC: qcom: q6asm-dai: speaker produces brief burst of
audio and then becomes silent

#regzbot report:
https://lore.kernel.org/all/12d4f7f1-3954-4403-bba0-6bb45dbcf120@gmail.com/
#regzbot introduced: 7b0cc3085216
#regzbot dup: https://gitlab.freedesktop.org/drm/amd/-/work_items/6343
#regzbot dup:
https://lore.kernel.org/amd-gfx/20261222-boe094d-backlight-v1-1-df358bca0677@proton.me/
#regzbot title: drm/amd/display: brightness control broken on BOE 0x094D
(HP Victus 15-fb0xxx (8A3D))


