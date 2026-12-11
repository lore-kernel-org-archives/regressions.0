Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982098;
	b=nGLgDJEbRXZmbmXW5OfLnvs5IWCCFvQBBAO22zg6ytoOGZlF8/nVFoa/cEmEzvmWiqo1
	 nt72Wr6huV3uwtQoW0iZGcSmMpfhIp5pebXSiyEu6VEx6r2p6FhnnaT+1FJ/wqHYJjaOt
	 V+p2DCIDlh4b7g0eHZM+1JNUSObqEu++WoaQUkr5+ntshY3c0KLNzrM/ufs8S5bkUp3gL
	 2d5wJt9f3iWNqZDF9te377XOgciJHQDMk4WWfjoCtAsKy6pBmfjqKWXeU87Gw/5AQHhWs
	 UKmlkjfJjaTRWD7XlKa13BgZmSNoYiqVuWo/CAUl+jhJmobdAgC13EF9hP5pbXBqaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=1SzmBoY/pYvfKrdhQo3sQDlRcqe8uOddgC/S5pc7O88=;
	b=RsuGXxHWWpAbKQHbjenuAc8roqTU+pCj6ibuQfOD+CZbI4tXNMwkkc+ELPX/oUHd4vlj
	 rUGyriluuE+niZikjv6nKta9tMLMbJqFlU/bY/ZWn/AQ3pOiBNdlKZL5I3AFt/hpJWeG+
	 smsfQMQUhnTqcdw9UKKrU0ie2pE3DRQxEpn01kOzuYrtHlv9VOntIy7OrIAwUPbEEmZ0a
	 W/HLRLQKxR2/4dy7g09HGiXN787LIq8FMJ1TgfujFWH+u80ZaQsnZVY9EhjxyQnHuXdvz
	 WCQa1jrDv8jgYCuKy8KAjWcBD05UnabDoFBcH1uUIkqEjc7a6QRr9AE1jYbCQ7Ko8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=I3kJxTzR;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE323606A31A
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 09:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE323606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=I3kJxTzR
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jm4LZ0kH2z9P8t
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 10:40:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796982022;
	bh=1SzmBoY/pYvfKrdhQo3sQDlRcqe8uOddgC/S5pc7O88=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=I3kJxTzRXrJ/lCA36SyksheL0ddFDt/mGFxkK7VXd+JV/QG803Vpy/y69VT1gU7Fp
	 sJbOgy+OgLMxPDAuDHZNxzh6MWo+bJoPtsH2lryWTm3eIA8iF6cmtnXu0Wo0jifXMD
	 hwSQn6qXefrU7YNx/wqnJw42HsUoUpxLZYQoQXFAkrVbN94grdhd5D7ccBofyPG9DC
	 lvHuwSEf9gj6oe6CTPE2tay2Dhpw8D6+eaokDGtX/FYdQGBbzGK6J4l10TIT8sXDlw
	 SHUfgcTVHv9v7UPWHlwOXYzJ1sG7zl91PLlEhnLnmwWx10n8WGCEXtcRYJqH5hwssz
	 c0QbwAMWhPB4Q==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jm4Kw3Jxrz7y25
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 10:39:48 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jm4Kv1G51z8vKb
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 10:39:46 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 929285F790
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 10:38:56 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <10409d79-5f8d-483e-8bae-fbad23baccee@leemhuis.info>
Date: Fri, 11 Dec 2026 10:38:53 +0100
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
X-PPP-Message-ID: <179698193675.2217425.8355136180543146002@mxe9fb.netcup.net>
X-NC-CID: TSynTGyIimxIqNe3NmAhRzkyvUYkMTHo3mQYeAheZy4uNyV8flg=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/lkml/20261209014028.233661-1-chengminglin@mxic.com.tw/
#regzbot title: writes to a MX25U51245G are lost without any error
#regzbot fix: mtd: spi-nor: Ignore octal PP bits on < JESD216C


