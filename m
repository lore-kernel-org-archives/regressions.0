Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727453;
	b=ZR1DGk6tXu7YpyXVgHir66MnoLTx2z87j33HWmq88VgUQ5QQsTx91JtQ3MGX8fPOFyVE
	 a3FyQFag7fzVhEWKdn7r9O3S1dSnhiZdorsVOu1RD6sRoLXUbyE5uexmce/fh8emgdB3+
	 YrvIPmfig5/nIlEktzh2ZGVpCaHJ2QJt4I1Qh/zNY3DPudslXNjv7StyPO0Qg+aqrSvyf
	 ELVtZ6TRxqyAYgzzTLfvQ6f8jJHXs/Fq0qJUma67yBkrVIbF0RDN3K8eSVURfJt93bO0y
	 QABmqBevjEqbEuQFWEUfmbThDBcK09P+bzggFDsAlf2shxoHtJSlGVtdyJ+tSRiInuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=024P0o3zawrqx0OKqoqGb3Azc2pTgj6WIt4TTKvTM7c=;
	b=f/9gmWpzVDiZjvU6EV2UeHGTUmgfav3eWw/DCr4P9eSZFD1mREauSWzPnm7RUtln+ODE
	 MYOedHikouV/JRE0YCF0ThBa/cqiVeu8R8NMfdZsAWIad5qb8JbfZ4YU5S3BwDWxLREkQ
	 vMVpXTnDrpnQohspDd7rGOFfpQx6PvRtSm1dSo7wnBUNTSTceGTD2j2rrNvLyKz73zUOw
	 Ck58xtKGD+hHW3od82guG93lw0m3vgwKcYRVDsNzFZ7Ft8CE/lKBtCetBeFnjwmS3TU1R
	 MvBMfRsws3tIBG686MC9emZygZ2NsMxyKXjZBAY4bFCC456OqRR49k+UXJ2lTJcopWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpomKi6A;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C85606A330
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 10:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C85606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LpomKi6A
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1934362b3a.0
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 02:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727453; x=1797332253; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=024P0o3zawrqx0OKqoqGb3Azc2pTgj6WIt4TTKvTM7c=;
        b=LpomKi6AR7BGYN436SC/NA6VJ1EPm6/yJ4gsiv1hAf1gxFo2opsljvdBZVTcCbWRIc
         Gl9wX2KYqjwVkAs1sv/Zm0akCjJxsrOSE7iprzW58KWaQQ8BpTYaYKTsMxue1oOxLbZp
         SdAjxHGuOG/B0g/d2iQoTLgWCy8iVDOBKKFhhGHor4RNpSb3a4vmOThT8cPJ64gv5tmD
         xtRrSrCokLjkg2dHHIP42lCyoeEbasUsrr17PsJ169uZmN0izitSHGL0WcahqcCTgj+l
         RqenBI+99b42X7P5CKT+sahUGE8NkmbwML2jl+2Gc8WZJ1OCMMOIjdwPhDJ+AZQNl6Rs
         WAvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727453; x=1797332253;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=024P0o3zawrqx0OKqoqGb3Azc2pTgj6WIt4TTKvTM7c=;
        b=M87XErr54c53oZlRy3ZRAJC32fQMj+yXzq9x28yPBrEgFQySAGqaV9K61N0sAEVQqQ
         EYFyCZ0MkTiE4+4DDnvTWRqlSN79o8Iek3w0nKyAPbOF1HhwSLHU9+ZgBUdPg6nSl3xv
         R/FMh/KWz03phjcu+64ghVaJNS0cPynBEXyLNqnRSHqGw4+me554SDZjUiBlcUDF59AI
         3MASiVnrucov+sc392PgFMATJDdIQ7diE47zB5N8Dzp9cUoRZZA2Fe9NOOXQsWn4bazi
         ScVDogxMVtaZ3DQjIGdOCzqX3/C9wSPKtd/bPsO0jxlgUnqSta5QJq0cWMXrFx2S/HJ6
         7M6A==
