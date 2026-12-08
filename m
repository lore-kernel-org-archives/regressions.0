Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.59.206.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732408;
	b=fWt7ELXA5OeLvjobDgNh5zH8tC7gGzSmerRfX2OA0HE8cExWkorSPkfFE85tKSLVn1ne
	 BRAFt2aI7UzU1fPeSKVjl+pEz2rYisowsEvBFvIFdx0vwzQRERvjtxYLWLSSS32EuHOX0
	 DufeW1jjcX+cw/LQhSmfUQR39EiE0FjBzKRKL0PcDBorNhy6gla8S/kAlAbMiVRMLZzv6
	 SGSZuwAW23epSOUABkNKwGmkGBl3dh5SjzQiPUkeGcq+uCnQbd8m36h38ST0Yf4F7RIfT
	 CY8YnguCtAFMuLCUV0bUIXv3thw1V3oX7KRUjx+3Pgmjr99HOlUpwsK9Xkanmnuv2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=QTh3pxms43IOEXm+wsHoDQyPtSh0UvZFcEnVImEA0c0=;
	b=4bc6JZkUQG7rhuKSxa9OS+j07C8AANQu9vX/prLiY/YVIaufcQwkA68uLJNxsO56cCfB
	 9zxlh/ue/l3FGy5b53+pZY39BygYAIJvbpNKjR19i7+thmNuIyUq8D/4G+nrD+3b6L6So
	 JHlgSThc8I4bxu2KZmziH9TIDIyEc2oVyzqMdkF57HKkNktxWqMrhLinynxAeZ0phzO0n
	 zBKGL/R9v0sLpfdL2C92uSGJDml2mixK7LemFscvc59a6Zad8TjAUYFgGIrSpQsdoSus+
	 GwCMVO3L0wbNOBUTvWFjK5tGeHXa8vNntTbx082u/KLATlTS94FFMDuIvSiGuMjOWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=NGhzPYev;
	arc=none smtp.remote-ip=194.59.206.189
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [194.59.206.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44134606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 12:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44134606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=NGhzPYev
Received: from relay02-mors.netcup.net (localhost [127.0.0.1])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jkJ2742tsz4Qrs
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 13:19:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796732399;
	bh=QTh3pxms43IOEXm+wsHoDQyPtSh0UvZFcEnVImEA0c0=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=NGhzPYevsEK0PSzz5ocO9l8Q88/FR/itIiOPqp7zDmhjHF9NDxpF1/TYQRfvrZUs7
	 5/HtMYHDZroDV+xv1B/QLz+G5wmYDlVUefZde1QD84Axlvh3/ChZ8+62aP6KRVu3+t
	 6liOdFbgtl8StJewmwLsnvQMMQasQIOeZLvtQPsuXOj5TDhKBz14QHoIc63ARFzRUE
	 PYuLAoBPYxiZvhdD6uQAY38dHwaj6nkUiC/BmDzDp+rY0QkG5gdYD0WVZioaYyR4Dk
	 SWBPzyPMmOUT0xrr7HxAQZACickoJLEhCQ/OVcE8rYWfBZjpcE0F2CAwUgO/oIu7a4
	 udTIgRZUi3P2Q==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jkJ273Kyqz7ynw
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 13:19:59 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.898
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jkJ264WNSz8v3B
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 13:19:58 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id D0B845FAB1
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 13:19:53 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <2533f6e8-2b81-4783-aae0-ac9bb2715147@leemhuis.info>
Date: Tue, 8 Dec 2026 13:19:52 +0100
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
X-PPP-Message-ID: <179673239405.2090252.8273139818671971260@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: D0B845FAB1
X-NC-CID: ytBuRPQK1KMYH++fO0jNoouOKW8+Q/VIVbFwPKwXE/luotp8Pmw=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/20261207204041.9687-1-christian.poetzsch@kernkonzept.com/
#regzbot dup:
https://lore.kernel.org/all/CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com/

#regzbot report: https://gitlab.freedesktop.org/drm/amd/-/work_items/6263
#regzbot introduced: 924dda024f3b
#regzbot title: drm/amdgpu: first compute job after S4 resume hangs

#regzbot report:
https://lore.kernel.org/regressions/179589234320.273234.15340882774679334017@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179591034358.284355.6200921531953760761@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179623794408.488375.11376087660546252777@kernelci.org/
#regzbot introduced: b3e9c396d0ac

#regzbot report:
https://lore.kernel.org/stable/20261207-em28xx-fix-v1-1-aa6c332ed31d@tuta.com/
#regzbot dup:
https://lore.kernel.org/stable/20261207-em28xx-fix-v1-1-aa6c332ed31d@tuta.com/

#regzbot report:
https://lore.kernel.org/lkml/20261025122411.14550-1-marcin@mennemann.net/
#regzbot dup:
https://lore.kernel.org/ntfs3/6adc95fc26efdd1658b01fc5@mailersend.net/
#regzbot dup:
https://lore.kernel.org/all/43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info/

#regzbot report:
https://lore.kernel.org/platform-driver-x86/GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com/
#regzbot introduced: dcabd63cd12c11
#regzbot dup:
https://lore.kernel.org/all/20261025073406.10085-1-nonameblank007@gmail.com/

#regzbot report:
https://lore.kernel.org/lkml/581128204058725416570264.8152.2026119193410@darioackermann.ch/
#regzbot dup:
https://lore.kernel.org/regressions/630330232567670562275469.6204.202611921938@darioackermann.ch/

#regzbot report:
https://lore.kernel.org/regressions/308d8c8a-263b-4576-980b-f89cd9a9afe5@leemhuis.info/
#regzbot resolve: fixed squashed into the original patch
