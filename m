Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668211;
	b=yUalKYLCVFVtgTl7kWb6LMEbhNFUJQqwKZQtA+hBHqgllxJm3qRz5Z7OV6if5xX1Itmq
	 fImn6/fDaYAC2dE6sZeeXvcO5MrXE0TLBTCWxP8Ickb737XcUkk2gZMdmnyXct4s3MeD6
	 CEvxbjzhxndus2waGcZlIsHxPfd7s9/H86H64b2gv2POq5YSlQRQ+38R2dBPQFttrYi0L
	 opijcfYX97tecJKA7aAa77r0Q/KMUgIrwqPYOdOCEzwQtBDKjdLbRuWZQ9xgteYvABC29
	 zDk4R26lwKo2A+vbHx1xzpU0Gcfm0jVWo5c+PkSHSeahPF0tZz8R4MZctqMhzTvRH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668211;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IaMWeAlr6ayMg1Uze5WAvYuhKFQlDoHk5aKW/TYUOpM=;
	b=vqmfNWbowWyf07sFAFzyj0Jn9bgvUnBmjC9TjDi5nKOJQAHfNeDT5gbD2ZRpJgsTkCWg
	 gPB6cSThcIZBZPlmVUn3CnvnYn36niDic8C2cdEF+Xnqs8rjxLriibuIau9/Lk1Xm5aOK
	 JiID0cl61XPeUKM6BnogYZRnV4zFJBEdD3OomaQaRX2y7fYo3FtBJF+W3nC0silQqXv3h
	 KW32ih8jckTgmEcCs0I/ppG3xAkUxH6XMEFiCRF16WNbm4rRFABNEQ3gejLl5OyrGcyhg
	 YFZx3Zsu+2twbO6JiWh1yJsyo1PKAh9g3FzyQb1xUwaSGS8TBOYwW6/6D0YzYg05wug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qQQVC1xF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F44C606A331;
	Sat, 19 Dec 2026 08:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qQQVC1xF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4E41F000DA;
	Sat, 19 Dec 2026 08:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797668211;
	bh=IaMWeAlr6ayMg1Uze5WAvYuhKFQlDoHk5aKW/TYUOpM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=qQQVC1xFrO0/+UE9VCAzAwGtinLhoJxwrHu0GOh1UtFsv0DL72Pwnu9uH2wPmV5VS
	 dwLW4+CKen2qOLIDIfmK+9+RtvwSkJ9jsSHbK0ZnT0NDAhcRQOPxyvavZcE3xq3GfW
	 UzDN1h+cLB7QenU8sJpIZb12xzfuaPWmLVvpEpRo=
Date: Sat, 19 Dec 2026 09:16:43 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	Linux kernel regressions list <regressions@lists.linux.dev>,
	LKML <linux-kernel@vger.kernel.org>, linux-usb@vger.kernel.org
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
	Philipp Plocke <philipp.plocke@delta4.net>,
	Augusto Caringi <acaringi@redhat.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <2026121915-grant-food-0328@gregkh>
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
 <2026121910-collapse-unbeaten-104d@gregkh>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2026121910-collapse-unbeaten-104d@gregkh>

From: Mario Limonciello <mario.limonciello@amd.com>

This has caused some unexplainable cases that the system warm
resets from S5.

This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.

Cc: stable@kernel.org
Fixes: 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
Reported-by: Philipp Plocke <philipp.plocke@delta4.net>
Closes: https://lore.kernel.org/linux-usb/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net/
Reported-by: Augusto Caringi <acaringi@redhat.com>
Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596433
Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Link: https://patch.msgid.link/20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
Linus, can you take this directly for 7.4-final, it fixes a reported
regression from many and has been in linux-next for a while in the
branch that was for 7.5-rc1, I didn't realize it was needed now.

 drivers/usb/host/pci-quirks.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 6a40d3ab43b5..efcada0a0ea3 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1202,11 +1202,10 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 			 && pdev->device == 0x0014)) {
 		val = (val | XHCI_HC_OS_OWNED) & ~XHCI_HC_BIOS_OWNED;
 		writel(val, base + ext_cap_offset);
-	} else {
-		/*
-		 * Perform the standard handoff and leave OS ownership set to
-		 * keep the BIOS at bay during subsequent suspends.
-		 */
+	}
+
+	/* If the BIOS owns the HC, signal that the OS wants it, and wait */
+	if (val & XHCI_HC_BIOS_OWNED) {
 		writel(val | XHCI_HC_OS_OWNED, base + ext_cap_offset);
 
 		/* Wait for 1 second with 10 microsecond polling interval */
@@ -1221,9 +1220,7 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 			dev_warn(&pdev->dev,
 				 "xHCI BIOS handoff failed (BIOS bug ?) %08x\n",
 				 val);
-			writel((val | XHCI_HC_OS_OWNED) &
-			       ~XHCI_HC_BIOS_OWNED,
-			       base + ext_cap_offset);
+			writel(val & ~XHCI_HC_BIOS_OWNED, base + ext_cap_offset);
 		}
 	}
 
-- 
2.56.1

