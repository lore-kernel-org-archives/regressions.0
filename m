Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474615;
	b=wEZBPmljPjPgoytCXsRmZ1MB+4TQgCAV7O075QzxWtCqg+V4UTmV3fd+WfMDLQhFhFfv
	 VcubFpH3zX1ENDipPg3fcjiXJ1KDwEGs/KGy13WHNzfoGmj/aAk+BUvtMwA333T+DaNl8
	 u75lfrY0lYRUn6X2/xqnwAmpYJKuDWbSSiyuib9r14ttyxKozkwnxJVE33wz4dMM/7eRS
	 /GUQt9cfQs85QOMDN4Wr5KSKTfttpFIcpjxo1rKfGAhLrGzE3fujI+lfFz/45M1HWnmY9
	 h9IwJu7CxHscwVmK5M5e3YIHVx3Bfhb/AWgAFD87iQVUPlq8U/lwQLjQKeNrKbiDJQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474615;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=6qFUWV1CDR7kQkCTs9BP5Io2kq3ns/VzU9KV3T/b15U=;
	b=I/WuW31rmxa6WGaKEjgy5+/Erz3zKseS9km3m1VQsnDlEVRDPMJ2ehTRDAMm9n9zPjzZ
	 v+YUgy1KYgEYFx9JvE5vjn7vt/zKu704SEbhUm+IbFm+b8uFIWWUyFTwaCQ8PlYH7BFhV
	 9NY5izJxsPyOhoHm68i6/i2tTg0TxTOJChwHJFDdgUeCX7zHJ6XZvJXiTRFYJQsBLl+tf
	 ofHPahophXJkAG4iPtWlkBXUy4L+Y1ia2t1U6kA2ZTwht+a09DLYxH6Zm1uExj4Lmng5G
	 IhKZg0d84QRB0VApWcfTISGVpI6CRJemBL+3+LfxRrLJ9ud+Qzu3fDgFMJW3GhzM7kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=qEjQpzI+;
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C13606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 16:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=qEjQpzI+
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C101A2825DE;
	Mon, 28 Dec 2026 17:16:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474607; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=6qFUWV1CDR7kQkCTs9BP5Io2kq3ns/VzU9KV3T/b15U=;
	b=qEjQpzI+ZYTwVcoxZJ5jjKkyk44e87nV8PQYH7BISTjcOc9uXzi66YmjuIPIZIl7dRYd+T
	IkATJcanf4vpRnlx7xKqtvkzkDVrSSul6vHmDjL1N/2xMnMlDhY2czU4Z9f7bc3lVHbOVo
	Uv4D115+4+pAC3nWQw2Sa8ajnj0Qk9bfApE0sb3xIk5gfxnxa86lgzclNktTu2BnA2kTU0
	W0iVIBeuHau/gJidmfKwt0iPtQDYIb+4F+/QeEMdZr2vsGwZgppPvseMxdC79FFMlfxdgF
	RmoHAjSU1t3LppjKvTwAzy7Qep13wkYy3tu6poFgi2A8XX1MhTBRVFYzf6y/pA==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev,
	BadgyHedgehog <BadgyHedgehog@proton.me>
Subject: [PATCH 2/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
Date: Mon, 28 Dec 2026 17:16:30 +0100
Message-ID: <20261228161632.188571-3-ptr1337@cachyos.org>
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

A Kingston NV2 (2646:5017, firmware SBM02103) logged 164 AMD-Vi
faults in five hours on 7.4. The maximum request size had increased
from 128 KiB to 256 KiB since 7.3. On another NV2 with the same
firmware, 1,500 random 132 KiB direct reads reproduced about ten
faults per run.

A page-aligned 132 KiB read fills a 256-byte PRP list. Align small
descriptors to 512 bytes to keep such lists away from the end of
the page. With dmapool_align_512 enabled, the first drive logged
no faults during 1.7 TB of reads and 180 GB of writes, and the
second no longer reproduced the faults with fio.

Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
Reported-by: BadgyHedgehog <BadgyHedgehog@proton.me>
Closes: https://lore.kernel.org/linux-nvme/z9X39ZW_RD7Ta0u5QaexrUpJr56-wESoacLbT3UM3iCK2wHZxOF65ALfejyvBQrztAudXAPCdvW9NMGkKXg2hhIjhgtCSO3p1QZK64jmSWo=@proton.me/
Link: https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8059598070
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 73a96c8296ad..0a2627088a9a 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4511,6 +4511,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x5016),   /* KINGSTON OM3PGP4xxxxP OS21011 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
+	{ PCI_DEVICE(0x2646, 0x5017),	/* Kingston NV2 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x501A),   /* KINGSTON OM8PGP4xxxxP OS21005 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x501B),   /* KINGSTON OM8PGP4xxxxQ OS21005 NVMe SSD */
-- 
2.98.0

