Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056640;
	b=qm03qTvE4sFGejSomrVPvlrjpsUzKJUkB1PDtW70X1/i+Oqnt50MPp6FFG7KZBYX+hJg
	 qowfsBM+2YBIFAeZZ1WZiwve80W3PhrdA7psdTNIcaxZlaBWujdQD3YYBELpUZX6CROJF
	 Nrh95ah+earBQRTeSIPHcnWci8/kvo9O4quSG3VRjhFAOGzpnKRP4GJMxzc73iEMNFUFA
	 Z1pBYplGOg4ehHikynmDkPKJs9NtFM+evsbibYJQyiyUqpbCjUaFiRrtK4GIuSnqU7KTq
	 9j5zp2nGf3H+ShaYl6m4wQcSFOed5MW/scaNrAV2Etg3aILE5ZRUdUmsR0pO/zJFC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=U4hmkXO48RjIlE9dIPKjTnS/0p/kICf4zZinPDZK5JA=;
	b=wM6JrLnq/7P2xBq0YWWu6HUUk0iwavvGI3+B4/vkdG6CPG3iorpsJY6iZiKIutevY+bi
	 1BaOkdeeseQ3WqXU2mhamOFhc2OhsKwu6AEWho6BXNSjhYvLEPO3R0uDKnFBLMN8uGI1s
	 GQKgLQW27bWwWWNiVFndTklf9XlXZ2yMoxJb5NQVPmqXhVirm/PH9zMR+XIFPoIoq5p+t
	 HUhimrQlHer5iCF51Ye30RrY6YvrFnsNWccIFTz3D8d9tkVMzI6Qoxxjutofm4ncO4buA
	 fObX0A7OWsgvdkdSniPacbZtR3pvIHaDVphElEr9uBZyb+wIub+n9+P1CsQlz0BfaXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=TXMTkDLF;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D9F606A320
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 16:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D9F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=TXMTkDLF
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jdV6b1xJcz4J87;
	Mon, 30 Nov 2026 17:37:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796056631;
	bh=U4hmkXO48RjIlE9dIPKjTnS/0p/kICf4zZinPDZK5JA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TXMTkDLFVQFoChs3c/pqRj/ox0pGsyJsPLllmH2z/AtypgqJvDs+JXXCtWtw91dwE
	 ukbG2skekLfd5WKi/ln4uWly/b1GfxpjdnS5/OoujEbx0dKrXNBggvnlcyq7/mSA20
	 SPviq0Jml62q7nSubvgjvFdMSXAZ0zwXT4gsZuO9+YzccIe4GZMvpFO6Pdb+rg1EZT
	 4xWDtyc971djcdXeoE2GeeL9MqS2mXivd4h5KYUJSflCD0GTQqxJR9h+oRi1a4K8uk
	 BS/e360NIcH2q8ek724RcRd8bzD+wKONMvxYuc40ZdAzA+jXjtX+NJDZYNNibWvixj
	 f0RBLzuH5O/Bg==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jdV6b1CWtz4HgC;
	Mon, 30 Nov 2026 17:37:11 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jdV6X4ZcRz8vJc;
	Mon, 30 Nov 2026 17:37:08 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id A8AE65F957;
	Mon, 30 Nov 2026 17:36:59 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <6b3731f3-688f-4572-8dff-be69d4e66b54@leemhuis.info>
Date: Mon, 30 Nov 2026 17:36:59 +0100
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
Subject: Re: [EXTERNAL] Re: [PATCH v7] ASoC: tas2783-sdw: add firmware
 download status check
To: "Xu, Baojun" <baojun.xu@ti.com>, Mark Brown <broonie@kernel.org>
Cc: "Ding, Shenghao" <shenghao-ding@ti.com>,
 "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>,
 "antoine@montane.tech" <antoine@montane.tech>,
 "andrey.golovko@gmail.com" <andrey.golovko@gmail.com>,
 Lee Mann <leepaulmann@gmail.com>,
 "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
 "matthew.schwartz@linux.dev" <matthew.schwartz@linux.dev>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <4d940e83-a3cc-4b2c-8f1f-9a4ce67c1f89@leemhuis.info>
 <20261113124358.11823-1-leepaulmann@gmail.com>
 <52ec243f-5d13-4260-86cf-57800e1b887a@leemhuis.info>
 <075d49a5-8595-4fc2-9180-b7e98a4dfefb@sirena.org.uk>
 <8e3ca22e2bbf4cfcb6b807d5f1c3b058@ti.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <8e3ca22e2bbf4cfcb6b807d5f1c3b058@ti.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179605662021.2528522.12686751061637691615@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: A8AE65F957
X-NC-CID: e1nMwUglL2/2SesWInvdmj9+bFZQ7P+sNX3H/VEvHma8qT+V518=

On 11/23/26 16:42, Xu, Baojun wrote:>> From: Mark Brown <broonie@kernel.org>
>> On Mon, Nov 23, 2026 at 12:24:40PM +0100, Thorsten Leemhuis wrote:
>>> On 11/13/26 13:43, Lee Mann wrote:
>>>> On 11/13/26 13:07, Thorsten Leemhuis wrote:
>>
>>>>> But if not: Lee, does a revert of the culprit fix this?
>>>> Yes.
>>
>>> Hmmm. After more than two weeks still no reaction from Baojun Xu so far
>>> afaics, neither here not in the ticket mentioned below. Lore also
>>> doesn't find any other messages from Baojun Xu since early Nov.
>>
>>> Mark, do you know how to bring this to the attention of the right
>>> developers? Or should we just revert the culprit for now?
>>
>> I've got no better way of contacting them than anyone else here; if
>> someone wants to submit a revert explaining the issue...?
>>
> Please accept my apologies for the late response. Unfortunately, the patch
> failed to function correctly on my 4-AMP platform, so I have reverted the
> changes. I am currently looking into the matter and will provide an update
> shortly..
Xu, Baojun: did you submit some update or a revert? A revert really
seems to be needed here, unless there is a simple fix that can be
quickly reviewed.

Or is this change your submitted earlier today supposed to fix this?

ASoC: tas2783-sdw: ensure PM runtime active to fix no sound issue
https://lore.kernel.org/all/20261130000912.492-1-baojun.xu@ti.com/

But it lacks a Fixes tag, so I doesn't look like it.

Ciao, Thorsten

