Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727461;
	b=gbaYkM2hz3qUvia31C72dXu2JSXjqQRk/gowBUv90upUNSGlS5nj/1sbb/yjND+fwO2+
	 h3hepoHPNc0C35AhunTw6hieuPSWgRTjJ0bSI1TMjJIRBnZEVwyhVt/Wh07caY9ARLULl
	 iGXMn04qhMJ6oC4AFVIs6P58RMi/aBa9t02nGwmd3MxX1/T9srs06nKT/w0FaPcvBCVW2
	 nbBffdvCpoL2GxJHeRrCqiSSnvxgt5amG5D4P6f4v+19ZDI+pbFbHVYTPGV0Wt3Tw3Je1
	 WpDFXyi9N8WsxrbEzpjkOPSjJv36LNSAGr1ApQq5+qxwxqC08Q9SWCS816taVpG1EwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=hI92VG7ykFoMvbJX7ihQmSzonnHbwKBf2nWCBTp/sN0=;
	b=KxlpPViIJMiA5UNo2odBx4yxU8l12JwUNTHEDgWVYqS3bcU8p2kYyLDaeYMtiFPUU7QS
	 Cmol34lIEYnCyB7ZxBez4/7lvJCsWb/XP4yFxcrrA3hDje+tU6WKyhQxows8/f1N/QtC8
	 agAt1dcolQ9t5WCFAt3ZkiQ5BR3tFmI8khRNYrqwM+Wj1VsickFlDQGCREplfzeODtpxH
	 UE/6RysrsbWdYZTwczn48HMErsAUyGyzRhFzaUdFxO9cEc7xS6KBWhjoKJtoiKrq40L8u
	 iYCuGSYzvvYQCIij8PHsOmmfEXTj4Jmx5QaPckLRs93YTpw11W+AHhQD8GvaCRZneRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=cfMzNCna;
	arc=none smtp.remote-ip=188.68.63.170
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1F9606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 10:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=cfMzNCna
Received: from mors-relay8203.netcup.net (localhost [127.0.0.1])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jkGBS1MGbz8lQw;
	Tue,  8 Dec 2026 10:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796727424;
	bh=IRMI3Qauk8HqsUXTdD/fPMs/+k1jTQhTRZwg/zbVR2Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cfMzNCnaNVw6Poo46kA2gmz2glZbVyLAkdbJoqQosWS18NkRu1/yyVF3/SkzWTFKi
	 vH+wzvciDBQX1pDfOQ+cu0bLrWX81A+qaUafSNVZZw3mDeQ/O01GCs1y3jAs5VVMI5
	 /K/+uaFWniW+1asO1+1uGigdBTRXUg4m9ODBVCbq9QU2L7f2yCl9QvuIBQuT15LXIg
	 AAExh3Y2s0srVqBEKDksd7OKz37nbIjgI+F6F5IjN1c7qgFenUdnZQHgAV0jzNPkdv
	 L5ViOdwSdegZA9gzBFzK9wwyxwby09ccx4w1HfxJ3DzyMYVGpyJObMi5hVntLEw/Mz
	 GAxzgIzfnm0GQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jkGBS0gJ1z8lNP;
	Tue,  8 Dec 2026 10:57:04 +0000 (UTC)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jkGBR1Wryz8sb9;
	Tue,  8 Dec 2026 11:57:03 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id E79EB5FAB1;
	Tue,  8 Dec 2026 11:56:13 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
Date: Tue, 8 Dec 2026 11:56:11 +0100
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
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: NonameBlank007 <nonameblank007@gmail.com>, Slex <alex22_7@hotmail.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev,
 Radhey Kalra <radheykalra901@gmail.com>
References: 
 <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179672737437.1901460.6305683441001067795@mxe9fb.netcup.net>
X-NC-CID: m08uTC9HD/1w7Eq5zcbe90BnOS4VjcSFk2mex8WC/x+tXiL+Od8=

On 12/8/26 11:40, NonameBlank007 wrote:
> 
> On 12/8/26 2:22 PM, Thorsten Leemhuis wrote:
>> Not my area of expertise, but that sounds like something Sourav > Nayak tried to address with the patch "platform/x86: hp-wmi: fix >
> power limit failure for Victus 15-fb0xxx (8A3D)": https:// >
> lore.kernel.org/all/20261025073406.10085-1-nonameblank007@gmail.com/ > >
> Could you give it a try (unless somebody soon shows up and telling > us
> that I got this completely wrong)? > > Ciao, Thorsten
> 
> Just wanna add to that 'It is in works' and I'm waiting for a review.
> It does work but isn't merge worthy yet and isn't a singe patch.
> 
> It also requires "platform/x86: hp-wmi: fix platform profile values and fan 
> freeze Victus 15-fb0xxx (8A3D)": https://lore.kernel.org/
> all/20261123152917.14260-1-nonameblank007@gmail.com/
Thx. FWIW, adding Fixes tags pointing to the change that exposed this
would have helped me (and others) find this -- so might be worth adding
in the next iterations.

And given that this takes time, I wonder if reverting dcabd63cd12c11
("platform/x86: hp-wmi: Add Victus 15-fb0xxx support") until those other
patches are ready would be best.

Ciao, Thorsten
