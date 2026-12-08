Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728822;
	b=VO63TcFU0ADNvWkOuPl3dQSq9WU7GKlIjjP/Gh52ybuuE9z2pNl0eep5o67XN8wfPAai
	 gf1bn9t3DOZmy1FWhD/EQgmE4746TqHhJptTbfy+xTevxdJIkZJV4TJ5kFrLUFAtfEKpz
	 LP6T7zrMp9JbsKkPYnAhwnoO5HNdIOVUmVnyRJdoggA5U+1VPzzf6SyPrgHU+TMjGSJHS
	 wOYiXvv04dwdhUAlq7Ql+N0OZpmqqZ3xtd6ph22to6OeD4HGAvtKjqLk8P+NHu7M9wKLk
	 Zfi5GFv3f+h6yCZiMaOKJnJxOpUDxF2Q+Ay7fDDvvQdq1alxmGfx7IMiO0yj5NBkDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/kL0lVGs77ETmu713DDSi+bjLj3/Gx6uF1zUMbGNFUs=;
	b=uqZahsjruRX16AJa++mlI0J8eVMfFTGTR7IaahnQu7r14PfI1anxbtZ3g1ijmUGTvdMr
	 rAQB9Ue6x1e8gKHHs5lVeOss71fnaJ5HuYfdxxV1QZ6+o9anD4MNLxIFDv8INbcyWbjVQ
	 lbldfHPjOlPT+vWLX+BBLPXIqd11nB1+8qeVqH1IvPWKtB96xalSk2W+nHjHh4mk9PH8K
	 4LyZK1hTx8OmbWDSqPofzTACBI7ZNqVDqUnnc6RoJDXbKla95/6xUR/7DbCNllniwpD45
	 r2BZuPR51dpOyKxFBJe5JHaoIwpSrA21uVNVd6cNL0rInAaJFWLOt5qL97trPRhoLAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGIry2Wp;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1B6606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 11:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGIry2Wp
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f3f8e00920so4915605ad.1
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 03:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728821; x=1797333621; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kL0lVGs77ETmu713DDSi+bjLj3/Gx6uF1zUMbGNFUs=;
        b=RGIry2Wp/r2xm86zC2iVyumoqnvhwPzqszLZlCMa0YZm1LQaqpWJdk29lesi5G8lFp
         ANwNj0gj+vdYLq8NGoOPXdCLa5o99dMdGa11JppURQSORGn+phZn6NY56h9UJTlf2TG9
         QN2aRL446T20tDq0Fyn1XZw7Do2871hc8c/Rmon/QCLPLugynlKEJFSA1HrE1Hc/vrbl
         MK5Q+DZT1rQHM3lbuS/Z+5bvdmmqJxUp3w4gfRpsodCZ6M7+MtU1I9NCNiKff2vLJN6O
         +DxrI3esvH/XP1s3Cz03lfryMck9mlaJqG2ivkP0zH9brvDq5yRWJqxCGnw59UDNtRiN
         DfOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728821; x=1797333621;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/kL0lVGs77ETmu713DDSi+bjLj3/Gx6uF1zUMbGNFUs=;
        b=cyNQ+/UiomfLlKypzfofTLo/4zRa0rbO9FhP7673neI9WtEGRKK9tecoh0VCrxN5mo
         ESvOeAj5og4ax1g/zzQ83WOejvA7YjegxKBO1KJzEjPYTtrbgkG0N8MfgodJCrKemf1O
         ieQODEPTKmFCA8Lh4fDx2XMUntrJgGjfw8Sa/+IdwiS6ycA8WyDsl/xuBD+b1nbpJmqN
         JDpoGcpHkgwG+2dcAYOVyI1K10djXiIfdsIbCb4iYRyLGRHT9FoPItp7L2dlmOPNS1zm
         6IsbHpZl/2Wi/QRDS8wrnCs6KZ8zchot771pG5RUsiwwTNlQpIiq9KR7sTrb3XgR51T7
         bTeQ==
X-Forwarded-Encrypted: i=1; AL+hErEOJZNfuKmfBocD0v+jQaQw2EQV7fngPsWE7liZaeshYm/4Pvq/6c1/A+XbVG8pCkblZYtr38uKsvc7Dw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3PvI430ex4wb0NIBzpCJNXWi3mrfgej5RSxs/snERXFUTSIEt
	qxb0yU1PMkTzKjbSZZ1eC77i7u6Ep2BSET4GFysK8rRZB9TYz1VQl9vp
X-Gm-Gg: AZFdTZezpnk9/KSY5gGbKoetgo4x23SseXD1Cx0ZIcYc+uK/K3vS1ZJ5UxRsAVn8zyk
	8b7eO48eTaQd0epAW+zYFOXvT1OiMhhHgnDvlTwhudm7cQDNWrJRgdpTZA2/y6YiH+2wBPCd5yO
	c4JES8H1R8zuMghfy3L7Ol+5HUX2FOcJCKBKgjdYPlk2/SkFPbdFii1k00PuxEFG0rp5tCvyrAM
	25awd9m+k50JVEVhTt9VbG8R10BCYbbTi8cYtAeP7sVjk9A5sF9aikPBLAwiN6pAzGSByVmnsAr
	AkRCNORIqXvsyjnXBbxMGCmFG1lAaCbn0dfCTFro83h53Kqtz3r0vU57out2DIhf3cE/4QlFaXF
	e4YyuUwuxbLcFK6WWzAHgXE3vq/RvJKZM3zTBUMQTRPPGw61L/ng3kZqstkcnraD9mdL397yXP6
	WaLfC8O1ivpI+cxxls85Iet3XPuG9kWWp9eEOjMLnHGyhx9zHoyr2VMmS0+LBB+UHFS4BEUbDxY
	pLjBzZlB3vdyTLPvQygds4Dhh+OKvdZS78bG1K5sUof1hDVbFOmxdZ25CEYS38YKhtAlTKJD1Nl
	BmkS8C4OEYWW0qcQkm84viuGoPCKffCLUHApkCHQdOsM7sM78XMKhnQ3DLqP1fIIohqs6iYAhKM
	NrrGr9QA=
X-Received: by 2002:a17:903:2301:b0:2e3:643:279b with SMTP id d9443c01a7336-2f3fe57c0d1mr17946015ad.31.1796728821182;
        Tue, 08 Dec 2026 03:20:21 -0800 (PST)
Received: from ?IPV6:2409:40e2:165:757e:c6b5:1cec:51eb:a3be? ([2409:40e2:165:757e:c6b5:1cec:51eb:a3be])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm67718285ad.43.2026.12.08.03.20.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:20:20 -0800 (PST)
Message-ID: <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
Date: Tue, 8 Dec 2026 16:50:13 +0530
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
To: Thorsten Leemhuis <regressions@leemhuis.info>, Slex
 <alex22_7@hotmail.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev,
 Radhey Kalra <radheykalra901@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/8/26 4:26 PM, Thorsten Leemhuis wrote:
> Thx. FWIW, adding Fixes tags pointing to the change that exposed > this would have helped me (and others) find this -- so might be >
worth adding in the next iterations. > > And given that this takes time,
I wonder if reverting dcabd63cd12c11 > ("platform/x86: hp-wmi: Add
Victus 15-fb0xxx support") until those > other patches are ready would
be best. > > Ciao, Thorsten

Yes, it would be preferable. As not adding proper support introduces fan
freeze during high temps that locks rpm at 0 when temps go high as 100+
for 2-3 mins.

I'm also sorry for sender naming confusion and a resend seems my mail
client wasn't configured properly. 

Regards, Sourav

