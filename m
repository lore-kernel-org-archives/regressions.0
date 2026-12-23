Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993905;
	b=ERfF+oBoc0K8Q/YrsLWNWrfkpzmcMtHxfpC3BSvyAaxhUHQ3X6NyRa0p3KO0GwGQNUrk
	 XKeFS9dEdbZwFXoVZK2rIiMY8dvvfRmM7vuGe2Szr3oviBGk+sx+4h3uiW6gFtOJmX8Sr
	 7PVpVNfL1dek85+lfwO1e22xFhVpVABz92C4QuygvT3L4bEoHBOHrxMU54/x+rdX21UFj
	 0quuy9c2BlUhftbzINYsBlPQAQDC3MHBVPkb58JjXDWcZqYlCKy+kQTPgNM8IcAY8bh8Q
	 QXRO4TlNfwLHwoPsdm/JjPAOfyAeX3iw1Q7MKeQ8tUFmfX/f54Cvln+N5Ioc/04nzyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993905;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=yyOfhtsDmMiLdq2i+IwRis3lA1jItJ33izO0goYOxXQ=;
	b=wSWwA2Oc1sijnsR4K9wBUjcin81cCUkS4jpUE70ialMTEoPOxqxmKyjD+tsJcM5FWsNq
	 4rFNqTJGzsFDk5KW07sH/bTJjtCxm9Tu5enrqKJOMUl0qpv6lm2cavfrGdbkwrTazYwxo
	 MpPrzFlMme5vPE74CbFtA9S/HnoZNp7VTK4W5yq95Duquo7yj/JARujk97IjXwRemkI9V
	 NLhbbrzu2lzgoBA+eQ8gHTWqNX7KtBkgJNZoHlcOpF9uY7lgUthrj85uWWxvzvce4Svjh
	 StNqev0n/LNwoQwW2+LE9paqA0Yzscrrf7BoBMS3vfe4jNWewq7NIGbkSx1OwdYS13Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=Oq9XgXyO;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EE6D606A333
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 02:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE6D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=Oq9XgXyO
Received: from gentoosaurus.woody.pithed.org (bras-base-toroon0569w-grc-50-184-147-187-18.dsl.bell.ca [184.147.187.18])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 300AD80060;
	Tue, 22 Dec 2026 21:45:03 -0500 (EST)
From: Ian Fyffe <kernel@fyffe.ca>
To: netdev@vger.kernel.org,
	regressions@lists.linux.dev
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Javen Xu <javen_xu@realsil.com.cn>,
	Brian Norris <briannorris@chromium.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Ian Fyffe <kernel@fyffe.ca>,
	stable@vger.kernel.org
Subject: [PATCH net v2] r8169: suspend and resume phylink during system sleep
Date: Tue, 22 Dec 2026 21:44:27 -0500
Message-ID: <20261223024427.8663-1-kernel@fyffe.ca>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1797993903; bh=yyOfhtsDmMiLdq2i+IwRis3lA1jItJ33izO0goYOxXQ=; h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding; b=Oq9XgXyOJjvr//cO1aKpBQ1Cy2m7Zp4yEm1OGDwuCl147Dq3YApG7oE1QiBO9Y+BoSuyC9zPsLhv+6/FZ+N9OlYNHHdZeR1EwmMl/ssEGzRrwQX3rnLi1RR2aeQ27HKZySPiOYQoIRH3yTgUHrc+ULUCAxiRyQ15z20bBhAmcZ0=

I noticed SMB transfers topping out at about 12 MB/s after resume on an
RTL8125B. With Wake-on-LAN disabled, a link that was up at 2.5Gbps
before suspend to RAM comes back at 100Mbps, and no link change is
logged across the resume. A 1Gbps link drops to 100Mbps the same way. I
reproduced this on v7.4, net and net-next, and on a second machine
running Ubuntu's 7.0 kernel, which has the phylink conversion
backported.

After resume, mii-tool shows that the PHY only advertises 10Mbps and
100Mbps modes, although the link partner still offers 1000baseT-FD.
mii-tool can't show 2.5Gbps, but that mode appears to be lost too, as
the link doesn't come up at that speed. ethtool still lists the faster
modes because it reports phylib's copy. Setting the advertisement again
with ethtool restores 2.5Gbps without taking the interface down.

Before commit 8a3c76523e44 ("r8169: add support for phylink"),
rtl8169_down() called phy_stop() and rtl8169_up() called phy_start(),
which makes phylib write the advertisement back to the PHY. These
functions run during system suspend and resume also. The phylink
conversion moved the stop and start calls to the close and open paths,
so with WoL disabled, nothing restores the advertisement on resume. And
since r8169 sets mac_managed_pm, phylib doesn't do it either.

Call phylink_suspend() and phylink_resume() during system sleep if the
interface is running. As in v7.3, this stops the PHY before shutting
down the MAC.

Stopping the PHY clears the link partner's advertisement, which
phylink_speed_down() needs to reduce the link speed for WoL. Move that
call out of rtl_prepare_power_down() so that it runs before phylink is
stopped. Runtime suspend and shutdown still reduce the speed. Closing
the interface no longer tries to, because phylink was already stopped
there and the call had no effect.

Pass false for mac_wol even with WoL armed. The PHY is reset on resume,
so it needs the full restart. With mac_wol set, phylink restored the old
link state instead, and the carrier stayed up after the cable was pulled
during sleep. The PHY stays powered for WoL because phy_suspend() leaves
it alone while wol_enabled is set.

