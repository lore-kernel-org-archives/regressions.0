Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128150;
	b=Y7JteRDe6n3c+z9xBJIwXIZW3xPcX42vf4uW2yss9uHdfNzn6AJUFvksklElWXSCvrPL
	 wVKqTWecwVgMCJWnDnA/nE6UFIL38WClSHdNphD89u8joHtEVYm7HpZZU2MgmHrK3rAPO
	 AQqQm+WJCpEMYiCQwfp6biS5r9bjJFiZ0io8cFm3t5pcOCyT7+g5a3v9QtdWkmQnROXmh
	 aHKVoSmyFk0pgrQtZDSt/VegeBZQdXGM3w6ltV4If8wCUxO1KxScr6+mNxqrBPmngm+pL
	 kUvUM50vxgpQSJeJyVZPba2wUkNqxnb8zFad6Qi28RjT4jmc95fA+4UI1ka2e+be2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=3YQIhQbFlXgenFaXfV0oppb3/FKXWMVI/s6HS8NTvZI=;
	b=EwhcenC+o4aA6G5pSkGrzZlUqPI/pAeO/1wCC5csE2IhCBMiVSVCcJUGLXAN2KHDS6a/
	 OHTp0pN4sYAv5KABoM2ybOYsqPbxGm0xHedktVVOhMKhRWzGSSIXJnsxQ1HD3DwDKl27N
	 +DfeOJD/PAl+BAMQtklCDt1vocebhvn56hWVfR3BRaSRnXngK+wXR5BOY3NShlcREfgag
	 2eomX0t2b4X+WckkCi1qETFvtzw/rWUcXbCrczanVw5v8i3HGZNWVhAA2GNjvLG6DtkTg
	 R710bP7sCmbcWcF0gldREwLTqErKQ+ewMdCJZhpYSJeybjfw1sjtWulhyICqe6kDwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=FjpKFy91;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92019606A31A
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 12:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92019606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=FjpKFy91
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jf0Yn6cR0z8Khy
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 13:29:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796128141;
	bh=3YQIhQbFlXgenFaXfV0oppb3/FKXWMVI/s6HS8NTvZI=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=FjpKFy91Lzedb7b0+Qf+Sv5nSNGqNRGHPbnFJr/VQEFBYE/Qp7/jn/jjbXvswmx9L
	 Q10X6+ob1BGpmGNdimoGR2bAg7zqFIBRPfWxiAnsPEp524aWG3a/0AkYE9tR9XQ7Fz
	 hrTtHEiwomjuTFmB1abCEUCEtrmBN2cJeA41X4hM8tzfUr/4ZLwnGK9nZRzzXdyAoj
	 +R1BRK2OlwQNDdjVn47Eyz2DFXoeZj2tdBHm9FZ+EzHe8skdyu2ly2eyXrzIgKKAW6
	 h4ujsDnvug5osljIT35oPyb0+S99fIp7jv+b+eCPxePb+ub3drE6QN1BoqWgKPC946
	 Q7LbGQNJBtjiQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jf0Yn5wxRz4yLd
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 13:29:01 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jf0Yn4MMXz8svf
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 13:29:01 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 915A15F792
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 13:28:50 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <a746d326-9b4d-48d8-b6f1-8ff27f3ce1d5@leemhuis.info>
Date: Tue, 1 Dec 2026 13:28:46 +0100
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
X-PPP-Message-ID: <179612813079.576071.15788045813473326647@mxe9fb.netcup.net>
X-NC-CID: 9J5NwqYkRstlqpwgTl4In5FJC4cmEPaI7tpKVF0JYox7+lT2jqg=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/1630927346.1412133.1796065950539@mail.yahoo.com/
#regzbot introduced: 7e749a7972829a
#regzbot title: hid-steelseries-arctis: Arctis 7 floods "input irq
status -75" and drops off USB
#regzbot dup: https://bugzilla.kernel.org/show_bug.cgi?id=222298
#regzbot dup:
https://lore.kernel.org/linux-input/CAKW8xf_AE4do5yBnHsfnPiXVAkJifPB4=Gt6Q4T0ZmddUN0Sqw@mail.gmail.com/
#regzbot monitor:
https://lore.kernel.org/linux-input/20261121121129.2a1d3013.michal.pecio@gmail.com/

#regzbot report:
https://lore.kernel.org/linux-wireless/0A58E3B7800E469B%2B179421939016.46230.883154851683340495@guwolf.com/
#regzbot fix 685dc94d51ca427c0ae

#regzbot report:
https://lore.kernel.org/lkml/CAAk_qkgY_To5dwBgua8NBpUv7YWB6g1w5b2g6%2BBzQ5=mqgq6dA@mail.gmail.com/
#regzbot fix: ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th

#regzbot report:
https://lore.kernel.org/lkml/TY4PR01MB14006C85EBAAA186836A6E05CA67A2@TY4PR01MB14006.jpnprd01.prod.outlook.com/
#regzbot fix: fs: don't reset userspace_init_fs when PID 1 stops sharing it

#regzbot report:
https://lore.kernel.org/stable/CANd6TdKdRftWyo5Cg_85-fBVGW3oHAntEY-DdCpQCDSyRpOprw@mail.gmail.com/
#regzbot fix: ALSA: ua101: clamp playback packet sizes instead of
rejecting UA-1000
