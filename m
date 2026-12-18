Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598382;
	b=bTvLgQt46WuoXi/0/BAwkya2Ta1cSNNObBWevw3HSxCf7XmCHXe9yMVf6i1PmxtOVDCw
	 TOBEfZhCG6YYiqcNslxT/2sEZISOxm1zleL3vhvs+sVJ2cPQF35N3Uu3NoZXGAIxhsI7w
	 dWPtjvREcergFsZBRAIm5qpRFWDRg5IaArENNlptZUeDc+COcRNU+rdFZW6fFPs78idYG
	 ve/ubfHPmNytt53+w3al6sbTJsXNrQxzQVvgk5FE6R+AQHuUCGKWIQ0e89jeoHzqrP5W0
	 yokMOt9NBQSr8xjP3yWa/1XjNE8KwZbFv4MyXpZQ814+6AQQhkUy0EjfFBioDLzyqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=fvIV8mIAqH0IGZtQ4dJgjhB6CHHOZnGyLgmHVHMsu5w=;
	b=vvw3/f5ubnzOIjZdC1cNc13N83VYwLW+X8gjY87M4wbCsQU4wiBtDmpkeWuodFicSbE7
	 UuqA8vxlqqmsn39eDteLwqF8hqcqq4i1l1JRF7ujhm2VJ54bZgdAYUkhghZ8Adr3t4eSJ
	 fF/uFUgJtfwyDldkh3HFunx/BQmbW+b0ZSNL5NxsUb+s7oM+/LuZa5jye7QltgZvKy7RI
	 jutwnvYt1rBp1uhQV7gPvW3eg/javMr2f7FyJXkyrvZyiuOUeVUgkxdniTq8qZsP+q5vI
	 BEQtMAILfdI6L0h4hHPLH0a4PzkSe0bVpdlNfaiaWtQqiurEvk6+tEc29+IBAfTTflA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Zn99bFLe;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73BC606A6A9
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 12:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73BC606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Zn99bFLe
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jrSGw4KCqz4KQL;
	Fri, 18 Dec 2026 13:52:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797598344;
	bh=fZTbnpDJNq11J/FmnEm4gbBbD4LL71GyKncOCVLwdhg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Zn99bFLeGHj305b81FCyvF1+KoTkz4GrupVN+PkWLmcPoJGcLxTAyYuYm7GKKKgtV
	 krq5Pb+zxh+EIGeICDQ91K4KFCl5z/sV0YfrkQO1yXWvkKhY2y++kebVdIHskYzFZX
	 nDmx3yTa26Es+fuGgD5hYg6MSKepsnO3HTE913F0RBJI5AGjiDnwVUWqSxKhds156Z
	 9zVyNbjF2+FWUNaevbw6S8ecICZJezbN0cHYijQK0ahYiLq+aLCluCyHQ8KADgo2k+
	 FVJrpt92IU4leuTSGqEXhCqtOVNhrlgw1J9RVufzf3rqbbP8bboie2poJv2fl2cjYV
	 7ZSc09dP9wwWQ==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jrSGw3Zxgz4KNJ;
	Fri, 18 Dec 2026 13:52:24 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jrSGv2gP4z8vL9;
	Fri, 18 Dec 2026 13:52:23 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 9172F5F8BB;
	Fri, 18 Dec 2026 13:52:22 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <65a289c8-7707-4f6c-98ba-8d7c1a87f14e@leemhuis.info>
Date: Fri, 18 Dec 2026 13:52:21 +0100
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
Subject: Re: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset
 since "usb: pci-quirks: always assert xHCI OS ownership"
To: Christoph Krc <christoph@krc.cc>, linux-usb@vger.kernel.org,
 regressions@lists.linux.dev
Cc: Rishabh Jain <rishabh.jain1198@gmail.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mario Limonciello <mario.limonciello@amd.com>
References: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179759834301.1261476.12581676090449982279@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Queue-Id: 9172F5F8BB
X-Rspamd-Action: no action
X-NC-CID: AScbM1aic74sDy4EHUFz6eeRFkOi9AyGIMjf+rdKekm6lw4VDeg=

On 18.12.26 12:55, Christoph Krc wrote:
> 
> commit 5550405351199fe78f4a3cd606c07f5ad7220e1b ("usb: pci-quirks: always
> assert xHCI OS ownership") breaks USB 3 UVC webcam streaming on AMD
> 800-series chipset xHCI [1022:43fd] (ASUS X870E-E, Logitech BRIO).
> Fedora 7.3.6 works, 7.3.7+ fails with "ep 2 status 13 not part of TD".
> USBLEGSUP goes from 0x00000801 (7.3.6) to 0x01000801 (7.3.9).
> Same report from other users: https://github.com/CachyOS/linux-cachyos/
> issues/1159
> 
> #regzbot introduced: 5550405351199fe78f4a3cd606c07f5ad7220e1b
thx for the report, a revert for that commit is pending and already in
-next:

https://lore.kernel.org/all/20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com/

Ciao, Thorsten

#regzbot dup:
https://lore.kernel.org/stable/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net/
