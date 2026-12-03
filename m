Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796341838;
	b=Nld5INSStkSHYCwPx/Ulq+/UUC9WezDifPhsrffTbs/JVcZ6kK6n6hNA/DO1cugY+yge
	 y/boAWhrswbtBbLpGtpYcAMLXX8E85gYKR7uwEZThJ1O+ELmg2acWRuftx1wfe+pQjj9Y
	 k3/ouWqa7V4lVy++DoWnRP1UVC9clRSAAdlfTDYZR/1Y4EuhQoZYUXAAncIY27iJ6u7Np
	 bg5xYPafxgGgIBXJwSk0T30K3aEaZ2NF2nCv7TxG1vcPVByNcLXDeF8NR0xdqwkSQ1C5t
	 69xMZyA476ONzodbNbyhnV7UFQlmwOm4bikJGIViKV5Ua353iQKrasUz1yQNWzAfCsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341838;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3DSHwYw0RKMW3xniK5DzWaHQDbyJn/rbYO9aKtNodGk=;
	b=3LUxUZYDXAOx9CceRzy4YKSM1qK5pQqUrdh+Nr7vkWC/Z8EzR/C1LB01k3WgUX9VWlQK
	 45y7ufEbPr1ktqaOn+T7+/zEMULDpyTaSEus6BVDn0ArdghAw7se5s0HnbP4AQEHQYd2t
	 /iMNPBJbm0Rxpu1GAansJy6HP3Nt9rvQxtwNkzFuO+MK7tvPnqVpbhvfqfBfVEwn7eVCx
	 MRCP0e2vmqLeCutcnjqoeB9Xz+f1pq6yU0g5mELGAhVuqAX+eNKM4NWKCqlw1ticTVqmD
	 IFDOJfREYunC+TWQl5ZaIkf+aSMnkfnF3rIrVA9c/O9+hzq8fHeuj/94zqw2fFn5e5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsIjPYKa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57B8606A322
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 23:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsIjPYKa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796341838;
	b=GPNoghpxOWSzcQr1BqZyXwM7BoHAWobhsFJZlVGnVyOy0bf1dDSbVMCIQN3Q9unOze++
	 2L31eSqUEFJi3QY719mzMAKxrWy1wArBUUd7JZInIkAlOeuVSctnCHaNrWMgxghRB9tDZ
	 8pw/mSOMfkaRC5Lmg4xP1e+gwsKNs0rUcRl7COKaSbjUA9ztuL/5CctBmsSvW7F7GAFNv
	 4/fCBGBzpcs+yJNASfStCVuGR67rrr3BWZTooSaBkbCRuvOLIrkFhUdrHeI1NYZqMRBh9
	 a0hdPkG805Vg0O9fv4FLJSXdpD8mxm10YDvsYNtG6/brAC69fVNBfPow+7ViiAl/3cQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796341838;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3DSHwYw0RKMW3xniK5DzWaHQDbyJn/rbYO9aKtNodGk=;
	b=0CJ5OTiShuX1W75u6KJfflPu/YVGdHNzmxgt8zbMUkU7vy9x8d1zak8DZ63XlhxRfXut
	 LJdqCTldaenj8JaYdWcGA06Wn3feKZBSl0opv7xqY2pPfnrNbBFbGe8koNeD7KNtBBIQP
	 hiNJofEMUEZkW8uQwdbSNlijLTb00i7uk6F4CaN+BK0zn2Ic6e4CLpKdAB7Zr4kcfuyJf
	 qubnrVryXu5IH7e6LfoJ+mcOvH6ATbpGnXZjLdaYmT78PgThYNAu17rnGvr10wKxo7LXs
	 KkBrnXuRsX6Z/TGMmQom5XrC26Dvp36hkUe59Jrt624hn/93GMBp50mr2uLLLCwKalw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 656301F000CE;
	Thu,  3 Dec 2026 23:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796341838;
	bh=3DSHwYw0RKMW3xniK5DzWaHQDbyJn/rbYO9aKtNodGk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JsIjPYKayQKQNos3MoiO/lgmvLLJnyecNyxnK3pBB+SpXCP1LBb3eKOWiirpsJeNi
	 mp3FSPHzjcKO2ODnPQBRSO7Fm/M59ce4PbLUHY9zF50nUseehWn9Wi0WalVl890HRw
	 NIBuKpAfHBUFb8drLRWRMDZwjiEopZ6rgniFawjc7bzdeQSeNSH2rawuSbX5QYSRiz
	 DjJGJG3aRnwPD/Nj0pOxp8WVtdfyBqXKAyoJrHDKFJFyga1OSlCoapqcloJK5L+24V
	 0siTytjt3AIBFBRCLZDMgwszH69VTBfgVcHKNKjWZr7OiNO5ljb9xyuV1QJMdra6lD
	 eGOY8RpbSLr9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BACE341341;
	Thu,  3 Dec 2026 23:50:36 +0000 (UTC)
