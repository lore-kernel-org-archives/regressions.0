Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992975;
	b=3EC72HVveTpHyKK/4lkTbrfGQ/wt80y4NtI4IcYWN3KSsWFN5TFxwTiL2J8FI9/jOH8V
	 qJZqlyD1o899E/zEeVlq8EOLN3p3qcyXg+wCRnDLWs1xodGZoXzgrtdKFDz1lP3Ybj0Al
	 i3z/qDs92XUNFyr4TUrVQSF98KeEEiGpc4oYqvWfHLbCLUhfcgnm0vKhgrWu2tDK3nCYV
	 jHtFDlpXTMlvUrA2fRVuxATruVstkek+fPgImaH0LoNqyiWXKAbjYXYvl1prAsdw0fu38
	 O2kwmf2jCzqlfbMGZMuA4Wy1f2xA++4jDiYcIIZIrPdEgQ/+o5nZ6QVU0jQ9qwSm8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992975;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=Pqz7NnQUCb4KPw0S4XQgooFJju+t/Z+H7m6Nvcd081Y=;
	b=Xbch2gQI5LQDF4Obxq/tNO+qNOHH6NCKnU7LJZsMpcCBfF9nkePk7kcKKCvv3Lk0moHd
	 HsTh9KuoBvkbVfMU6GNdF5qCni7okUlTkQgX0vopHX58jciZgdxns5VhzSqfalAAjd8xw
	 s+VtJkAwaEHvsL07CSxPN9byI4/1T2Z1QmPW8/rFV+OWGLIpSOx51NN9wBrw/EtxDPWYA
	 jdYaKntsq/MrRrV9Se07Lwm/vDe5khnFFwqR4G+Ngd/psN/hepVP1j3+FZvoKdFraDHVr
	 E414jI1igrUM9Blj2DcDm0zp2yfNSlcJIBE9MsT2vSGSZlwn0wxvu5HZgz7U5JGrb6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=ooteU3w0;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C0CC606A334
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 02:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0CC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=ooteU3w0
Received: from [10.10.10.117] (bras-base-toroon0569w-grc-50-184-147-187-18.dsl.bell.ca [184.147.187.18])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 858D780069;
	Tue, 22 Dec 2026 21:29:27 -0500 (EST)
Message-ID: <b706cfd9-87f6-4eba-868e-3c4d62d825a3@fyffe.ca>
Date: Tue, 22 Dec 2026 21:29:27 -0500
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
Subject: Re: [PATCH net] r8169: suspend and resume phylink during system sleep
From: Ian Fyffe <kernel@fyffe.ca>
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org, regressions@lists.linux.dev,
 Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, Javen Xu <javen_xu@realsil.com.cn>,
 Brian Norris <briannorris@chromium.org>,
 Thorsten Leemhuis <linux@leemhuis.info>
References: <20261218010636.260827-1-kernel@fyffe.ca>
 <369eebcb-ec1c-40df-9be7-d9dcde7b941c@lunn.ch>
 <7f23c675-2fbe-4556-b47e-d6e8ca6daccc@fyffe.ca>
Content-Language: en-US
In-Reply-To: <7f23c675-2fbe-4556-b47e-d6e8ca6daccc@fyffe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1797992968; bh=Pqz7NnQUCb4KPw0S4XQgooFJju+t/Z+H7m6Nvcd081Y=; h=Message-ID:Date:MIME-Version:Subject:From:To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding; b=ooteU3w0no+Ge3YuMx+xfA7YlHvh34MjSavQdErBRr8beVJpEeMChuaNvPjWZIdjRBFqNSmGOZurr1TXPCJbsWzXMfHYzLXPfBDHfoKg2bHjauZEHmHtku14WUwgL1JnNaVQcRuyfi6vq3ScSVmOafSS9Hh/QSQSL9Ym6qCziR0=

On 12/18/26 11:44 AM, Ian Fyffe wrote:

> In the 100Mbps state ethtool shows both ends still advertising
> 10/100/1000/2500baseT/Full, so the advertisement isn't left reduced.
Hi Andrew,

I was wrong about this. I was going by ethtool which shows phylib's 
copy, not what the PHY is really advertising. Checking with mii-tool 
shows that after resume the PHY only advertises 10Mbps and 100Mbps modes.

So the advertisement is left reduced, as you suspected, but not by 
phy_speed_down(), since WoL is disabled. The PHY seems to lose the 
setting during sleep, and since the phylink conversion nothing calls 
phy_start() on resume to write it back.

v2 (incoming shortly) fixes that. It also does the WoL speed-down before 
stopping the PHY, as pointed out by Sashiko, so with WoL enabled the 
link drops to 10Mbps during sleep.

Ian
