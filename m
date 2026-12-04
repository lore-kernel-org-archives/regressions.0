Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377294;
	b=F6T+ikn+s8ZCzzw8EcR6uPi131HwFXdYMKvAiFd2tKLyQownpvmXAb0ifGtegrkONjWT
	 ufqqzJGV+HrgrcRC9tCHJiVL2fZ3lyWQhq1gT5njfkZU3MmrmeLF+Vg4dHvxqp03B2p29
	 cYEPPmayq2lATBXlEFUOVchg6l4JYyA/JO+Oc8mjaAH7An81r5vKfyviJMfIN6+GIWdQU
	 a8QTR6NeqLmGQgCMYXbawuT8cRCML/60dxyGYRKHPYGl1ps+clklmVEtTEAOMy8EMvtHH
	 NH1rSC3+FDfGV2YN0fY/qL5p2dGWIqncJOl392bocKrxR+0xQ0TqZbgE6dWXoksEpQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=im++n6XUsj9xBISxDqxn1RWn1ftLe0hWfBf3KkrYq1I=;
	b=nCoS44MGCUhYrpR0Py897sM+grgxQQqBgeRK79C4q9oulC8TaAvzFRpbhUSqRCie1SJE
	 f3jSYAT7kwjjfkSbbDujyAZWQabzxg7qQc2FSViidwOaPHKbU1tWyZCA4GtIWn5C/Tvtf
	 SVmv3KNv2ab/DPBTElUQyk6ifNuh0JpmjN/Zl+tD3FWt1cmEUANZYs9BJS8PTFIf/Mxlm
	 iXU/FfytAJqDlAh42POnD1pJVGNXp6WBMwU9iWiYk8mjsWzIRJQkoFmBUQ9FGFzRo0Bq7
	 hD13gwwf6KdTesjFawMOWRRRrrBUFmtQPo3mVeWm6yaNweWNSEKVfuvMs4cbFUSalqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=JixchCkN;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52745606A335
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 09:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52745606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=JixchCkN
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jgmhC0x1xz4Chd
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 10:40:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796377243;
	bh=im++n6XUsj9xBISxDqxn1RWn1ftLe0hWfBf3KkrYq1I=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=JixchCkNYjkLY1E8uVAVzR5KlFpscEk91aMMWO2t+4Gn9x7wcT/bw6l4xuqVusbqz
	 rOJ7DpDTvbjK07bLXYa4A38WlmXLhw9cSHPPsqvPQF86YtAiukqXCCfuE6K03JaJVB
	 DPiC7o19/vuljFkMABchIixLF/JYlxiBspoDXTAVLbDpS1hxpEFtj+xid2nfnikDWt
	 jajRt/SzYNyFBLKzhZldBjqwOYGCpLO2xSYeqvkVH2+/YymtDEW2+sl6x5og9GG5Va
	 yhqRbN420eQ9+L4u9nkYC5jV3FGQdMANXJaJil+yYgy7+ZPz8wPpI4KtcY42zH5yyo
	 bpdUd8/clufkg==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jgmhC0DSqz4Ccc
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 10:40:43 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jgmhB5Y5vz8svJ
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 10:40:42 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 6FC135FA31
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 10:40:33 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <2d76659b-8b5b-4835-85bb-c67ac1af2f11@leemhuis.info>
Date: Fri, 4 Dec 2026 10:40:32 +0100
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
 <179637723362.1078291.12245710502883668688@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 6FC135FA31
X-NC-CID: VEBJcUjw6/5/nbiYBqzNoIJksZuCL0DCziOGnnXVQauR7VJulwE=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report: https://lore.kernel.org/all/874icvjqzl.fsf@netris.org/
#regzbot introduced: 4c20b872f666
#regzbot title: ACPI: scan: USB devices are no longer recognized on
Thinkpad X230

#regzbot report:
https://lore.kernel.org/all/EvauPvQ5lRqAnv_ed9teaugf8qroQ-vPVjVGmcBcpi4CPF0VG12I9cLcUghdkm-ZNbbVRtwrcsCz_78biIIcaIO9DxwWdklFvI1xtmb92mY%3D@prophecytech.org/
#regzbot introduced: 6ef8cc5c344173

#regzbot report:
https://lore.kernel.org/all/20261201180905.2170289-1-jbaron@akamai.com/
#regzbot introduced: daeffb841bb966


