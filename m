Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575491;
	b=LAMeV2cQPQjhde86NZhWVhnpY/Igi3dGi4GncDNNTp8i+YKY44c5kM/hakUhePq7onuC
	 yUoNvLDTA+cd+MOkieiC3/Mb9MyJYirGyfKp2L1pSRPR3Dyo2rnzbRS2I0gyCfrzCWddg
	 gPtDk9pgHmCCRO/Qn+4u4mQWGQQRfP+osv2H56rYXReA3/qx9EThENasE27jU85YU9ThI
	 SV53RgFBiz9KGSGIOmlaZ1Fyw3l9aQyYvdsUYpgfKfiwPkJ0zQLx+lpYkmF6SMydLpJCi
	 GPL1oiLBgAHxFY5a5jwv7PTRIi96HDPfeCIxenOB3RP0AyspmGQhVwN5xjA2xXw6nqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=jSIEUKuc3CMnennciPhJr7tbdFmN1AMR11h0yRELags=;
	b=JJQUjdEUE/CMBgd9bcp57NluZqFB1+g/dBWKY1tPlZzdjlPL1ayzmnoXqGDAzHAh2/uw
	 XPAU5o1sQ9LphIPQq6mG6sCAEng2qE9EqGgWmYe1VBW1Uhd1hx7bxTAuHcJh3K8zKBEQY
	 dDpk1PiFVmDtkVApzacNgeJptJ1EDxcqg7AI2e0aScL9KMe3kuMMYbyEqVnPC1TBLCk82
	 uqJwVi81kUykXYlVUroMas4e5yeot+l4QzhM4euHn4A4J8D61qdV6y/ukqY8T3Xj/hC3c
	 wsvsGr92rDaSj1MgaFT5vqu1RwFXCOi3MCwD00K4gVNmyo/gxRY7GtdyGGKndp16/Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=NDFtE+zh;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC48A606A33B
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 06:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC48A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=NDFtE+zh
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jrHpN08NGz9FDZ;
	Fri, 18 Dec 2026 07:30:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797575436;
	bh=BQkvJaXJQg97p0VjSHSWriSa8dDc2PPHYYtt67UI3BQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NDFtE+zh0ADctb7VedyJ9oOodLNSAw/LILTvVuuDiilDQxlID3uKmyxREL8ZeiTUM
	 iVehsiklN9iAUuHnRI23VmP6/+8/4LjzYnvy1UAOob4UPtm8r/tLYprC+eCBoECQkZ
	 X2fzM/2ABnxXv4XqTd0S/rSdvOjz6vxrgagyMsWx03/hjhjOibj4kv+ckyudH24Pnt
	 ECRDhTiZTvda8vfrWeP+IGRnNT71fd66g8+odFYrG23WJE30kLKBvTPwChDkR9lj+C
	 0PThLbWoqyJ3jzVqo/P708uFXYvGYcdjInOScv4aibY7w5FwRKJdPfEtVqX4vvvNan
	 7s8bMqj+3fmMA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jrHpM6RgZz7wWM;
	Fri, 18 Dec 2026 07:30:35 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.898
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jrHpK3Ddlz8vJd;
	Fri, 18 Dec 2026 07:30:32 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 24EB15F94C;
	Fri, 18 Dec 2026 07:30:22 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <678d13a2-3e70-4e50-a7c7-c0dd4dab469b@leemhuis.info>
Date: Fri, 18 Dec 2026 07:30:21 +0100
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
To: Ian Fyffe <kernel@fyffe.ca>, netdev@vger.kernel.org,
 regressions@lists.linux.dev
Cc: Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, Javen Xu <javen_xu@realsil.com.cn>,
 Brian Norris <briannorris@chromium.org>
References: <20261218010636.260827-1-kernel@fyffe.ca>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261218010636.260827-1-kernel@fyffe.ca>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179757542416.515187.12522815641260053226@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 24EB15F94C
X-NC-CID: C4Ct21khMgQF64QHTDMspdSROxwLR0kA7ZlB9V6vMBLozSQgWkg=

On 18.12.26 02:06, Ian Fyffe wrote:
> I noticed SMB transfers topping out at about 12 MB/s after resume on
> an RTL8125B. With Wake-on-LAN disabled, a link that was up at 2.5Gbps
> before suspend to RAM comes back at 100Mbps, even though both ends
> still advertise 2.5Gbps. No link change is logged across the resume.
> Bringing the interface down and up restores the original speed. I
> reproduced this on v7.4-rc7 and net, and on net also with a 1Gbps
> link, which drops to 100Mbps the same way.
> 
> Before commit 8a3c76523e44 ("r8169: add support for phylink"),
> rtl8169_down() stopped the PHY and rtl8169_up() started it again.
> These functions also run during system suspend and resume. The
> conversion moved link management to the close and open paths, leaving
> phylink running across system sleep.

A fix for that culprit that sounds related was posted by Brian and
merged for net-next; does it solve your problem as well, or is your
problem a completely or partially different one?

