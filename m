Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.59.206.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642860;
	b=q84w9FpLk2IscpKDmZ4Gcf6/JMqVuXBNKAssHwU7a8j935XgqL2MtNZu4S8Cs1+SzSsB
	 LzHW1al39SySvG5otdxOZaLVjNg9yoUT92I+xiF+LvXLoAaa+z9wPr4OWCw1yApH0SWPJ
	 gEMGM7xim1HcaGlbO5ucGur2v9NicUvrj5ZpS4hfbbF/oc4tBsUahSGaidnGzkuO0CgIB
	 oKtnQ983oC1rN+Drv0izi/Up2k3IDIsOfn5weyrtOQ2115P/R/dHfgqFxayv2rDKTxWTT
	 2qv7tyg52LTc01qyS6czrYhsAzDAEJeQ7VL7I1JYNPgS5MKNHBkRHkmIqzZf+13lwBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=OF33MZD9m8XzLxk8eyJCWh1ikbad4AODRgju4zAQVg8=;
	b=Yw275s8kxOSoR6o2NtzEPJoVnlseSzQLps9bzwZKyeeKKqQNg6FXHAnviDA3PzVHzbfI
	 c8wy0bKlZgGRQZ1AV3TTE/K51mtqz1iZz39NaDseop9qcGbxaVNSzAd3d18RPo/zpAHih
	 fSYUob/R2gIlQgGotOr4WfAkrcosx+xaV0g2bsyQ/hUrxLVVoT65SfM2zRgB+yGZOoYWK
	 o6f5AjHqzelQvjeUKeJnFURa/0EFIOuj1O9yYVZiV/v4TU9lim6rScv6JpnltDtzT5Lyz
	 5jIYg9LWJqGnOaAcHUqDNLme3MF/13apgjULQ6Y+FW/JQwFV2Kw/NpyiMIQj8N/Zqyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Mmlai6gr;
	arc=none smtp.remote-ip=194.59.206.189
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [194.59.206.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCEE606A31D;
	Mon,  7 Dec 2026 11:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Mmlai6gr
Received: from relay02-mors.netcup.net (localhost [127.0.0.1])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jjfw40Tx6z4bZC;
	Mon,  7 Dec 2026 12:27:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796642852;
	bh=NQlshnOhGwNWHGOO4j7pjG5eFfp3GFtp1HLWsDQFqFo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Mmlai6gr9T3+xwKAIsBGScrsv4e65XEvpGcikgZEen1wPDqX6eFr9FMkV+ti/366t
	 tZScMWNcN80MWK67p9lDlS/NsarPXCFsi7NJ2GoJAmbXhvab3H2glW5hZ/hqiM6zGW
	 Drv4dWH0fXBnc76KcsvBxzvfjC757tImzSPGp6mni+H8qNC1cjuEtVqWDo32Etfeag
	 xTOLg/PI44vGZoTTfuBiqNC5HsIfcV7QtMMvMFL34bVY3K5iE4RdcIfBxwSEXWO+Ph
	 j8Sqfsss5fghjF0HcitpMNMinUDmniNF46cVUKsr8kdPKHo8g/4+fAKHgWKpyevfAx
	 sVKks/HqwjUJQ==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jjfvq2t2qz7xFy;
	Mon,  7 Dec 2026 12:27:19 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jjfvp4Bfjz8vKp;
	Mon,  7 Dec 2026 12:27:18 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 3E1575FA0C;
	Mon,  7 Dec 2026 12:27:10 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <308d8c8a-263b-4576-980b-f89cd9a9afe5@leemhuis.info>
Date: Mon, 7 Dec 2026 12:26:53 +0100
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
Subject: Re: [REGRESSION] next/master: (build)variable 'data' is uninitialized
 when used here [-Werror,-Wuninitia...
To: kernelci@lists.linux.dev, kernelci-results@groups.io
Cc: regressions@lists.linux.dev, linux-next@vger.kernel.org
References: <179571594356.162775.14762570358001870919@kernelci.org>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <179571594356.162775.14762570358001870919@kernelci.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179664283050.1805792.13610973417066768500@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 3E1575FA0C
X-NC-CID: kfEJ8O0cBRYlw2rKJGarOki0cg2jWzMXqG5CX+hbTUntZO64SBg=

On 11/26/26 18:59, KernelCI bot wrote:
> Cc from: regression/next.yaml
> 
> New build issue found on next/master:
> 
> ---
> variable 'data' is uninitialized when used here [-Werror,-Wuninitialized] in drivers/gpu/drm/amd/amdgpu/imu_v13_0.o (drivers/gpu/drm/amd/amdgpu/imu_v13_0.c) [logspec:kbuild,kbuild.compiler.error]
> ---
#regzbot resolve: fixed squashed into the original patch

For details, see
https://lore.kernel.org/all/CADnq5_OR0EgTxhs=XjeeDhKbZ2FBHrzVv8sDRRPi4h=w=DOr=A@mail.gmail.com/

Ciao, Thorsten

