Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252225;
	b=q5YrxfWRMcM2vI3T7CjIrU63fKTEBWC9irzP/z2BLptg1vLBxR//u/fYp8laL+Ympmg2
	 xDpjUe9mSPi5xmW5SdDHOujnHwv4etCJcZm/udRIaqTggzqHcbV75csgWcYWo/Fj59DqA
	 X8eHVkXnK3T3gSpsC9CMpPkc0ceQ4j+BVZjwMMiShqsQlr7PIFBNHwoNU6HAR/YIEB1+l
	 JoqIPoajt86WQ94C9dtO8O3tzmyj8kvFEYT33FlYxJhk2sqEB0nsz6qcJkS5aNJlllRYM
	 2bt3yS1Cr/fBHpjHerGoZq0b3x9Zd3VLPzilrL7jFImdqe2QcaK97sod2sWPoMvyvIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=L/3nYW7n2t0t6NwZZymu36EfNJ1VHlaypLbEPEeTFMw=;
	b=bD/vk0sZBUsFX1FyLdK5YmdPnh7wr5B+jFATuwyr/OcQ8F7fRm/ebnkEEyLQqStFaIki
	 Au8H3NpVoAjErbPG1zg6nHr3UdJ3TxOeU+4PrzGRYm0J9Hgs2THGxQk+NiuW8JCMMJtqJ
	 sL8k4ZszrULxrnVkgPk4MEz1UY4HYd8hsSzPtCsBJt8UKDH+/dFwODwANRSv1UqiMLkhT
	 pi7dtctyr3Ik2Tj/RJbsn5SPBeNC4B7VGy8r9LOAQfZFhvJpKvZD9jlcxVU3mWr7C8haU
	 ZZsgAvv6tW56py5N9PvslJnqzUPPjaQV496cE+Po7sO5z7VuJ7ja0QQUP9kziULzqOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Hsvo0gBN;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B79606A31D
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 12:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Hsvo0gBN
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jp0GZ3H3Kz4FQ6
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 13:43:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797252214;
	bh=L/3nYW7n2t0t6NwZZymu36EfNJ1VHlaypLbEPEeTFMw=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=Hsvo0gBNC5Tj7Zkr17Z/5ScsSsexIiTKlZ1GKJJ/L6OdwdWQA/JsofQB+7DjbkHR6
	 nY9Sdiz2ix76Xkb1mEZNe0kvu3uWo5rVULFTD9imI7lxgMYTEvR7nsHcsux+aoRSop
	 HY8BscyrHcjSgtmmn7KM5UrwIR1Jlwf3Tps6QGcYpYvBrfQ1R9t89Op/VUQAUwNrtF
	 Vsln3IW2+eJTFTaucObJH4KNByl+oYK9tHzHadc77GeEz1DnQ8vCqB7LKgstK+txCT
	 UxvooptQpB0J2HGzx5a+1R8XgLr0zKM7P3/PXst0SticCDJFdIhJ5thSe8E73XwNKZ
	 vRb0U4yzmDtBw==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jp0GN144rz4H6f
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 13:43:24 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jp0GQ3P8Rz8sb3
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 13:43:26 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id CAE0A5F987
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 13:43:21 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <583dba51-4887-4de5-8f95-c8072b5f9bb4@leemhuis.info>
Date: Mon, 14 Dec 2026 13:43:19 +0100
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
X-PPP-Message-ID: 
 <179725220200.2969499.17923873558065213006@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: CAE0A5F987
X-NC-CID: zi23VHhUmkzgtqce9kxUwpa35GApGAHkRH6ldsyCUbhGI7ZQTBI=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/20261212224021.55341-1-shaokaixin2002@126.com/
#regzbot introduced: 108704eecab9
#regzbot title: ALSA: hda/realtek: headphone hiss on ThinkPad X1 Carbon
Gen 6
#regzbot fix: ALSA: hda/realtek: Fix headphone hiss on ThinkPad X1
Carbon Gen 6

#regzbot report:
https://lore.kernel.org/regressions/065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com/
#regzbot monitor:
https://lore.kernel.org/all/tnhAWs22ThCmsReNhJjwWw@sntech.de/
#regzbot fix: mfd: rk8xx: Move the poweroff handler before efi_power_off

#regzbot report:
https://lore.kernel.org/all/CALe-fqjXwDwDmP4aq2WU3wktyOup4bCrj=hiZqDnV9OdmWnddQ@mail.gmail.com/#t
#regzbot fix: wifi: mac80211: clear the chanreq when the interface type
changes
