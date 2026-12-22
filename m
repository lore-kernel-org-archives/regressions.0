Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957932;
	b=vLpv9Pa34ieuOvb/PUuOkQv2qZHaV1mnHIPkszNDyDSZTUWnSC91Yq5IWCGNhYIRFkQi
	 GgvZ3jMDOVJHn1kHvlizubpTBQXCxu2ypSVBWYlkhjf6RyauG1yy2us0XxrgbXSk5vV1G
	 gniQC5fJgaYB0YwVjah3dg2RPDPz0+XZwW59BIbLVLI1IrGeKl/wLV3hXuU0cBU2zlzVW
	 Ab8R1OHVb3Ph/2MkPKXqMftVoAjfwHWwNaC3fnOobomZ0/Dr5MBBjOjuK+C9TgI6fN/k0
	 wGvRVZqXdyd28AVyLZ9v4oJoBWaYis8+BhuR8F3ddRQjXHXzH43qCHGF2Hy8i8/i2tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957932;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=ItpmUeXT/7oy6XoatozXS80Zmu/GKJXL+dizMA6um/4=;
	b=E1mGVA0DJT4Zvotxrx4GX3tWsHdk/UcUjEPnWHq0cAzFzIj/twJzSg4nagUJXZJGBZxT
	 +pfev0j+M/tJUW7TC7xTNuH3TAk5ZqFzS3UDkna7OhuTJxFlkZnZHLB9OSUEl6btwb20U
	 6zBq3ifFITndvdLUtGUmQrbAhCQu/yhYpz33TGiFIxJJex94AJpJHFhwSBrT+wA3GYD5+
	 /XqEx5Hmm8VldJSSAS2jJH0LqSUu6oMIMw1F3YzL9g50DJ7nCHmhJ1Kym9UnBMbBkleXY
	 G1g+PDJocYX1JKN/5B+X0TeTgbuZl682zvWQmIesUd9Wb0HwS5RddSXLQjl5Ck1aSoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=GA4bSSTt;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C38B1606A334
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 16:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38B1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=GA4bSSTt
Received: from [10.10.10.117] (bras-base-toroon0569w-grc-50-184-147-187-18.dsl.bell.ca [184.147.187.18])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 90BAF7FE43;
	Tue, 22 Dec 2026 11:45:20 -0500 (EST)
Message-ID: <f0c63025-762c-4b63-8c69-262e3b98f735@fyffe.ca>
Date: Tue, 22 Dec 2026 11:45:20 -0500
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
From: Ian Fyffe <kernel@fyffe.ca>
Subject: Re: [PATCH net] r8169: suspend and resume phylink during system sleep
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, regressions@lists.linux.dev,
 hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux@armlinux.org.uk, javen_xu@realsil.com.cn,
 briannorris@chromium.org, linux@leemhuis.info
References: <20261218010636.260827-1-kernel@fyffe.ca>
 <179790259836.3133.15947515102040451419@kernel.org>
Content-Language: en-US
In-Reply-To: <179790259836.3133.15947515102040451419@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1797957923; bh=ItpmUeXT/7oy6XoatozXS80Zmu/GKJXL+dizMA6um/4=; h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding; b=GA4bSSTt1wX1s3MgaoETkQoJWC48lpnBG5hLHT2MSLk9mZCxRDvVuT7TQ9O6/n5ihJ8WKeprGskmgcoR+1GmNAzH/mwoRwtYlKTEEyMAHlAS85RMdpNA7l1g/SkL6qZbS7k61EUbGdWC9TEQSK5bSgoba68effVcyWNP3k88Dcc=

On 12/21/26 8:23 PM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> When WoL is armed, does calling phylink_suspend() before
> rtl8169_net_suspend() stop the WoL speed-down in rtl_prepare_power_down()
> from working?

Yes.  Confirmed in hardware.

> v7.3, before the phylink conversion, also called phy_stop() before
> phy_speed_down(). So the speed-down was already broken there after commit
> 60f887b1290b, and this patch brings that behaviour back.

Also confirmed that speed-down is broken in 7.3.

> Could the speed-down be done before phylink_suspend()? Alternatively,
> could mac_wol follow the armed WoL state?

I'm testing a V2 that does the speed down first, so far so good.  Link 
speed drops to 10Mbit during sleep with WoL enabled.

I tried having mac_wol follow the WoL state. That kept the speed-down 
working, but if I pulled the cable during sleep, the carrier was still 
up after resume.

phylink restores the old link state there, and nothing re-reads the PHY 
after r8169 resets it. So for this fix I'd rather do the full stop and 
restart, as v7.3 did.

> [Severity: Medium]
> The commit message says "Runtime PM is not changed." The runtime PM
> callbacks still run rtl8169_down() and rtl8169_up() with phylink and
> phylib left running. Can the same reduced-speed link happen after a
> runtime PM resume?

I couldn't reproduce that on my RTL8125B. With runtime PM enabled, the 
NIC suspended while unplugged and linked at 2.5Gbps after runtime 
resume, on v7.3, net and net-next.  I also tested another machine with 
Ubuntu's 7.0 kernel, whose r8169 also uses phylink, giving the same result.

After a system suspend with WoL disabled, mii-tool shows that the PHY no 
longer advertises 1000baseT-FD. After those runtime resumes it still 
did. So the setting seems to be lost during system sleep, not in 
rtl8169_init_phy(). Since I can't reproduce a problem there, I'm 
planning to keep v2 to system suspend.  Though I'm happy to look into 
this if anyone would like.

pw-bot: cr