r8169: convert to runtime PM autosuspend and drop runtime_idle
https://lore.kernel.org/all/20261201115920.net-next.2.I545ce58606cd838e64ebecc272cf6fe982729d69@changeid/

Ciao, Thorsten

> Since r8169 sets mac_managed_pm, phylib does not stop the PHY on its
> own. On resume rtl8169_init_phy() resets the PHY while phylink still
> has its pre-suspend link state. Why the link ends up at 100Mbps in
> particular is unclear.
> 
> Suspend phylink before shutting down the device and resume it after
> bringing the device back up, provided the interface is running. Pass
> false for mac_wol since r8169 handles WoL in rtl_prepare_power_down()
> and stopping link management did not prevent WoL before the
> conversion. Runtime PM is not changed.
> 
> With the fix, the RTL8125B came back at its original link speed after
> suspend to RAM at both 2.5Gbps and 1Gbps with WoL disabled, and each
> resume logged the link going down and coming back up. I also verified
> wakeup by magic packet and bringing the interface up after suspending
> with it down. I did not run kernel selftests.
> 
> Claude Code analyzed the source, wrote the patch and ran
> the build checks. Codex reviewed the patch, and both tools
> drafted versions of this description. I reproduced the bug, ran the
> hardware tests, reviewed the change and edited the description.
> 
> Fixes: 8a3c76523e44 ("r8169: add support for phylink")
> Signed-off-by: Ian Fyffe <kernel@fyffe.ca>
> ---
> The offending commit was identified by comparing the v7.3 and v7.4
> sources, not by bisecting. The kernel logs on my machine agree:
> about 20 resumes on v7.3 logged "Link is Up - 2.5Gbps/Full",
> while 13 resumes on v7.4-rc5 logged no link change at all.
> 
> On the unpatched kernel the interface stays operationally up across
> suspend, only the speed is affected. Restarting autonegotiation with
> "ethtool -r" does not restore the speed, and phylib then reports a
> downshift from 2.5Gbps to 100Mbps. If WoL is enabled, the link comes
> back at 2.5Gbps without the patch, but without any link change being
> logged.
> 
> All tests used the same RTL8125B (XID 641) and suspend to RAM (deep).
> The kernels were built from net at v7.4-rc6-298-gc4d02c5edb, and the
> patch also applies cleanly to current net.
> 
>                               Unpatched net       Patched net
>   WoL off, 2.5Gbps            100Mbps (2/2)       2.5Gbps (3/3)
>   WoL off, 1Gbps              100Mbps (1/1)       1Gbps (1/1)
>   WoL on, 2.5Gbps             2.5Gbps (2/2)       2.5Gbps (2/2)
> 
> Unpatched v7.4-rc7 also came back at 100Mbps (2/2).
> 
> With the patch, every resume with the interface up logged link down
> on suspend and link up at the original speed after resume. A magic
> packet woke the machine with WoL enabled and did not wake it with WoL
> disabled. dmesg showed no warnings, though the kernel was built
> without lockdep.
> 
> W=1 builds of r8169_main.o with allmodconfig and allyesconfig and
> checkpatch --strict were clean. I did not run sparse or test s2idle,
> hibernation, other chips or unplugging the cable during suspend.
> 
>  drivers/net/ethernet/realtek/r8169_main.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 1da64c6e39..2fddd0ffd0 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c
> @@ -5951,6 +5951,9 @@ static int rtl8169_suspend(struct device *device)
>  	struct rtl8169_private *tp = dev_get_drvdata(device);
>  
>  	rtnl_lock();
> +	/* mac_managed_pm is set, so phylib won't stop the PHY for us */
> +	if (netif_running(tp->dev))
> +		phylink_suspend(tp->phylink, false);
>  	rtl8169_net_suspend(tp);
>  	if (!device_may_wakeup(tp_to_dev(tp)))
>  		clk_disable_unprepare(tp->clk);
> @@ -5962,6 +5965,7 @@ static int rtl8169_suspend(struct device *device)
>  static int rtl8169_resume(struct device *device)
>  {
>  	struct rtl8169_private *tp = dev_get_drvdata(device);
> +	int ret;
>  
>  	if (!device_may_wakeup(tp_to_dev(tp)))
>  		clk_prepare_enable(tp->clk);
> @@ -5972,7 +5976,14 @@ static int rtl8169_resume(struct device *device)
>  	if (rtl_is_8116af(tp))
>  		rtl_lowpower_hidden_functions(tp->pci_dev);
>  
> -	return rtl8169_runtime_resume(device);
> +	ret = rtl8169_runtime_resume(device);
> +
> +	rtnl_lock();
> +	if (netif_running(tp->dev))
> +		phylink_resume(tp->phylink);
> +	rtnl_unlock();
> +
> +	return ret;
>  }
>  
>  static int rtl8169_runtime_suspend(struct device *device)
> 
> base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc

