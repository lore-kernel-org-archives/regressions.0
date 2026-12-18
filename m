Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612256;
	b=eBLQFPhpc6LaeF90pdY0bPkTOykxHUbTj0wAR6ntopHHoU2qtaSbEx0CvooYOiFJ8XRR
	 iuG1/OtuekS1QXauDKVfMlX6OHTn11Fp80bYEx0rRlRoEyUSbcnCAX1ZHyLHfJuo/cGF0
	 DN/9Mw9+4P+wafpsKtazltlWlU3iRuTO+cPM/UGA5C6MOB+8Tvz9LEFe0Y8rESrXO6JlM
	 7dALqbwMinp6vqbBr25e9JLimcP3FsXBP5JlJjfTdY+kgUpE+0E4W9WunAZJmWKf1xD8B
	 m/946jHlRZWve3j4o6qElNhgUWizkTtCPJ4nmuMZY1IYDa6r9tFJWcUQu9SxGtgdPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612256;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=zHvfDuYdB7NjVzqEAaYWWNvy/GIMUE6vaPm+PA4UCHg=;
	b=VANngdPCBkJyM+ZggGlhKvrUyO2K/kcw5GU7FP/77us9dKuMOVucz/PoUAgm5pGEzRc8
	 Zp5BoeevGuUFl/amUOC+Sh9FUgU8qs7ai8TrtHDxdO5ixO7bvQgWVyzZenNnYz+h7+FaT
	 2KxuwfsjCL468jEMMMHsidkVxxnp/DdMwIcwQ9GrRZMnJvhrbAaGhKO6PqKiROQY7dNiF
	 YU1PuphfNH4Wl3l8PAtfrrz3lgmIDBlVSJr2OPxEjKmjub55B7cXE3Uh08RBm4m6RrnU2
	 gIIYnlY5pY1qv7P+ADpBWuCrb6I1m6RsIx2l5YAFp2RENn9FP46gFgaStpJRFlzD70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=x5Qi0aat;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FC52606A32D
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 16:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=x5Qi0aat
Received: from [10.10.10.117] (bras-base-toroon0569w-grc-50-184-147-187-18.dsl.bell.ca [184.147.187.18])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 4F5DA7FFCA;
	Fri, 18 Dec 2026 11:44:13 -0500 (EST)
Message-ID: <7f23c675-2fbe-4556-b47e-d6e8ca6daccc@fyffe.ca>
Date: Fri, 18 Dec 2026 11:44:13 -0500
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
Content-Language: en-US
From: Ian Fyffe <kernel@fyffe.ca>
In-Reply-To: <369eebcb-ec1c-40df-9be7-d9dcde7b941c@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1797612254; bh=zHvfDuYdB7NjVzqEAaYWWNvy/GIMUE6vaPm+PA4UCHg=; h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding; b=x5Qi0aatSOAryeoKXXa9/CWWHz9gsbRa5jyJIU6eYeDrwWIopfLbRt/8IdcXT7qqDCQyLYYpKJ+veY/JrUbkumFsI+q7BNImviy77ALPYk88ERqTulj87V6yNyt+liIxN+0DHulPeNGyeudRCYA0UwaWFsytC0DbjrKotIFRDk8=

On 12/18/26 11:19 AM, Andrew Lunn wrote:

> If WoL is enabled phylink/phylib will try to reduce the link speed to 
> the lowest common speed of the two devices. Normally that would be 10Mbps,
> but it could be one of your systems does not support that, so it ends
> up at 100Mbps.
> 
> 10Mbps vs 1G can save around 1 watt, which is why we do this.
> 
> On resume, phylib/phylink it should restore the link to its fastest speed.
> If this is what is going on, something is broken somewhere.
> 
> phy_speed_down() and phy_speed_up() are what you should be looking at.

Hi Andrew,

Thanks for looking. The 100Mbps happens with WoL disabled, where
rtl_prepare_power_down() doesn't call phylink_speed_down().

With WoL enabled, the unpatched kernel comes back at 2.5Gbps, but
missing the link change lines in the kernel log.

In the 100Mbps state ethtool shows both ends still advertising
10/100/1000/2500baseT/Full, so the advertisement isn't left reduced.
The link partner does advertise 10baseT, though I haven't confirmed it
works.

I don't know why the PHY settles at 100Mbps without the patch. If
there's something you'd like me to capture on this machine, I'm happy
to run it.

Ian
