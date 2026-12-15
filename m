Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333547;
	b=XN9+fUDp+osTIN85dEuZojsCDKewbv6xNcStpAIo2Ucp7x1F9qAAUe2b3EXB6sPrd16R
	 Oy8MJwXqLsZxH8hdDcXC6NBTU47fL6HgdzVoC7xdcnEJ7G0vvftO6U6Q4DXOaxO5IMYx2
	 tJGV/CvGJ7KkE+VCA7cGeZxK+u2gQFXeXj4fKQ9m5QEswBBOCc/ZiAFkPi1xDEQJcHL4P
	 xY5WQ6NFnQ6HrSr8qewITD2r5UMiusmZzFpajTHcPZkzlldva6DNUjp/pBhU63T1BrRCe
	 iGdfaP+mxu8jo18ShnzjgZG7ND2sK1IpetM07UortNSs23EuABvinKccHmn/zXBMzuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=ajWl8fHLv9HMiRD0+m2smoeLVxkvt+mCCchxdaC0XSA=;
	b=NLmLVz3omGU1g3vNb/DU4GKUi4hzx1xMwayjQID+1mOFIGGCALAiprnqEVHxxVcVQOHF
	 qWKCwRliRKsmgi5sRz5Jb0hTbETwjyp3igb9ts3ItGEticuvpwd+vdniIWJ9hdabaBpVI
	 3IeGD/dbYuS/r12XsiQBU/crgLBV19IfF85NGTvayOYo/W7TqM++Q6h4vGhZwRpI3vNhh
	 qfsVJg+v/b8zC2DM4L/G7asqz8VPAUXg0EjoHNO/oez2nOITMcs34dZQ+A4yRrs4pMlKU
	 +EJbt2uqifcm9j8wzM6OfCOE4gjeQjoZbnqpCkhbXomm3RQ5Tl4j32QPmXFlNAudO6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=XgDroSY+;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424E3606A31D
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 11:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=XgDroSY+
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jpZLT6YMmz9Sxl;
	Tue, 15 Dec 2026 12:18:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797333537;
	bh=6gciYMmuRJ9kO/j40EqPMjIAHvE710+AuAWXkvpUvQk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XgDroSY+riSYLV0L0PLmN/ITw0RGNAi+G6Opzde5qrmlXaFuVRkNLH7RolW3xTHxw
	 +Vh6OXrae8Qv6Cu1usabZC537a64uGmN3rZ6W+KP7pTfA80SDIyTmQuIISdsD+8WGu
	 iz4M6MdsE/P3hH3szCk33kyNJEef4S3A4rIcfECud+Q/KvywvJ4jseOvT1m4Hp/LmK
	 gNquG8ILfzQsXurqUaWrisRtqJXcHPRWg2neHFTR7cDP9dx6yJAwWwcf1KB0eP06Jh
	 SizDAC+TS8EN6GiAw33OpzwsG3B9giEdCQZhR8+ukxs5HRzHWLQgpUrOY1t6w3zOcd
	 CohXKt9uxSKyw==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jpZLT5qW6z805T;
	Tue, 15 Dec 2026 12:18:57 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jpZLS6yDXz8vLf;
	Tue, 15 Dec 2026 12:18:56 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 2C9F85FC7C;
	Tue, 15 Dec 2026 12:18:48 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <1b984b64-bb63-4c94-8f25-1975d315196a@leemhuis.info>
Date: Tue, 15 Dec 2026 12:18:46 +0100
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
Subject: Re: Regression: USB audio crackling on DAC SMSL DO400 (snd-usb-audio)
 introduced in 6.18.66
To: lmxty <lmxty@posteo.net>, regressions@lists.linux.dev
Cc: alsa-devel@alsa-project.org
References: <e9af2fe0-1266-4afd-9736-ee4ee3204c0e@aerion>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <e9af2fe0-1266-4afd-9736-ee4ee3204c0e@aerion>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179733352849.3062747.16373562538509676375@mxe9fb.netcup.net>
X-NC-CID: 6DIAXrZWFzc+EzKA2qV2q1xI9qLoQUp/hSPkEYURmHYevmV0KPA=

On 12/4/26 21:52, lmxty wrote:

> I am reporting a regression in USB audio playback with my SMSL DO400 DAC.
> Good kernel: 6.18.65 Bad kernel: 6.18.66 (and later, including current 7.x)

Please be more specific what "including current 7.x" means. The
important thing to know would also be: is 7.4-rc7 affected?

And the lack of replies indicates that nobody has an idea what's wrong,
so I guess you have to run a git bisection to indetify the change that
broke things (or start by checking if a revert of the code you suspect
helps).

Ciao, Thorsten

> Hardware: DAC: SMSL DO400 (USB Audio Class, XMOS-based)
> Appears in ALSA/PipeWire as: alsa_output.usb-SMSL_SMSL_USB_AUDIO-00.analog-stereo
> Connected via USB
> 
> Symptoms:
> Audible crackling during normal playback on the SMSL DO400.
> The problem appeared starting with kernel 6.18.66.
> No errors or warnings in dmesg, journalctl, or pw-top.
> Recording the monitor of the playback sink produces a clean file:
> pw-record -P stream.capture.sink=true --target alsa_output.usb-SMSL_SMSL_USB_AUDIO-00.analog-stereo test.wav
> Playing the recorded file back has no crackling. This indicates the digital stream leaving PipeWire/ALSA is clean and the issue occurs in the real-time USB isochronous / feedback path.
> 
> Additional notes:
> Suspected related change in 6.18.66: ALSA: usb-audio: Drop capture packets with bogus actual_length (and possibly other recent implicit-feedback / packet handling changes). Many XMOS DACs rely on a feedback endpoint even for playback.
> I am happy to provide more details (lsusb -v, /proc/asound/card*/stream*, pure ALSA test results, different sample rates, etc.) or test patches.
> Thank you.
> Best regards,

