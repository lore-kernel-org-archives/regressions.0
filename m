Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335153;
	b=yGZl56FNOz4WEwLqKFGG5QgPswZRahX7zqGtOyuk+gvIHdmo8RR8NR5C1ADHDIobs3uO
	 EoWwigLGO91IY2mpbAb+0Ztpd16bEjkZqOeHH5fdhOCKowAVTEZWBom4hcHeyr++BZNSt
	 pmaz8R4dH6MpT5bKcAvHL7GxcCJiA+SPRfEaCIrVe1pH1ehnZJlc/SPWvaL9KLaWTlC8h
	 OTYsjSaQ06ufhVgWjOjhNLxHhHQx4dlI0WsmxGD/xPi2xlBzPwKOvajOYh3IS/Rd9o7v6
	 jHtkSfa3N9guC26OyjUIwsA5tsM7Gme9WoBTxrmQGoszyVrNlNPvieC10kTu2tU5aVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=d3ZxYxMCac5RD4uj+K+BV079O+IvGOC+7OA6Q6rE3cw=;
	b=TxLyTjJCSPMkj6wPERafmMMweysFutVhG43oCBEDkmJCi7TEZtvL/9IPC2UyM/X5dgFv
	 ICPBYgQeyOLEjWEFOp2dJKQowvPlzgei71aqAu5dQFQHbHqVHluJwR74GgeaVSODGaS/5
	 0+HEBjCvoU4hlfM92n0oyRr6hY903tF3HkayHt7RtImwEwj7qOPE9xzadGicVbIIch7Nh
	 QnIni+cV4sRzT8+EM7kUfqZ45e5Z+Qi8b8OzsyI0HKkLbXdcxtBLqo+eD4A8BUFKGdRkl
	 vQ5n+tXx296+Rp8NltaKE/Gms7FbdrftbHp8bX0CkOSOzOBdq5tUowJoKDb8Oe0FQPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=fK3MyKHl;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AA7606A327
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 11:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AA7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=fK3MyKHl
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jpZwj3V6wz4169
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 12:45:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797335109;
	bh=d3ZxYxMCac5RD4uj+K+BV079O+IvGOC+7OA6Q6rE3cw=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=fK3MyKHl2H/LaObCMO52vF1ojLvb3nnN7hxiSaTWAk7wqedLx0ZSWdowrQOXlgP0o
	 VE9ANgV+knkzISqG2VZhMa8j4WoNG7pILVjt4s82GrMS5l0B3dDno6h+6hMclR1QtQ
	 oDp2i1CCt2kG1f+vTzBcmyrJsx2yazUWJj7Zcw6lQusKs5BWj0uKmZoXthxc1K8wfd
	 wavH+IurqYyG3OJR9dOrxXtQtH3DmKXlg1kCtdXe4w7iSqRtk7rWgGgrGBj6RAo1xQ
	 bNCvRO2nuqc0I8ukN60+b8JKICgwA0iCAvr1rUtwfe/l6RsgJeCan0Uo2jvkxgm2vD
	 Quoqr4+7im5/w==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jpZwj2k7bz40tn
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 12:45:09 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jpZwj0lqlz8sZd
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 12:45:09 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id F3B7E5FC8A
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 12:45:03 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <d327f48f-3a0b-42b3-a93e-dc8cafed90a6@leemhuis.info>
Date: Tue, 15 Dec 2026 12:45:03 +0100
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
 <179733510420.3111970.12075314550375724087@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: F3B7E5FC8A
X-NC-CID: zpTQrgduEqisC0vheTLZpHbh8WHml3s3WY7ZJtWmPsUtr+FNKdY=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179728554363.219005.15128756412677337195@kernelci.org/
#regzbot introduced: b3e9c396d0ac

#regzbot report:
https://lore.kernel.org/all/PATP264MB7258ECB1A600CBA7FF91DB2C995F2@PATP264MB7258.FRAP264.PROD.OUTLOOK.COM/
#regzbot introduced: 7cf071a0dadd0f
#regzbot fix: Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"

#regzbot report:
https://lore.kernel.org/all/b6c27681-f4c5-491a-82c0-7475e256f881@ti.com/
#regzbot fix: ARM: mm: update fixmap PMD in LPAE physical address switch
code