With this patch, the RTL8125B comes back at 2.5Gbps with WoL disabled
and enabled, and a 1Gbps link comes back at 1Gbps. With WoL enabled, the
link drops to 10Mbps during sleep and a magic packet still wakes the
machine, both from sleep and from poweroff. If the cable is pulled
before or during sleep, the link returns at 2.5Gbps once it is plugged
back in. I also checked suspending with the interface down and bringing
it up afterwards. A kernel with CONFIG_PROVE_LOCKING and
CONFIG_DEBUG_ATOMIC_SLEEP enabled showed no warnings from this code. I
did not run the networking selftests, as they don't appear to cover
suspend.

Claude Code analyzed the source, wrote the patch and ran the build
checks. Codex and Claude also reviewed it and drafted parts of this
description. I reproduced the bug, ran the hardware tests, reviewed the
change and edited the description.

Fixes: 8a3c76523e44 ("r8169: add support for phylink")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Fyffe <kernel@fyffe.ca>
---
v2:
 - Do the WoL speed-down before stopping phylink. In v1 it ran after,
   so the link stayed at full speed during sleep (Sashiko).
 - Explain why the link drops to 100Mbps. v1 said both ends still
   advertise 2.5Gbps, but that came from ethtool, which doesn't read
   the PHY.
 - Explain why mac_wol is false.

I couldn't reproduce the slow link after a runtime resume, so v2 doesn't
restart the PHY there.

v1: https://lore.kernel.org/netdev/20261218010636.260827-1-kernel@fyffe.ca/

 drivers/net/ethernet/realtek/r8169_main.c | 30 ++++++++++++++++++++---
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index 0d51ac9123..4aa5075765 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -3001,10 +3001,8 @@ static void rtl_prepare_power_down(struct rtl8169_private *tp)
 	    tp->mac_version == RTL_GIGA_MAC_VER_33)
 		rtl_ephy_write(tp, 0x19, 0xff64);
 
-	if (device_may_wakeup(tp_to_dev(tp))) {
-		phylink_speed_down(tp->phylink, false);
+	if (device_may_wakeup(tp_to_dev(tp)))
 		rtl_wol_enable_rx(tp);
-	}
 }
 
 static void rtl_set_tx_config_registers(struct rtl8169_private *tp)
@@ -5923,6 +5921,16 @@ rtl8169_get_stats64(struct net_device *dev, struct rtnl_link_stats64 *stats)
 	pm_runtime_put_noidle(&pdev->dev);
 }
 
+/*
+ * Reduce the link speed for WoL. Must run before phy_stop(), which clears
+ * the link partner's advertisement that phy_speed_down() needs.
+ */
+static void rtl_wol_speed_down(struct rtl8169_private *tp)
+{
+	if (netif_running(tp->dev) && device_may_wakeup(tp_to_dev(tp)))
+		phylink_speed_down(tp->phylink, false);
+}
+
 static void rtl8169_net_suspend(struct rtl8169_private *tp)
 {
 	netif_device_detach(tp->dev);
@@ -5951,6 +5959,10 @@ static int rtl8169_suspend(struct device *device)
 	struct rtl8169_private *tp = dev_get_drvdata(device);
 
 	rtnl_lock();
+	rtl_wol_speed_down(tp);
+	/* mac_managed_pm is set, so phylib won't stop the PHY for us */
+	if (netif_running(tp->dev))
+		phylink_suspend(tp->phylink, false);
 	rtl8169_net_suspend(tp);
 	if (!device_may_wakeup(tp_to_dev(tp)))
 		clk_disable_unprepare(tp->clk);
@@ -5962,6 +5974,7 @@ static int rtl8169_suspend(struct device *device)
 static int rtl8169_resume(struct device *device)
 {
 	struct rtl8169_private *tp = dev_get_drvdata(device);
+	int ret;
 
 	if (!device_may_wakeup(tp_to_dev(tp)))
 		clk_prepare_enable(tp->clk);
@@ -5972,7 +5985,14 @@ static int rtl8169_resume(struct device *device)
 	if (rtl_is_8116af(tp))
 		rtl_lowpower_hidden_functions(tp->pci_dev);
 
-	return rtl8169_runtime_resume(device);
+	ret = rtl8169_runtime_resume(device);
+
+	rtnl_lock();
+	if (netif_running(tp->dev))
+		phylink_resume(tp->phylink);
+	rtnl_unlock();
+
+	return ret;
 }
 
 static int rtl8169_runtime_suspend(struct device *device)
@@ -5986,6 +6006,7 @@ static int rtl8169_runtime_suspend(struct device *device)
 
 	rtnl_lock();
 	__rtl8169_set_wol(tp, WAKE_PHY);
+	rtl_wol_speed_down(tp);
 	rtl8169_net_suspend(tp);
 	rtnl_unlock();
 
@@ -6002,6 +6023,7 @@ static void rtl_shutdown(struct pci_dev *pdev)
 	struct rtl8169_private *tp = pci_get_drvdata(pdev);
 
 	rtnl_lock();
+	rtl_wol_speed_down(tp);
 	rtl8169_net_suspend(tp);
 	rtnl_unlock();
 

base-commit: 3c6ab409dff7480e596f2d1e1e5e29bd583e2d26
-- 
2.56.1