From: Kameron Markham via B4 Relay <devnull+kameron.markham.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 15:50:28 -0800
Subject: [PATCH RFC] x86/PCI: Reserve the BIOS-hidden Wellsburg PCH thermal
 BAR
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-wellsburg-tbar-rfc-v1-1-ef8035ff69cc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEMAEmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3fLUnJzipNKidN2SpMQi3aK0ZN1kc3PTJDOzNEszEwsloMaCotS
 0zAqwodFKQW7OSrEQweLSpKzU5BKQcUq1tQDiBC9lewAAAA==
X-Change-ID: 20261203-wellsburg-tbar-rfc-c775b66f9648
To: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: regressions@lists.linux.dev
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796341834; l=8859;
 i=kameron.markham@gmail.com; s=kameron-wsl; h=from:subject:message-id;
 bh=3CD8Qae+w36bwgCYruIDVVrtNqZOLBJf+U2rPvBL6Ok=;
 b=OH4QbFSwwmnp1ZZmVAhAz6QbpMu0UA5PHFvGfMfbngum/djxevNe6BwtBtUa71iKszkignvnB
 PesRD4cGzNXCPYMKAktXr6I2VUMKgSzVYY+SKTfV7w7YJb7tdFI0Bg3
X-Developer-Key: i=kameron.markham@gmail.com; a=ed25519;
 pk=L2HWL2ipoxbiQNcyRjFYout0zPIWDXvYaMwgw7T8G1Q=
X-Endpoint-Received: by B4 Relay for kameron.markham@gmail.com/kameron-wsl
 with auth_id=1470
X-Original-From: Kameron Markham <kameron.markham@gmail.com>
Reply-To: kameron.markham@gmail.com
Content-Transfer-Encoding: 7bit

From: Kameron Markham <kameron.markham@gmail.com>

On Intel Wellsburg (C610/X99) platforms the BIOS can hide the PCH
thermal function (D31:F6) by setting the TTD bit in the Function
Disable register (RCBA + 0x3418, bit 24) after it has programmed the
thermal BAR through TBARB (D31:F6 config offset 0x40). The function
then no longer responds to configuration cycles, but the PCH keeps
decoding the 4 KiB TBARB range. Neither E820 nor ACPI reports that
range, so Linux treats it as free and may assign a PCI BAR on top of it.

