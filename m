Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414010;
	b=4RZ5kMjUzfMgEq6QeE10k00+rD0qV+gKyfGHaf38tEpmQE0U4tDOpI8zrp7Qu+lhPeFa
	 lqsoYc2u+05nGA1KdvIoDvvrX5OFWWfui7sjV7195CYcVPdlpFxmBoielSLfmCFAXlafJ
	 nAPgr7d+22Vk/Uf8c+sHgdiEALpNcwCWbW7NedOpPJFiWDeaeHvfzfguqztv8WpY1upsx
	 qHjBzFhsHZuR6p/xCCMexY6QPnHPI4tuOLvJLrroBn9TCpwfkjQVgZBsP7KdpvkCSGJvU
	 3TklBVzgKVEqojVaqJQoAzzOh0fQvUzTfR5aBtXDEz/3sWhVOUuT/RUMBzImw+LyqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414010;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=/+L0Bpe4ykQj3YFAcHiSe4UKZ1mAgXqlcGLT5m5vpZM=;
	b=NEESFeywmE2yVzxF64n9MgbBj9Of8rRXuWZasnSNxRshQgjdiCMUheltfbRVWCWAc+XR
	 KQAJKSIviFHMcxQX6o4SFhPCtlnvJ9LU6j8OzqnAbdil0v8Yrbn+C5Jq45FWRa/lPxVUL
	 X39jJsued6S5pnrdbC7pdl1zAqIIy3jInrY86bycNR2BrI6/e1k5FaYv3rF/pDfxKMMF6
	 sI3mEWzQkBJizDpGaMIbfBxvhcA1Ys3A6brKKeMojbURlI3JrUlbdR5u8UBnvIZwMDr3G
	 YoaKV0JYwyoDHSv+0866nPOHQ6aAYzVsg9YPyu7pjen/LzyAP62Bm6q80rzbtWaqA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=khFElHCw;
	arc=none smtp.remote-ip=188.68.63.98
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDA1606A321
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 09:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDA1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=khFElHCw
Received: from mors-relay-2501.netcup.net (localhost [127.0.0.1])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4jq85n6wBfz6GP7
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 10:39:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797413998;
	bh=/+L0Bpe4ykQj3YFAcHiSe4UKZ1mAgXqlcGLT5m5vpZM=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=khFElHCwo9CB+Utuq2dw/7M9Pmar95B3fZ7w+8TeG8q58tglZYfhvd8bhasCy+QYX
	 tclwy0wGOJDXN0MNBNiLyfMx7S702esmBJP52nyCYeYR5DcoAzCPfy0wex4apj9h9/
	 aNLM27dca3hsrV3RNLhUpyKKfVNZbFeH5l/PjQOD6gPiFeMxGYmraVkIGMrCvR09eB
	 5DcJqu1XwQ+JxiKP3BU0Am5krkQYjyDTAcfKe3aMYOa8boPVSYW2nTmca01HPe6OUJ
	 yhStivLWAL1FRIfeC0Nlkg+nPKTH6x+zdG71bwCXX7/d5+MUtDsoTk7yGOhZFQcl6L
	 noHiZH+RL8jlw==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4jq85n67lfz4xgW
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 10:39:57 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jq85n4J5wz8sZN
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 10:39:57 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id C06A25F8B0
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 10:39:52 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <ba66a10e-15a9-46c6-8e1c-c1aae229e3fb@leemhuis.info>
Date: Wed, 16 Dec 2026 10:39:52 +0100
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
 <179741399296.3238777.14832432290728841502@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: C06A25F8B0
X-NC-CID: SdEmP8nSRAhTt0X+1frUCPNbviNO52V2drB7QgVXQggbc7auGF0=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.


#regzbot report:
https://lore.kernel.org/all/PATP264MB7258ECB1A600CBA7FF91DB2C995F2@PATP264MB7258.FRAP264.PROD.OUTLOOK.COM/
#regzbot introduced: cf50a1178dfc20
#regzbot fix: Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"

#regzbot report:
https://lore.kernel.org/stable/CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com/
#regzbot fix: bpf: Make perf_event_read_output accessible in all program
types.

#regzbot report:
https://lore.kernel.org/linux-pci/EvauPvQ5lRqAnv_ed9teaugf8qroQ-vPVjVGmcBcpi4CPF0VG12I9cLcUghdkm-ZNbbVRtwrcsCz_78biIIcaIO9DxwWdklFvI1xtmb92mY=@prophecytech.org/
#regzbot introduced: ff8a969f7dc8e7

#regzbot report:
https://lore.kernel.org/all/fspGJefcb1lIGeuOswT1bKIsloYOL0r-wtq3O1oIGggfjtvuhW1J-9EYjkxRWmU12W-BgDRKYNTyGoTZNHpPu0DFb0GaCLuYmaVMaUFey6o=@proton.me/
#regzbot introduced: 72780f79646849
#regzbot fix: PCI: Restore the device allowlist for lifting the 2.5GT/s
speed clamp


