Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902600;
	b=sNWT+Q7BNOLry5M/+OVYqwQAZ/R09LWD9hfzp2i7UIMHOfcFNYCxMkgfbYGrSZ7k9+43
	 mPYHCvGXONCuwGPdZPPd13RmAvwtLpVT/XII4LmeIbGgVExZpq3vGtTWQakaE20hsA9Cu
	 kjTEsPQgsV72NBOdV1hAei9nkdo8lW1Oq5UPcb8CR1O4/CZUjq+c9hH2C+tYglgXfZhCq
	 BhgqkjzKaYN+vDM8AdJGIi2xKKSyk/j5/XhtR8Rf9AAJVdEtBvtWEhZX/UjT/jv3tUT+H
	 3WZdwZ/BAAItbkTj5MQShz5J5A/MA/9WHe1q0KPKTcWZxACQ+s6Ku8/Gafd3S11l55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902600;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2EGp4+KNu/Iw9Vi0WUW/s1NHjrSYyjyU9ZxYFx+SO3A=;
	b=0BLIg6Y636zSEmkegdJNdW2unM8aXy8GVsbzyBs+WDgclb5wJvSNJUAaSYOtnDNN6pYO
	 5oAhxylG7eCRv7iBpspd8GG4/YniNvFj/OTpKarM8Ue9Hav0l1aiYmju1euosdbKIKw3v
	 wc0sVz25V5bHEVMHHDPbwfLZY0vpR6vzHyVpjCY59Tk/z05TWhuR21XVy98GUc8aRLow7
	 QrDE/AzVgMc0FQwUR3RAWXatgA0O6yCRmLmrPskTuETg9aZbsRtOMINl1xGpy6bNVqAch
	 p6cqxYdeXNV5ADcIH/U2mM6qdpIFb6+H9wXHfgW3LN0yzft2JgcZJPfwS8JPmFKOCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+juF3zl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0573D606A31A;
	Tue, 22 Dec 2026 01:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+juF3zl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D0E1F000D9;
	Tue, 22 Dec 2026 01:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797902599;
	bh=2EGp4+KNu/Iw9Vi0WUW/s1NHjrSYyjyU9ZxYFx+SO3A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n+juF3zl1I+rQ92CSdWIqfxwePM//q5i0h4bFwG4C8+VFJdaPaVJd4tjLx2wWrxaC
	 ZN+HGYNtOe5f+NQ7pO9SyMqFDa7HLryxY8QkM8pBGKkDk+7rYHr6mdBCbkt0u3RrRg
	 tFOcxmiRNG/fD8HXk8Fx3GppbdnT286jBdaD9G3E0MH7WpH4mqegd8mmLJeaG+U3sG
	 TQKYc0GofCAb4FrgaPTaM8T0Mo4Opxp73uP/QSAEPWlUTYtL/iTHWcI0ynricwvNKu
	 qNc/bC5bXDTnyfA9qTu2tLjHK1LS0uTBjmNkkBZcerGZzel6ZXdILNbLbYTUpqYt8n
	 scYaT8XOe6AEA==
Subject: Re: [PATCH net] r8169: suspend and resume phylink during system sleep
From: netdev-bot+sashiko@kernel.org
To: kernel@fyffe.ca
Cc: netdev@vger.kernel.org, regressions@lists.linux.dev, hkallweit1@gmail.com,
 nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, javen_xu@realsil.com.cn, briannorris@chromium.org,
 linux@leemhuis.info
Date: Tue, 22 Dec 2026 01:23:18 +0000
Message-ID: <179790259836.3133.15947515102040451419@kernel.org>
In-Reply-To: <20261218010636.260827-1-kernel@fyffe.ca>
References: <20261218010636.260827-1-kernel@fyffe.ca>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new ordering in rtl8169_suspend() stops the WoL speed-down
  from working on system suspend.
- [Medium] The fix restores the phylib stop/start pair, and so a
  config_aneg after the PHY reset, only for system sleep.

--

r8169: suspend and resume phylink during system sleep

This patch calls phylink_suspend() before rtl8169_net_suspend() in
rtl8169_suspend(). It also calls phylink_resume() after
rtl8169_runtime_resume() in rtl8169_resume(). Both calls only happen when
the interface is running. The goal is to fix links coming back at 100Mbps
after suspend to RAM on an RTL8125B, which started with the phylink
conversion.

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 1da64c6e39e26..2fddd0ffd0712 100644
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

[Severity: Medium]
When WoL is armed, does calling phylink_suspend() before
rtl8169_net_suspend() stop the WoL speed-down in rtl_prepare_power_down()
from working?