On a Dell PowerEdge R730 the TBARB range is the first aligned address
above the firmware's own assignments in the host bridge window
(0x92200000 with SR-IOV Global Enable disabled, 0x92600000 with it
enabled). When the PCI core reassigns the window of the I350 root port
(00:1c.4) there, as the second assignment pass made reachable by
commit 96336ec70264 ("PCI: Perform reset_resource() and build fail
list in sync") does, the platform resets as soon as igb probes the
I350. The edge-aware placement in "PCI: Place resources to either edge
of the window" avoids the range for the default layout only because
the other edge has slightly less alignment slack; with a 2 MiB-aligned
window (pci=resource_alignment=21@pci:8086:1521) the window and the
I350 BAR are still placed on the TBARB range and the platform resets
the same way.

Add an early fixup on the Wellsburg LPC bridge that briefly clears TTD,
reads TBARB from D31:F6, restores the Function Disable register and
inserts the TBARB range into iomem_resource as a busy resource, so the
PCI core never assigns anything there.

Fixes: 96336ec70264 ("PCI: Perform reset_resource() and build fail list in sync")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222253
Signed-off-by: Kameron Markham <kameron.markham@gmail.com>
---
Notes for reviewers (not part of the changelog):

- RFC as requested by Mario Limonciello, for possibly rolling into
  Ilpo's resource placement series. Based on superm1/genoa-mess
  (35c9c60ea8c1), which carries that series.

- Tested on a Dell PowerEdge R730 (Wellsburg LPC 8086:8d44), legacy
  BIOS boot, PXE RAM boots with the serial console captured:

    SR-IOV Global Enable disabled (the configuration that resets):
      no options: TBARB [mem 0x92200000-0x92200fff] reserved, the
        second pass puts 00:1c.4 at 0xc7c00000, igb up
      pci=resource_alignment=21@pci:8086:1521: reserved, 00:1c.4
        placed at 0xc7200000, igb up. Without this patch the same
        command line on the same branch places 00:1c.4 at 0x92200000
        and the platform resets when igb probes.
    SR-IOV Global Enable enabled:
      no options: TBARB [mem 0x92600000-0x92600fff] reserved, igb up
      pci=resource_alignment=21@pci:8086:1521: boots (no second pass
        in this configuration)

  In every boot an initramfs probe read TBARB directly from the PCH
  and found no other /proc/iomem entry overlapping it.
  checkpatch --strict is clean and the file builds without W=1
  warnings.

- Not tested: other Wellsburg boards or BIOS versions, UEFI boot, and
  other Wellsburg revisions. The X99 datasheet says a function
  disabled through FD needs a reset to be re-enabled; on this PCH,
  clearing TTD makes D31:F6 config space readable immediately and
  setting it again hides it. The fixup restores the original FD value,
  reads it back and warns on a mismatch; it does nothing when TTD is
  clear or TBARB is not enabled.

- Open questions: whether arch/x86/pci/fixup.c is the right home
  (it maps RCBA and must run before 00:1f.6 would be scanned), and
  whether a DMI restriction is wanted.

- This is a regular bug, not a security issue: a platform reset
  caused by PCI resource placement at boot.

- Tool use, per Documentation/process/generated-content.rst: the first
  version of the fixup was generated by OpenAI Codex (gpt-6.1-sol) from
  a description of the hardware probe results; Claude (Anthropic),
  running in Claude Code and driven by the submitter, revised it (one
  class fixup instead of per-ID entries), wrote the changelog and these
  notes, and ran the builds and the test boots on the hardware. The
  submitter reviewed the change and the test logs.
---
 arch/x86/pci/fixup.c | 126 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index 795d81c7a4de..0790114a068a 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -6,13 +6,139 @@
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/dmi.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
 #include <linux/pci.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
 #include <linux/suspend.h>
 #include <linux/vgaarb.h>
 #include <asm/amd/node.h>
 #include <asm/hpet.h>
 #include <asm/pci_x86.h>
 
+#define WBG_LPC_FIRST		0x8d40	/* Wellsburg (C610/X99) LPC device IDs */
+#define WBG_LPC_LAST		0x8d5f
+#define WBG_RCBA			0xf0
+#define WBG_RCBA_ENABLE		BIT(0)
+#define WBG_RCBA_BASE		0xffffc000
+#define WBG_FD			0x3418
+#define WBG_FD_TTD		BIT(24)
+#define WBG_THERMAL_DEVFN	PCI_DEVFN(31, 6)
+#define WBG_THERMAL_TBARB	0x40
+#define WBG_THERMAL_TBARB_ENABLE	BIT(0)
+
+/*
+ * FD.TTD hides config space, but the BIOS thermal BAR keeps decoding.
+ * Read TBARB, not the OS BAR at 0x10, which may be unprogrammed.
+ */
+static bool wellsburg_read_hidden_tbarb(struct pci_dev *dev, u32 *lo, u32 *hi)
+{
+	void __iomem *fd_reg;
+	u32 rcba, fd, restored, id;
+	int ret;
+
+	if (pci_read_config_dword(dev, WBG_RCBA, &rcba) ||
+	    PCI_POSSIBLE_ERROR(rcba) || !(rcba & WBG_RCBA_ENABLE) ||
+	    !(rcba & WBG_RCBA_BASE))
+		return false;
+
+	fd_reg = ioremap((rcba & WBG_RCBA_BASE) + WBG_FD, sizeof(u32));
+	if (!fd_reg) {
+		pci_warn(dev, "can't map Wellsburg function disable register\n");
+		return false;
+	}
+
+	fd = readl(fd_reg);
+	if (PCI_POSSIBLE_ERROR(fd) || !(fd & WBG_FD_TTD)) {
+		iounmap(fd_reg);
+		return false;
+	}
+
+	/*
+	 * The LPC fixup finishes before the scan advances to D31:F6.
+	 * Flush both FD writes; do not allocate or log while unhidden.
+	 * Do not take the rescan lock here: the caller may already hold it.
+	 */
+	writel(fd & ~WBG_FD_TTD, fd_reg);
+	readl(fd_reg);
+	ret = pci_bus_read_config_dword(dev->bus, WBG_THERMAL_DEVFN,
+					PCI_VENDOR_ID, &id);
+	ret |= pci_bus_read_config_dword(dev->bus, WBG_THERMAL_DEVFN,
+					 WBG_THERMAL_TBARB, lo);
+	ret |= pci_bus_read_config_dword(dev->bus, WBG_THERMAL_DEVFN,
+					 WBG_THERMAL_TBARB + 4, hi);
+	writel(fd, fd_reg);
+	restored = readl(fd_reg);
+	iounmap(fd_reg);
+
+	if (restored != fd)
+		pci_warn(dev, "Wellsburg FD restore failed: expected %#010x, read %#010x\n",
+			 fd, restored);
+
+	if (ret || id != (0x8d240000 | PCI_VENDOR_ID_INTEL)) {
+		pci_warn(dev, "can't read hidden Wellsburg thermal function\n");
+		return false;
+	}
+
+	return true;
+}
+
+static void quirk_wellsburg_thermal(struct pci_dev *dev)
+{
+	struct resource *res, *conflict;
+	u32 lo, hi;
+	u64 base;
+
+	if (dev->device < WBG_LPC_FIRST || dev->device > WBG_LPC_LAST ||
+	    dev->bus->number != 0 || dev->devfn != PCI_DEVFN(31, 0))
+		return;
+
+	if (!wellsburg_read_hidden_tbarb(dev, &lo, &hi))
+		return;
+
+	if (!(lo & WBG_THERMAL_TBARB_ENABLE))
+		return;
+
+	/* TBARB bit 0 enables decode; bits 2:1 describe a memory BAR. */
+	if (PCI_POSSIBLE_ERROR(lo) || PCI_POSSIBLE_ERROR(hi) ||
+	    (lo & (SZ_4K - 1)) !=
+	    (WBG_THERMAL_TBARB_ENABLE | PCI_BASE_ADDRESS_MEM_TYPE_64)) {
+		pci_warn(dev, "invalid Wellsburg thermal TBARB %#010x:%#010x\n",
+			 hi, lo);
+		return;
+	}
+
+	base = ((u64)hi << 32) | (lo & ~(u64)(SZ_4K - 1));
+	if (!base || base > (u64)iomem_resource.end - (SZ_4K - 1)) {
+		pci_warn(dev, "unusable Wellsburg thermal TBARB %#llx\n", base);
+		return;
+	}
+
+	res = kzalloc_obj(*res);
+	if (!res)
+		return;
+
+	res->name = "PCH thermal TBARB (BIOS-hidden)";
+	res->start = base;
+	res->end = base + SZ_4K - 1;
+	res->flags = IORESOURCE_MEM | IORESOURCE_BUSY;
+
+	/* Descend beneath the containing PCI root window, if present. */
+	conflict = insert_resource_conflict(&iomem_resource, res);
+	if (conflict) {
+		pci_warn(dev, "can't reserve %pR: conflicts with %s %pR\n",
+			 res, conflict->name, conflict);
+		kfree(res);
+		return;
+	}
+
+	pci_info(dev, "reserved %s %pR\n", res->name, res);
+}
+
+DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_INTEL, PCI_ANY_ID,
+			      PCI_CLASS_BRIDGE_ISA, 8, quirk_wellsburg_thermal);
+
 static void pci_fixup_i450nx(struct pci_dev *d)
 {
 	/*

---
base-commit: 35c9c60ea8c1c05631837f4094a09c51f00bec4b
change-id: 20261203-wellsburg-tbar-rfc-c775b66f9648

Best regards,
--  
Kameron Markham <kameron.markham@gmail.com>


