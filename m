Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835336;
	b=zhgG+8DFp5M4hXgCNjDfXDF5OmkUDDpEmRJcsRU7R7TNZ7UtdtbKzzqkeDH8Xi+Su4xF
	 pVm9lE5+9J6vYnI/vSdowj1CpKu2F0WOuELORi142aics7B390B4fTpcwSpeBFh2QexIb
	 UVyiu1Wb/D1uCUgVgShUGxSddDRmmtdfJkoOVxxSOfI8adsBBdaM6knVk4dH7efdOvurK
	 YvXkY//iOAx4ns+JpXw+IBvaB6bUicnoNp9IEz4zKRJUP583a8fn8QXhH74jhtYd8I9Go
	 dz2wRbykaHD3T0HvoThCR/xovtVx9wssjXDFVtwZAx2QdM+22a1IYui/izQhKE5X2/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835336;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=MbpbY6OqI+YFx+WjfWavJ5apZ3+hDmZKx8ok1c3iaRA=;
	b=z6hjLD+nwQM1zlVmBqZJCIJwZYdrH/V/qwKOgkrYhu7KxeBDVrpIp4vAMr2ZnFzBRWzK
	 WfGP6+9KnkWiiW9beMGBoVBDDdgfMTzrznldJbQfrpF1DlbLiI9mTP/XmoWU2gbg9H+B5
	 NMpvbQpLbcpjg7v+kcwPjXnmuREkkecWjX8qIadX084RnnDqZYZvy5Yu7dwPBvG9PEVuD
	 faoZoQTPxoZfpkT/JM26dfkwb9duA9E+AkrdjG/TMJpNhsijynVOGn7vptowxYxO9T4CE
	 JcCgbt+HbjcP2QTwuHNTeiW0y7yQ2hnsZRG3HV4rOv9F6wAReIspA47gJAFy8lW0KdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=IHzBwmqf;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53293606A683
	for <regressions@lists.linux.dev>; Fri,  1 Jan 2027 20:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53293606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=IHzBwmqf
Received: from gentoosaurus.woody.pithed.org (bras-base-toroon0569w-grc-48-174-95-154-24.dsl.bell.ca [174.95.154.24])
	by mail.itperspective.ca (Postfix) with ESMTPSA id DE5FD7FE9B;
	Fri,  1 Jan 2027 15:28:47 -0500 (EST)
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
	stable@vger.kernel.org
Subject: [PATCH net v3 1/2] r8169: ignore link changes while the PHY is stopped
Date: Fri,  1 Jan 2027 15:28:40 -0500
Message-ID: <20270101202841.17175-2-kernel@fyffe.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101202841.17175-1-kernel@fyffe.ca>
References: <20270101202841.17175-1-kernel@fyffe.ca>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1798835328; bh=MbpbY6OqI+YFx+WjfWavJ5apZ3+hDmZKx8ok1c3iaRA=; h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding; b=IHzBwmqfc2h8lIZDVqs0FCjp5HPxkRJk91Jy4W5bFbrLnLSF/9v4eeiuhnFs9xt+zkNWl4eZ1Scof0FCEWVoWyQrKmrL/TBUrTNgn0/coWhs5+16pAKyryOBwIIDScXWS9Zd0XcDPe0OiPIILc9SpUX5VSEPVuyIZ51ONwVvbPo=

Prepare for halting the PHY during system sleep, which the next patch
does. On resume, interrupts are enabled before phy_start() runs, so a
link change can reach phylib while the PHY is still halted.

phylib's state machine then suspends the PHY. It drops phydev->lock
before it calls phy_suspend(), so phy_start() can resume the PHY in
between. With WoL disabled, that can leave the PHY powered down although
phylib considers it started, and the link stays down.

v7.3 had this window too, as rtl8169_up() enabled interrupts before
phy_start(). The current code doesn't halt the PHY during system sleep.

Check phy_is_started() before forwarding a link change to phylib.
phy_start() queues a fresh link check, so an interrupt received while
the PHY is halted isn't needed to establish the current link state.
Use the same helper in both interrupt handlers.

Sashiko reported this race in its review of v2. I haven't reproduced
the race. I tested both patches together on an RTL8125B, including
unplugging and reconnecting the cable while running and across system
sleep. The link came back at 2.5Gbps after reconnection.

Claude Code analyzed the source, wrote the patch and ran build checks.
Codex reviewed the code, helped draft this description and checked
the test logs. I ran the hardware tests.

Cc: <stable@vger.kernel.org> # 7.4.x
Signed-off-by: Ian Fyffe <kernel@fyffe.ca>
---
The interrupt handler reads the PHY state without taking phydev->lock.
This filters events while the PHY is halted on resume. It doesn't
drain an interrupt handler that already saw a started PHY before
phy_stop(). I haven't seen work queued by such a handler run late
enough to interfere with the next start.

 drivers/net/ethernet/realtek/r8169_main.c | 28 +++++++++++++----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index d68c4c9337..e964eb5926 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -5478,6 +5478,18 @@ static int rtl_rx(struct net_device *dev, struct rtl8169_private *tp,
 	return count;
 }
 
+static void rtl_link_change(struct rtl8169_private *tp)
+{
+	if (tp->phydev) {
+		/* phylib suspends a halted PHY, racing with phy_start() */
+		if (phy_is_started(tp->phydev))
+			phy_mac_interrupt(tp->phydev);
+	} else if (tp->sfp_mode) {
+		phylink_mac_change(tp->phylink,
+				   !!(RTL_R8(tp, PHYstatus) & LinkStatus));
+	}
+}
+
 static irqreturn_t rtl8169_interrupt(int irq, void *dev_instance)
 {
 	struct napi_struct *napi = dev_instance;
@@ -5497,13 +5509,8 @@ static irqreturn_t rtl8169_interrupt(int irq, void *dev_instance)
 		goto out;
 	}
 
-	if (status & LinkChg) {
-		if (tp->phydev)
-			phy_mac_interrupt(tp->phydev);
-		else if (tp->sfp_mode)
-			phylink_mac_change(tp->phylink,
-					   !!(RTL_R8(tp, PHYstatus) & LinkStatus));
-	}
+	if (status & LinkChg)
+		rtl_link_change(tp);
 
 	rtl_irq_disable(tp);
 	napi_schedule(napi);
@@ -5580,11 +5587,8 @@ static irqreturn_t rtl8169_interrupt_other(int irq, void *dev_instance)
 	struct rtl8169_private *tp = dev_instance;
 
 	rtl8169_clear_hw_isr(tp, MSIX_ID_VEC_MAP_LINKCHG);
-	if (tp->phydev)
-		phy_mac_interrupt(tp->phydev);
-	else if (tp->sfp_mode)
-		phylink_mac_change(tp->phylink,
-				   !!(RTL_R8(tp, PHYstatus) & LinkStatus));
+	rtl_link_change(tp);
+
 	return IRQ_HANDLED;
 }
 