X-Forwarded-Encrypted: i=1; AL+hErF14KG44cqELjiJt4M7YMCY1VLqHJe0dPlwFhDtWfCiY2ZkAbWBiFBgflGfktaEaSdUfmFnEkcLrO1oWA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/CLma5fowSAdIKk3yZo4OTxCyavSEDnq1i/qqs+7AsAXc4vfvk
	ya+NOOZfPlj6HBqoWQt67jorjltCWJUO/52Y+v3ZlZ5JvheEj3MCvb6a
X-Gm-Gg: AZFdTZeWufl/Ad7LLfhOdGjXQmTPTng88WGSr93iGoWMI0vjwSJ3LDQ39P58MKrod6Y
	GxobJ6WkBMPoEoIuvV0jmuYYfTOSMz+0lmFwp3eiqG9vuWLfRRuGkQ+YBk4NqASyQ9ffMp1SdT8
	NhTHPycmEhYCTYXgKIViK/uYwbSKZHYdTipZFy97mVRGvL6t0lyplToeN3p2ESPDdwFjSsiIQSb
	CSVNhzqd3YECM+TmEc+GTXmFWaZWd1v0QX3x2I9EfyrFDdVM/0cjoZJV4mQ+IxfI235V1YGNZLH
	FifT0aewrgqC+y/TmW6o4XT1s6cBJuNO1ubqxIvv1V5FywKNtghyodDhTn93Y/eEr4TkA21Wq9k
	W12UstQuA8z1XAX5Qa1jp/BFFKfAX1LsnUJxN6kap2evXZSvXvVxtwHDHvi/qAUE0gzTVmhpcgU
	nNX04BDPhIdem8KvPeqwfqo3xyQ7umb7YPD7LNT7yG47gy16lRTLCTdiQPdaRcDbxeKu5PstkYc
	GN0tnlgaCBBEO/mdfV3mY8useW2kvenikubMgoK9G/uFgyD/FfQa2KAYAgdRvzO6nDMahDJiZtT
	aRTw0YJQZ12gDVVVvxvYlUOMsaq5AybDdrvKBnz1dMKXYOWyqBEmp7WBjUyW5Upkirthn+PkSHQ
	NfBuOu94=
X-Received: by 2002:a05:6a00:908e:b0:8e1:8f12:314f with SMTP id d2e1a72fcca58-8e18f123270mr6439058b3a.19.1796727452696;
        Tue, 08 Dec 2026 02:57:32 -0800 (PST)
Received: from ?IPV6:2409:40e2:165:757e:c6b5:1cec:51eb:a3be? ([2409:40e2:165:757e:c6b5:1cec:51eb:a3be])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348d14bsm7518265b3a.45.2026.12.08.02.57.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:57:32 -0800 (PST)
Message-ID: <58666b3e-19bb-415e-b9db-8f53878a18de@gmail.com>
Date: Tue, 8 Dec 2026 16:27:27 +0530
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
Content-Language: en-US
From: NonameBlank007 <nonameblank007@gmail.com>
In-Reply-To: <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/8/26 2:22 PM, Thorsten Leemhuis wrote:
> Not my area of expertise, but that sounds like something Sourav > Nayak tried to address with the patch "platform/x86: hp-wmi: fix >
power limit failure for Victus 15-fb0xxx (8A3D)": https:// >
lore.kernel.org/all/20261025073406.10085-1-nonameblank007@gmail.com/ > >
Could you give it a try (unless somebody soon shows up and telling > us
that I got this completely wrong)? > > Ciao, Thorsten
Hi Thorsten,

Just wanted to add to that 'it is in works', and I'm waiting for a
review. The changes do work, but those aren't merge worthy yet and work
isn't a single patch. 

It depends on: 

platform/x86: hp-wmi: fix platform profile values and fan freeze Victus
15-fb0xxx (8A3D): 

https://lore.kernel.org/all/20261123152917.14260-1-nonameblank007@gmail.com/

Regards, Sourav