The r8169 phylink mac ops have no .mac_wol_set and mac_wol is passed as
false. So phylink_suspend() always takes the phylink_stop() -> phy_stop()
path. phy_stop() runs the state machine synchronously, and with the link
still up the PHY_HALTED case clears lp_advertising:

drivers/net/phy/phy.c:_phy_state_machine() {
    ...
	case PHY_HALTED:
		if (phydev->link) {
            ...
			linkmode_zero(phydev->lp_advertising);
		}
    ...
}

Only after that does the speed-down run:

rtl8169_net_suspend()
  rtl8169_down()
    rtl_prepare_power_down()
	if (device_may_wakeup(tp_to_dev(tp))) {
		phylink_speed_down(tp->phylink, false);
		rtl_wol_enable_rx(tp);
	}

phylink_speed_down() -> phy_speed_down() -> phy_speed_down_core() gets the
lowest common speed from phy_resolve_min_speed(). That function ANDs
lp_advertising with advertising. With lp_advertising cleared, it returns
SPEED_UNKNOWN and phy_speed_down() returns -EINVAL.
rtl_prepare_power_down() ignores that error.

With WoL enabled, phy_suspend() returns -EBUSY, so the PHY stays powered.
It then keeps its 2.5Gbps or 1Gbps link for the whole sleep instead of
dropping to the lowest common speed. In the tree before this patch,
phylink and phylib were still running when rtl_prepare_power_down() ran,
so lp_advertising was valid and the speed-down worked.

v7.3, before the phylink conversion, also called phy_stop() before
phy_speed_down(). So the speed-down was already broken there after commit
60f887b1290b, and this patch brings that behaviour back. The magic packet
test in the commit message checks wakeup and post-resume speed, so it
would not catch this.

There is a related inconsistency with this part of the commit message:

  "Pass false for mac_wol since r8169 handles WoL in
  rtl_prepare_power_down() and stopping link management did not prevent
  WoL before the conversion."

The phylink_suspend() kernel-doc says MAC-handled WoL should not bring the
link down. r8169 does handle WoL in the MAC (Config3/Config5 and
rtl_wol_enable_rx()), but it hard-codes mac_wol to false.

Could the speed-down be done before phylink_suspend()? Alternatively,
could mac_wol follow the armed WoL state?

[ ... ]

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

[Severity: Medium]
The commit message says "Runtime PM is not changed." The runtime PM
callbacks still run rtl8169_down() and rtl8169_up() with phylink and
phylib left running. Can the same reduced-speed link happen after a
runtime PM resume?

rtl8169_runtime_idle() schedules runtime suspend on a running interface
when carrier is off:

	if (!netif_running(tp->dev) || !netif_carrier_ok(tp->dev))
		pm_schedule_suspend(device, 10000);

rtl8169_runtime_suspend() then follows this chain:

rtl8169_net_suspend()
  rtl8169_down()
    rtl_prepare_power_down()
      phylink_speed_down()

With the link down, the speed bits in lp_advertising have already been
cleared. So phy_speed_down() fails early and never fills phydev->adv_old.

On replug, rtl8169_runtime_resume() -> rtl8169_up() -> rtl8169_init_phy()
runs:

	phy_init_hw(tp->phydev);
	phy_resume(tp->phydev);
	r8169_hw_phy_config(tp, tp->phydev, tp->mac_version);
	...
	/* We may have called phy_speed_down before */
	phy_speed_up(tp->phydev);

	genphy_soft_reset(tp->phydev);

phy_speed_up() does nothing because adv_old is empty. No phylink_start()
or phy_start() follows, so phy_config_aneg() never re-applies
phydev->advertising. Before commit 8a3c76523e44 this path always ended in
phy_start().

This is speculative. It is not confirmed that r8169_hw_phy_config() or
r8169_apply_firmware() actually change the advertisement registers.
Runtime D3hot keeps the PLL up, because rtl_set_d3_pll_down() sets
D3HOT_NO_PLL_DOWN and WAKE_PHY is armed. So the system-sleep symptom
might come from the D3cold PLL power-down instead. The link-up after
replug also goes through phy_mac_interrupt() and the phylink resolver.

Suppose the wrong advertisement after system sleep comes from the PHY
reset and reconfiguration in rtl8169_init_phy(). Would a running interface
then also come back below its advertised speed after the cable is
unplugged for more than 10 seconds and plugged back in?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010636.260827-1-kernel%40fyffe.ca
