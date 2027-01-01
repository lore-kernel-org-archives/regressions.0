Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835336;
	b=i/RAiLqRvwrbHaJA6ChlS9fKe652SPd1MVMWV7dAGaBUYgdOl7Zb1m2hbFM2xSHgSJtH
	 aF1anYlIwW1lOAs+BG48pz5FTxbABAA3XMEqKGxLlzStpuXBbxueX8TWwCm1KvNhHSgnW
	 Y7nhy+Yqaz9jnlhjxwDqkGVtx/gqwR1BPjhgRFI/yocndnqlad4T0UkfgdtmZttbvqqHZ
	 2ELaJM+uTaTI/V2hfakhmdFmqalJYWwb0WnDRJumdf1R5nIG6e7NUryu5Zx/ue76SjDb1
	 UWMs3JObpILyxfozEYEmtC2x7gouwuSNGCALXdH9IKlS+liMpHwfm0+YD8vxYGBlXLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835336;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=dFuJ/vKJ+nOzmVcOktBD2P8Ky1W3+xSmjibGFfdnkeE=;
	b=dxCFDBJy46j58x1Q36PFqKbEQ5+c/U//JkF6LD+Ww5JC3xs0F6U0/pDqUjM8rsdVEpxr
	 Tx9ZDwI1TStfpdq3SeeO7uag4QjZ+HCnHSC4/oDsit+EZ8ezcMjfzhHR1p6R7MLkd2nqe
	 0ioC5isD7f2j0qR7oeovHoKMNjD5T5adw7Ef3GsSq/Bh0jOLSBJB/xmitTrKpb3rseE6/
	 /8cpLGkoBhFOel93Jih14zhVXejqCDfBnarUtrLDICSRS2ZIXvKx4ShnAfinvt68O/Ay2
	 rohOE45fZH68+YaUgUsX+klIHzQL7NUKgB8YAm3AG38TiZqemwMUwIL6iUOe6VUV/AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=xSi5M0bc;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53254606A31F
	for <regressions@lists.linux.dev>; Fri,  1 Jan 2027 20:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53254606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=xSi5M0bc
Received: from gentoosaurus.woody.pithed.org (bras-base-toroon0569w-grc-48-174-95-154-24.dsl.bell.ca [174.95.154.24])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 3DB0D7FEE7;
	Fri,  1 Jan 2027 15:28:45 -0500 (EST)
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
Subject: [PATCH net v3 0/2] r8169: fix slow link after system suspend
Date: Fri,  1 Jan 2027 15:28:39 -0500
Message-ID: <20270101202841.17175-1-kernel@fyffe.ca>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1798835327; bh=dFuJ/vKJ+nOzmVcOktBD2P8Ky1W3+xSmjibGFfdnkeE=; h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding; b=xSi5M0bcdbMoJA98/2ro1o/LovtaRh5em0JoOusbG/eGSh1XVXy4ojy9oKn9OLqF5D+XtQjE/SQR3XnSnZCHoOowPGRhvwzpXWeezjV0M07Pt80Pc6j9cDSMz2xnZ8pBt1qB9PpAO4vBgmqXMk4QLSCQmQQw8zI+0yrZwOvtBdw=

With Wake-on-LAN disabled, a 2.5Gbps or 1Gbps link on my RTL8125B
comes back at 100Mbps after suspend to RAM. The phylink conversion
removed the PHY restart that restored the advertisement on resume.

Patch 2 restores the restart for system sleep. That leaves the PHY
halted when the MAC enables interrupts on resume, so patch 1 first
guards against forwarding link changes in that window. Please keep
the two patches together when backporting.

I tested the series on net a3aa9c4fb3 with an RTL8125B. All 13
suspend-to-RAM cycles passed. These included five at 2.5Gbps with WoL
disabled, three with WoL enabled, a magic-packet wake, two cable
disconnect tests, one with the interface down and one at 1Gbps.
The switch showed 10Mbps during sleep with WoL enabled and after
poweroff. A magic packet also powered the machine back on.

Before the first system suspend I checked cable removal and reconnection
both with power/control set to on and with it set to auto. In the
latter case the device went from suspended to active on reconnection
and the link came back at 2.5Gbps.

CONFIG_PROVE_LOCKING and CONFIG_DEBUG_ATOMIC_SLEEP were enabled.
debug_locks stayed at 1 and I saw no warnings from these paths.
I didn't run the networking selftests.

One question for reviewers concerns DASH. After enabling WoL and then
disabling it, ethtool can clear wol_enabled even on a DASH adapter.
With this series, system suspend can then power down the PHY,
as in v7.3. I don't have DASH hardware to check the effect on management
traffic. Would you prefer the flag handling fixed separately?

Claude Code wrote the patches. Sashiko identified the resume race
during review of v2. Claude and Codex helped with review and drafting,
and Codex checked the test logs. I reproduced the regression and ran
the hardware tests.

Changes since v2:
 - Split out the link interrupt check as patch 1 (Sashiko).
 - Move WoL speed reduction after interrupt masking in runtime suspend
   and shutdown (Sashiko).
 - Hold RTNL across rtl8169_runtime_resume() and phylink_resume() on
   system resume (Sashiko).
 - Explain why mac_wol is false and why runtime resume is unchanged.

v2: https://lore.kernel.org/netdev/20261223024427.8663-1-kernel@fyffe.ca/
v1: https://lore.kernel.org/netdev/20261218010636.260827-1-kernel@fyffe.ca/

Ian Fyffe (2):
  r8169: ignore link changes while the PHY is stopped
  r8169: suspend and resume phylink during system sleep

 drivers/net/ethernet/realtek/r8169_main.c | 61 +++++++++++++++++------
 1 file changed, 45 insertions(+), 16 deletions(-)

