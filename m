Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190378;
	b=M34M95+Rf0oLsgrOJl7l5ocMAP281Re4UTzRIpm04dqOEEtZ20ntutUrkM5rllTffMQh
	 cJHzq25MW/522OjvJHUmUcu+6tl24zUw/2hu77fL3buTgPYreEj+X35iiYHWN9sNUf42o
	 iXM/fXXsbzPMTa2uOmjYVbLiiej21PB96obCEx5GQsGoP0KJOmeLVHxhzzWs232O1WVEa
	 jFeJlDiym9cYycn5xwPPK8eO/1fx6VLRW2QkxZXeDNRHfih8iXvXSjjwlr/LJTcNV/QFQ
	 9ADwd84VZ+bDU+E7Ji4VY31DuUROylD/cl6pw3P7EhFvhpb1taaQVZEYmiAjSeIVe2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190378;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=3hnCgWl/gh2H0olQ9HNIwQt+F53MTjcmhKZ2EbeQcOM=;
	b=uGOfI6XMtijo3uI6os3Sc5/CO3GY2XWpDIpam5xE4knx7ICBPmOAz2RFaM1T3/4ksofN
	 6tJUzTv5MEfQf/LZnGJaja+/iM36tcGr+6WlZn1f+tVA6rLxUcP4VOnUYF7E+BrN033Ny
	 3KLYmO7VsJNDREqzGfIBjbF7aUI0BrGz2DbDmaUMa9bkjDgqqTI/3n7Tv1evRp7HQD9rQ
	 aChmjE6FvUz6uEpp89nRNIzRNXzGl2wRVt446x1Tjzry1n/U/U3XWtP2oWPMdM5jmvWh7
	 gRae0Nd1795r700D1q/2u8qpXTw5aOjyp7WYB+6k6W8AYi0uvE8wg4HIoPl2lg+GfRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=D2loBCRg;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B715606A68C
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 09:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B715606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=D2loBCRg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1798190368;
	bh=EI/7GMLnnrSnnAgvnmzKZBQG2JmQP6jOnLwDnyUXyno=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=D2loBCRgWSXb9ZSXC4bxKLNQ/XCvbiDxHsvTljVxEaRxhCbspyLTwkuMfZ5Ae0kdq
	 W9Cn25iDlEMPqlVi8fJzPcssYmJ6bLoTFtKYx3LFCq2d41WIXMFsKrsJTNlsRxJjUU
	 BeJ8m3xXs8cmWjJY6ATaQdZH/KvhUsiRcusljkia6BqUK0CW6OyC4/9kvG+CZovPoM
	 UAsTqPcBCvLKRM579huKEOgBHPmmz9DS1AlTlp4ERs++n/xr2C7FGv2blObx66lXRt
	 7kYeMicW/fi+E5NqWouGaVhDKFHnGhCxoDF87SFpN5NWYLCcAWUPlzJJ/8PVnqRnVL
	 hGmQBO3NS/UPQ==
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jwgD04VNcz8CHt;
	Fri, 25 Dec 2026 10:19:28 +0100 (CET)
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jwgD03jwtz50TW;
	Fri, 25 Dec 2026 10:19:28 +0100 (CET)
X-Virus-Scanned: Debian amavis at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jwgD00hLlz8sh6;
	Fri, 25 Dec 2026 10:19:28 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 974F25F762;
	Fri, 25 Dec 2026 10:19:26 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
Date: Fri, 25 Dec 2026 10:19:25 +0100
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
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Liviu Nicoara <lnicoara@thinkoid.org>, Burke Cates
 <burke.cates@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
 <20261224232857.5670-1-lnicoara@thinkoid.org>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261224232857.5670-1-lnicoara@thinkoid.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179819036756.1843958.130384844963561070@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Queue-Id: 974F25F762
X-Rspamd-Action: no action
X-NC-CID: WmpWQhPxURmwUFcKzuOb2IRYkn7D6MSmmGSZrAsJwufdlOE/qdg=

On 25.12.26 00:28, Liviu Nicoara wrote:
> On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
>> A Tested-by would help if you find the time.
> 
> Following up on my earlier status note: the organic
> disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
> patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
> [...]
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>

Sadly this missed 7.4 final. Wondering how many people will be affected
by this -- and if the answer is "likely quite a few or many" I wonder if
we should we ask the stable team to pick this up rather sooner that later.

Burke, Liviu, what do you think?

Ciao, Thorsten

