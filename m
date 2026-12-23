Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020606;
	b=3LD8eh1zOSwl6rEHeBIzM2sePofoRqKtZwtPdj+mdZW9E03KCf22uLWXQ6eqENerL25I
	 YwOoleWVqY1otNO1l78UYW2O8wcUcdba+pOBehoaxhbkUt7ABoV9RJzD4Z4pGKBHx6so3
	 Mwtenz9GQpYtagPBrruhrbn6yZB1yOk1plnTs0EohASVLhzpFSpNKmc+RNOglujuvIMM6
	 ZLBS5+eMYr5eR980rEwMqSAEcgqsDAAW3fbTuuxrMewsUm9tjV8Aod/bQu0THCsibkwFA
	 nsEh1epE28JAmeNaX42K1uBh93bkYPKe+rWdqzD43jjsgmdRa1e5WI0whLQmMjTl7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020606;
	h=DMARC-Filter:Received:Received:Received:Received-SPF:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:References:Content-Language:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:X-NC-CID:
	 X-MORS-Enabled:X-MORS-DOMAIN:X-MORS-HOSTING:X-MORS-USER;
	bh=xYwT0HdwwV0bQSLDQHFCfy3L6PMJeTqqDIFPDe6p43I=;
	b=Io7qQRyuu82m8BSOAm0FHuYP1geS0BSfjT9thYVJFKVb9GAQglN1Jhs+0oKvi93hasrq
	 wwlhCz4iTb4L5BIDqj/vAlVnwhyzoVgAieAik/qTE+TeoqH0Mop4shtTapv1L6lX4vOkh
	 EhBgngDErJjgY9cyjf/NPkPR9B6FsR/WJN6Gt9dJRGk3XH+eVm5Qg9Kq0qu7sWIAZAZDZ
	 oKjduVe0ewQk1ctz3akfFHa6xXOU8+po3mcYNEfFUTlZN4xcbj0e4nQQPw1AsE4lxIYMW
	 RMJc2MI8FieRHskfMZitY2s+Pbg/dYC4zYCTfQaodc+aUrIoK9pvw6L94bbAuWk8QSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	arc=none smtp.remote-ip=188.68.63.96
Received: from mors-relay-2501.netcup.net (relay.yourmailgateway.de [188.68.63.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4AF606A68E
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 10:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4AF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4jvSNr5ZrMz5BZZ
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 11:07:56 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jvSNx1fDsz8sZl
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 11:08:01 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 4CBCA5FA1D
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 11:07:56 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <830273b0-1cb2-4f50-8aa5-6327b8f7f489@leemhuis.info>
Date: Wed, 23 Dec 2026 11:07:55 +0100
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
X-PPP-Message-ID: <179802047653.1398151.4444419071954984080@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: 4CBCA5FA1D
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: 5dgOMYWuCa05N7IATs4GCBpBEoV9Fb4HZuOk668OuUCnQHF4PM4=
X-MORS-Enabled: yes
X-MORS-DOMAIN: leemhuis.info
X-MORS-HOSTING: hosting235488
X-MORS-USER: hosting235488



On 09.03.24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/fb0c84ab-5407-4a17-bbe7-832d8c4a51da@leemhuis.info/
#regzbot unlink: https://gitlab.freedesktop.org/drm/amd/-/issues/6307
#regzbot dup: https://gitlab.freedesktop.org/drm/amd/-/issues/6307
#regzbot fix: drm/amd/display: Remove phantom streams that have no plane
#regzbot monitor:
https://lore.kernel.org/all/20261223081613.3010603-1-ext-github@cwooper.dev/

#regzbot report: https://lore.kernel.org/all/ayqmOrAOREbtzgdZ@GRAPHRT/
#regzbot introduced: b9e7cb89aac8c073f29d897dbf5bda078237ca5e
#regzbot title: net: pcs: xpcs: the new unremovable xpcs driver breaks video

#regzbot report:
https://lore.kernel.org/all/DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com/
#regzbot title: net: pcs: xpcs: link detection on Intel mGbE broken

#regzbot report:
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9872
#regzbot introduced: cbe565475988
#regzbot title: drm: i915: vertical dotted line below the cursor
#regzbot monitor:
https://lore.kernel.org/all/20261222141219.80706-1-kelloco2@gmail.com/
