Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934897;
	b=jMvp8mRSrS0+JVF6sDGtRP1j5jXKr0/Gtpr7/RZlxRmrN/ODa2FoKM2UR0W0d78PGuk9
	 /vzak9q4HD0fbWs1Cu871VnEBHe2hX3+eqxkmCikFkBKmpA0WPRj8izYwfE7cOrTfXcM1
	 1MnG7kdTHH6pKdLZ72M83QJ891NsYkOAdhOh2xIUxx+VVl1bm5EmsK9UQ1GywWgmrQrEV
	 +FZvWi/2zg/+WMWMCOqSVJrvqhqmm5YKI8kIvIgYtl+lbJfgDXdHu+Lo6QkpRqzYn9Zc9
	 Dl9E/+7J67SeAnGigMEOR7geT6UCkhieWN/F9Y5Ndg9dn3j6/bwRfXjbq2/HiPD+hgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Rspamd-Server:X-NC-CID;
	bh=ETrYuWGPz+1lop9x704MezuuS7Qe4XRBmtF1cZDVqLA=;
	b=4bHpXMdrP14uYXkOSzKqCuuiNr8Xnz0NPr3JGgI3vqXZegj/5nPRZ2gO6sEnrkDTRuGx
	 Ani3oeUb6MVa3HECcZiVsGy5pBFW1UaQ4A5NhfEYpXZW4Nag988eiJLYJ2PuktKva3jPi
	 TbDQBsT8R8QKshBEJMF5V1gJuLGt6NjJks3AQklleVc6IxjKdNPoEm/o50HlqHzGtOPae
	 qFKLeXq/nV6Mbq47KX8uRMzvPRYsZEo+D1SM2MJ64n7L5N8HlL8YXY9Kp0BkBoX672XCe
	 kanSo4QY99+8DDPc1pNeHClf9pLQ+mQQtKE8yzC3puBOGkftYry/nVm6A81ty/3oluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="h/laVVfk";
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBAE606A338
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 10:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBAE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=h/laVVfk
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jtrkz5dkQz4FRb
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 11:21:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797934891;
	bh=ETrYuWGPz+1lop9x704MezuuS7Qe4XRBmtF1cZDVqLA=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=h/laVVfkpfHPfdb0u3r4HYPRjykRCNB1VMs76M1bVNv0xzVcrErw7dz2PETPfQIOh
	 4KEtOvB+AtJ122axnx8nUobTiRI0LBKd2l4+FZmo3wkG3ZzUcObqRsG3uvbGa3KwEE
	 fybJcG72YxJFGj1Ft9MtPIzqtSLBA+HQ+LptVkfJod5Wrk3KjAN+cs293cSRI5fq6P
	 wUqJOB3HZcp/oa9/t0Hw14gpGIrcBZQ0j6h90jgIUd5Rb7BbuX4/evY6FFqb/1t4kR
	 1ocRvVYxU6IWnKOrFcAfrHPP/QMmviSH5xvHWXMgtkTYOS2fmxm65hOR3E+qGrlRyK
	 SEznbHeseTbQA==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jtrkz4wG5z4FDX
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 11:21:31 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jtrl23bQkz8svX
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 11:21:34 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 7E2FA5F9E6
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 11:21:29 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <2fcb0d18-07f4-4b82-94c5-703729cd257e@leemhuis.info>
Date: Tue, 22 Dec 2026 11:21:28 +0100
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
X-PPP-Message-ID: <179793488973.2502690.6635067086335735730@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: 7E2FA5F9E6
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd-worker-8402
X-NC-CID: NUE3kIasKUesb6HDHJ6s6KVIk+4dRKwEMhZY+Kpe76Fb21FLfZo=



On 09.03.24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
#regzbot introduced: 47ef3ef843c0
#regzbot title: KVM: VMX: guest can make one vCPU's `KVM_RUN` spin
without returning to userspace

#regzbot report:
https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/
#regzbot duo: https://lore.kernel.org/all/aylWeshoVHjM_LYY@listout.xyz/

#regzbot report:
https://lore.kernel.org/all/CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com/
#regzbot title: Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010)
misses short taps over RMI4/SMBus

#regzbot report:
https://lore.kernel.org/all/20261219075052.3490810-1-dario.binacchi@amarulasolutions.com/
#regzbot introduced: ba345b77fae7
#regzbot title: cpuidle: psci: boot stall/hang on i.MX8MP
#regzbot fix: arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM
nodes

#regzbot report:
https://lore.kernel.org/lkml/20261216102159.1434-1-kazuruuni@gmail.com/
#regzbot title: kho: mismatch between different kernel versions

