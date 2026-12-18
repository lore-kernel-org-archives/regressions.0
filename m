Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556015;
	b=tHH+jF6hZMjmRsg3E2WBC5v2EYVGEAKkvegdpLwc/HqvI01Fx2phDqF+1ru98bq0Uykc
	 7eEONZUhlfC0/GR4bZgYXXIQBk5fQ9US3GP0PJ+KKbGx7f+idHOBavIDSUY0ioqpXy/1S
	 9FRzOTcIh7vRbMsIkRPBkOZuOwunBOU3bLnw2x01ZMJ19XEn6XLyHgp0iCTY5/IjyuFkj
	 qj5coJxaRJJvuvVnVKHKo1aL2fwOHq6iKLv/aLsIh2NyqoQftrsYEoZRDWSiPsHw2LPKa
	 CDQUmYdLPEzpGK0IZc47Kexf5vvrOKAhHdgjG3hxDyTCH8EzrJsoxmJ5iwSG49hE+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556015;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=DJuNcD/nkWlOrA0Ms9g8BYaVXPqt5CKrfjTfpepL0Zk=;
	b=gCAG6umeRHgzcoh20WaG50z2GrN26FXTULgOscc/7jwBYhOoVynlz1anzg2shAkVLuZQ
	 qWT8COpqVwmqdnXvXLguFsWjJleqDWmxxTAdXuHNTQHcfwbIedS/cJMnJsg/6K+KppkP0
	 vEQBun/w6UMNgJDbgsl6mBfTkHi1rdwVHcuEt6IfhQEDhfX2ftLNIOYzKvti9rGo6P1a8
	 PVhYKxwv0J5tTZ7lSwKQEF6uxZIYrM18Wwzd+x2DAjtRgEt0VsW7teGFAMBz7UyWGGGCj
	 wjbB1gI54FwK2f6o7EMjItZS6QE265Yauuv/Kb1kDogywRxLg0XPdf2kh5tF8wjSm0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b="QlkItBL/";
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73847606A32C
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 01:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73847606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=QlkItBL/
Received: from gentoosaurus.woody.pithed.org (bras-base-toroon0569w-grc-50-184-147-187-18.dsl.bell.ca [184.147.187.18])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 13E708000C;
	Thu, 17 Dec 2026 20:06:43 -0500 (EST)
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
	Ian Fyffe <kernel@fyffe.ca>
Subject: [PATCH net] r8169: suspend and resume phylink during system sleep
Date: Thu, 17 Dec 2026 20:06:36 -0500
Message-ID: <20261218010636.260827-1-kernel@fyffe.ca>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1797556006; bh=DJuNcD/nkWlOrA0Ms9g8BYaVXPqt5CKrfjTfpepL0Zk=; h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding; b=QlkItBL/eR13U/HhCwZ/gEc7vFwUvoYmjQJ7EUyAE12I3Fax4d1mzkdXzjW69JlnFu6ahLxAXsvCoHdOHCgXy0wBKRv7CLFIZC4uLQaFwspq7eEZaStXV8kusse6sXgtJ73t3tu9XKB/L2NzpDouOshb1yoNrsEqpYZoI26cKaM=

I noticed SMB transfers topping out at about 12 MB/s after resume on
an RTL8125B. With Wake-on-LAN disabled, a link that was up at 2.5Gbps
before suspend to RAM comes back at 100Mbps, even though both ends
still advertise 2.5Gbps. No link change is logged across the resume.
Bringing the interface down and up restores the original speed. I
reproduced this on v7.4-rc7 and net, and on net also with a 1Gbps
link, which drops to 100Mbps the same way.

Before commit 8a3c76523e44 ("r8169: add support for phylink"),
rtl8169_down() stopped the PHY and rtl8169_up() started it again.
These functions also run during system suspend and resume. The
conversion moved link management to the close and open paths, leaving
phylink running across system sleep.

