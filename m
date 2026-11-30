Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058766;
	b=NUpJNntNnni4Gu3THeV0iUkHuIftGJlihNuWJEnGyWLIIwhoJkZplikOemMDTb6ammR8
	 mQ0c0tM9U0/h9OQQfyOhDYe0i2itZtEd8C4JLFO8Fm9L69UoTppX2EGNpK6boDzyMF5wX
	 K9IvMDfRXTQt0fKgcQMKIDcTBr0l6weG9USns5/ti6z8coYdyvbKI1x6WUCgK/0PLGfaJ
	 qTkWybYQ/JWfRKvpTzYBG/a2PTZg4hUNldfImPwdg/LWx1ghR1P9YUMXsl+MqG0W6tI9m
	 WUUgJfFvpmJ9Rn1AvMN3xOqlXENlItSU5QOzoqR4jK2iIKr/JQCk0RQprL1/d4KVjaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=NqPgMtVaXXmvnVOnxmDbmDbxmkXN7WrzrIldwkRLxqg=;
	b=vnzswxrSWg1HbIlJicPT1qgrY3ZDiCvxjX/Hp5YbvpaVCd/L3+pywdd/V3a6SrcBsLDo
	 VJLpLV/pvwRPuvMqGgcQnx9liLvRxFRsaiEV+/tEn9PVgC//goAStyj8gQXvDIl91oUUQ
	 g71pto0FhtTUZGcceZBwX9rEIazpO3Fxa4heCbZ/RFV/u92n0rw0GeDUumqiA2CDc9wRf
	 TtfA9Z90OMzQ94QjfP/DZQlzBzN7MSnlfnmBTvzSMTKpJ+vjy1XjO8BE2qW+HpBm9c1yp
	 Go/Qsf3TNDa1YSV4Pfa3y+tY146hJ3HYSup12O6qIYg9Xh+aK98r6E2jwfxnhAMYh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="lRfI/ubv";
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE483606A325
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE483606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=lRfI/ubv
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jdVpN2Vccz6BSg
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 18:08:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796058492;
	bh=NqPgMtVaXXmvnVOnxmDbmDbxmkXN7WrzrIldwkRLxqg=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=lRfI/ubvNOzzWyOWhf4B2DXXC6CchqrJ//my5ypfdUThwle2KqFgiSBvLdSFl7/rJ
	 7mAV06Zobk8OwHRLgHjU5fj4ZbEo8dDw0fLO/UqKpBSHp/rM9vbxUNc0dM8yxRouIy
	 ejpUd0C9em0qPNc4FHz8A5/ykNRHLOiELT7l+qiBRYBfYCZoFZeQhuZcGoMftKumB5
	 ot/Ki5R9g09uuqPwj43HB/uU2RNAolQhpQ6Jf4PrGto+qlcAZ1FUfMR1KwCXrGT6yP
	 76eZZgAUxRAA5ww42rqJ0zntHlnSHZ5i3E9IzG6Wi7A3dYW2m1S26Paa8rsj7Rr5iC
	 Q+Bc9x2S8VF2g==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jdVpN1kNWz4xqM
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 18:08:12 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jdVpM3X0Yz8tH9
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 18:08:11 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 9670D5FA00
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 18:07:49 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <61e5cc7c-e79c-42af-ac9e-6df31b7216de@leemhuis.info>
Date: Mon, 30 Nov 2026 18:07:49 +0100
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
 <179605846980.2603486.14767674145269794098@mxe9fb.netcup.net>
X-NC-CID: HTmAtduwQJHcqBDLM1495MZm9PVdiyrudXlA7Y1CA3Omi8Rz6Ng=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev/
#regzbot introduced: ef7e7cbb323f
#regzbot title: fuse: data loss when writeback races a write-through
extending write
#regzbot fix: fuse: update i_size before unlocking the EOF folio in
write-through writes

#regzbot report:
https://lore.kernel.org/lkml/20261126031625.166614-1-kaynak.oguzhan0@gmail.com/
#regzbot fix: ntb: ntb_tool: accept hexadecimal addresses in
peer_mw_trans again

#regzbot report:
https://lore.kernel.org/all/CAGyO31tYkSetfYtH3pcziC3=jM6mxVYEsw1BieUxv9G_theY0g@mail.gmail.com/
#regzbot introduced: d201427d0319

#regzbot report: https://bugzilla.kernel.org/show_bug.cgi?id=222345
#regzbot introduced: 3958bf16e2fe1b1c95467e58694102122c951a
#regzbot title: PCI: bridge window sized as plain sum of children loses
NVMe/NIC/GPU behind chipset bridge
#regzbot dup:
https://lore.kernel.org/all/CABhMZUW75FuU4cYQ8qeWYv-An2_gi+gysb2UwRaSrEkMrzrtNQ@mail.gmail.com/
#regzbot fix: PCI: Fix composite resource sizing

#regzbot report:
https://lore.kernel.org/all/CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com/
#regzbot introduced: v7.3.3..v7.3.4
#regzbot title: Creative Sound Blaster X3 (041e:3264) fails USB audio probe

#regzbot report:
https://lore.kernel.org/lkml/HYhMd0Klo0XE_yiVY7XmsgyKKFDwKHfKRy22KrycLcYd0V_ykA4xdbBMJXkA07YX3os6qK-NhMIVi6ITo-CkNIIF0e-GcI0UwwZmdDhAJ0I=@protonmail.com/
#regzbot introduced: c376a3456d8b
#regzbot dup:
https://lore.kernel.org/all/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de/
