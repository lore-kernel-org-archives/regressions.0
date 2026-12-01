Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123513;
	b=Yh1PDBAQsHR2QMmrBQ8BiZdzirS5szQeGroFb/4IJWs7GQfDuai1OA3wq8DG5kd4CbEu
	 X/ByxlbUM6RR+Hh302XnBAfXqoHaDi0K05OzcgAaF768kwvokRK7I44pAx8HtU6RUKzkL
	 Wx3erAtmJh8u0K+B8LGT5e3faJwrTwCTLsUKMEt+lJxhFRiCL+kiY1RDtamgp+BOjDM40
	 yCfQMFrAgkfVAuI4ODCp/3LJKaJKiGncu0PIcNBQyKVI8fqcA+EI0n+qg/8/1VSeuAlpq
	 gVDENLF/hVE2PYZG+JGLosNDuu4KZLzsMWZw/CZ6YcMPl/UmibQki6eDtVE9SG9ELxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=KLPw3zyOvc5fx4FJfU/lloxAFE/T0CcRZML0z6ALfRc=;
	b=y3LJX/Dx40CybwwS9jp1m1OHvS5UyjX+0KWy1G4xc0zO8ymDZaIpl1oQ2v9ZW7lTW2+j
	 FCwBfmvUqOm870SnLo45P0dfz75NRD3UrSsrNYbJBg2AoZfP3IwSAXHxFKQy8o0SR4RJA
	 C9fC5UOcIUKY9WjuntdIqTBCITaZgyXnfykDPnL7fSIuG0lUNKTknvrRwY7nV56FJU4fw
	 /uBIK8QARs7O4qASz6MwEvZQpHBarlr+vcQ/OIjlsVh5xm++6cFoJY+DPNrf9HANS5bI3
	 6tOQtHbh2KeT8wtfXTfn8cIMrub7EG4x4A6DoZXXgZ+HWJnTVHlWKpp5SHkXGsKERBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=L3YbvA1w;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E796606A31A
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 11:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E796606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=L3YbvA1w
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jdyrV298Rz49Kv;
	Tue,  1 Dec 2026 12:11:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796123498;
	bh=gKpM+lk4FRvgG15LnigoYyISFgFucZJPo0c8qR/IOzM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L3YbvA1wQCzh+I3yYOSumifzrXaxItiaG/gK+ADFbvFMSDFUSAJGBP7+yr9oiENWT
	 7ltumRm3/iRz7kpwM51Z22ZCPITd0W4HiLZjSL5a2VlnBLlFou/4tUQWGQFEqCUhFt
	 6RjEyhmlpNRQVpgVdpsnd2AtP8mw81kXqTayey64Zf3R4/bU7WaKZ7H9aK1qtHy2E8
	 mtP/p8R3M7HtzNgOf7rWI6bgaLUzduYI779u3VDzZGYJ7OuTmpmfED+MzHwe4l0QM/
	 hbaRAjJW64hCiU9ZQ9h0XW9trahU8QSFMhOkvUfxnFALMSaf1pax25uyPNNGA54lkb
	 NzJTa3nvPYHnw==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jdyrV1R6Gz43KS;
	Tue,  1 Dec 2026 12:11:38 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jdyrS0Qd4z8v4Z;
	Tue,  1 Dec 2026 12:11:36 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 6734E5FA43;
	Tue,  1 Dec 2026 12:11:27 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <ff4ee037-699f-4397-a9bc-d7db84143d62@leemhuis.info>
Date: Tue, 1 Dec 2026 12:11:25 +0100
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
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
To: Takashi Iwai <tiwai@suse.de>, Flavio Giacchetti <flv.giacchetti@gmail.com>
Cc: michal.pecio@gmail.com, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org, regressions@lists.linux.dev, oneukum@suse.com,
 tiwai@suse.com, perex@perex.cz
References: 
 <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
 <20261125203211.76029bf0.michal.pecio@gmail.com>
 <CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
 <20261128064331.7324a947.michal.pecio@gmail.com>
 <CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
 <87mrqpz4bu.wl-tiwai@suse.de>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <87mrqpz4bu.wl-tiwai@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179612348785.425345.5752844431557606732@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 6734E5FA43
X-NC-CID: ST7lNNjYu6yGGCHBL5C5+iI5DFDp9bZdoqOBqFGoX7WiGEtER8I=

On 12/1/26 11:24, Takashi Iwai wrote:> On Sat, 28 Nov 2026 13:37:17 +0100,
> Flavio Giacchetti wrote:
>>
>> I checked the historical kernel logs for both questions. The same X3
>> (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
>> interface 1 on these Fedora kernels:
>>
>>   7.2.15-200.fc44: 4 boots
>>   7.3.3-200.fc44: 10 boots
>>   7.3.3-300.fc45: 6 boots
>>
>> I found no disconnect or re-enumeration of the X3 in those boot logs,
>> and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
>> was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
>> high-speed comparison. I have not yet reproduced the failure on an
>> upstream build or identified the first bad commit.
>>
>> In the meantime, would you and the ALSA maintainers consider a quirk in
>> snd-usb-audio limited to 041e:3264? The setting I have been using is:
>>
>>   options snd_usb_audio
>> quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;
> 
> If that improves the situation, then why not.
Still: Flavio, could you please check if 7.4 is still affected and
bisect? I fear we are papering over a problem that affects other
use-cases, too.

Ciao, Thorsten