Since r8169 sets mac_managed_pm, phylib does not stop the PHY on its
own. On resume rtl8169_init_phy() resets the PHY while phylink still
has its pre-suspend link state. Why the link ends up at 100Mbps in
particular is unclear.

Suspend phylink before shutting down the device and resume it after
bringing the device back up, provided the interface is running. Pass
false for mac_wol since r8169 handles WoL in rtl_prepare_power_down()
and stopping link management did not prevent WoL before the
conversion. Runtime PM is not changed.

With the fix, the RTL8125B came back at its original link speed after
suspend to RAM at both 2.5Gbps and 1Gbps with WoL disabled, and each
resume logged the link going down and coming back up. I also verified
wakeup by magic packet and bringing the interface up after suspending
with it down. I did not run kernel selftests.

Claude Code analyzed the source, wrote the patch and ran
the build checks. Codex reviewed the patch, and both tools
drafted versions of this description. I reproduced the bug, ran the
hardware tests, reviewed the change and edited the description.

Fixes: 8a3c76523e44 ("r8169: add support for phylink")
Signed-off-by: Ian Fyffe <kernel@fyffe.ca>
---
The offending commit was identified by comparing the v7.3 and v7.4
sources, not by bisecting. The kernel logs on my machine agree:
about 20 resumes on v7.3 logged "Link is Up - 2.5Gbps/Full",
while 13 resumes on v7.4-rc5 logged no link change at all.

On the unpatched kernel the interface stays operationally up across
suspend, only the speed is affected. Restarting autonegotiation with
"ethtool -r" does not restore the speed, and phylib then reports a
downshift from 2.5Gbps to 100Mbps. If WoL is enabled, the link comes
back at 2.5Gbps without the patch, but without any link change being
logged.

All tests used the same RTL8125B (XID 641) and suspend to RAM (deep).
The kernels were built from net at v7.4-rc6-298-gc4d02c5edb, and the
patch also applies cleanly to current net.

                              Unpatched net       Patched net
  WoL off, 2.5Gbps            100Mbps (2/2)       2.5Gbps (3/3)
  WoL off, 1Gbps              100Mbps (1/1)       1Gbps (1/1)
  WoL on, 2.5Gbps             2.5Gbps (2/2)       2.5Gbps (2/2)

Unpatched v7.4-rc7 also came back at 100Mbps (2/2).

With the patch, every resume with the interface up logged link down
on suspend and link up at the original speed after resume. A magic
packet woke the machine with WoL enabled and did not wake it with WoL
disabled. dmesg showed no warnings, though the kernel was built
without lockdep.

W=1 builds of r8169_main.o with allmodconfig and allyesconfig and
checkpatch --strict were clean. I did not run sparse or test s2idle,
hibernation, other chips or unplugging the cable during suspend.

 drivers/net/ethernet/realtek/r8169_main.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index 1da64c6e39..2fddd0ffd0 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -5951,6 +5951,9 @@ static int rtl8169_suspend(struct device *device)
 	struct rtl8169_private *tp = dev_get_drvdata(device);
 
 	rtnl_lock();
+	/* mac_managed_pm is set, so phylib won't stop the PHY for us */
+	if (netif_running(tp->dev))
+		phylink_suspend(tp->phylink, false);
 	rtl8169_net_suspend(tp);
 	if (!device_may_wakeup(tp_to_dev(tp)))
 		clk_disable_unprepare(tp->clk);
@@ -5962,6 +5965,7 @@ static int rtl8169_suspend(struct device *device)
 static int rtl8169_resume(struct device *device)
 {
 	struct rtl8169_private *tp = dev_get_drvdata(device);
+	int ret;
 
 	if (!device_may_wakeup(tp_to_dev(tp)))
 		clk_prepare_enable(tp->clk);
@@ -5972,7 +5976,14 @@ static int rtl8169_resume(struct device *device)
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

base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc
-- 
2.56.1

