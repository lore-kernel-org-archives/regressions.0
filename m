Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474611;
	b=t+UQ70AtT+km39jOLsE8HB2tTEs6gIYBEffy8odcm5GnIhvE7syE7SzyrKdW7Q+gUFSc
	 zPfuv9bTRCu5fhcTmmxzeIMXS86eh0Dc18jFeSAwBGLF0+JUCR6uTzH73T5Af2Dg/C0wS
	 zOfpXtZR8uFNGmD35W0v2dIxvg5eFph6pSdeme1gMYtRpnDm8lLeNqltcKBtKbqhUcSlx
	 a+ZWtmn4t+n49f/wM9GBiFw6LUUaOPqtK0dkk60nSESvx/qgb/V8u5/0ofmQZBjI8R6N1
	 bIFf2SZlxtQv2eM5knRM9fGGXq2PYjc9rMdqOzzyPPZU/buhoNr7fMj6O/3E4K8bnKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474611;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ZkTY2UiF5vKo5jq7/i81H3aIpYr2JZw50b24xGqldD0=;
	b=3Wb7DvTNyd/E+ZCpja3JHMYzLxcdFpPNMoB4V8SDFc7UioheRYvIP4DlErwkO0k6qpQJ
	 2IzKya9vzaNuEm7brjIcyhHhw74K8Hh697+SFpF19y0oJOWvVYLCbao0NAz604wE/bd3U
	 kASuYLxD8Pzj03s8edR1pjyzNUgZEr+N9DX3oDrWAzV3S+LM4uGCHmaC91I0y4gORj6Oy
	 iqjm/NN8iiBBoBLjPGE043Pd8NtigV6WYPMjOuXIcg1Hy+ouI/D/xsoXJzbHB6Dgl6qbT
	 WcMCvcIVzzOTX4l3hakcWiUB9WrQBgwm349kcB5NRLE8IGsRldW77L2t4hSkWeYccVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b="pu/x9ILG";
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E25606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 16:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=pu/x9ILG
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 894042825EA;
	Mon, 28 Dec 2026 17:16:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474608; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZkTY2UiF5vKo5jq7/i81H3aIpYr2JZw50b24xGqldD0=;
	b=pu/x9ILG0Ed5q0mtcuLesi5ilhqSFmtmdj5hvxlLGsIQfQv7afJ4uQMFPOsguXFusr+tWs
	wmiPcabgZ6QSx1xns7Bs+RY4XfLu7EZwap7S3bIfTwC9I/zMxVcZx/IllPTO2Im0fK++tr
	tvwIakkSUM9G35+PETwHSIUqfrnGJuPkcrRPwNJosM9qEP8cpXhN1BJvLJTSmnibibtEr8
	clEXoqPThV9NbAb4WFyo6eQWe4ezX9Pvw3tbgyCrJ+nmi12wseP53k2DAZX8WLMPiNmqG2
	XQ7c87XW21pIq76w9C2rzcaKMByINF0nqK2bnga4ihWXyTrnG5xik+3JwiW+Rw==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev
Subject: [PATCH 3/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3
Date: Mon, 28 Dec 2026 17:16:31 +0100
Message-ID: <20261228161632.188571-4-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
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
X-Last-TLS-Session-Version: TLSv1.3

A Kingston NV3 (2646:5028, firmware SDQ00103) triggered AMD-Vi
faults on two boots of 7.4. Btrfs also reported checksum errors.
Neither symptom occurred on 7.3.10.

Removing the DMA mapping size clamp allows page-aligned 132 KiB
requests that fill a 256-byte PRP list. Align small descriptors to
512 bytes to prevent a full list from ending at a page boundary.

The reporter saw no faults or new checksum errors in about 12 hours
with nvme.quirks=2646:5028:dmapool_align_512. A downstream kernel
with this table entry also ran clean for seven hours with the
override removed and IOMMU translation enabled.

Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
Closes: https://github.com/CachyOS/linux-cachyos/issues/1263
Link: https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8049493302
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 0a2627088a9a..3010fb49c9d3 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4519,6 +4519,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x501E),   /* KINGSTON OM3PGP4xxxxQ OS21011 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
+	{ PCI_DEVICE(0x2646, 0x5028),   /* Kingston NV3 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x502F),   /* KINGSTON OM3SGP4xxxxK NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x1f40, 0x1202),   /* Netac Technologies Co. NV3000 NVMe SSD */
-- 
2.98.0

