Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536572;
	b=XuHoCXps1aQCDTfWCyv1cYNRJ1dTWxpUZdUesCzOkE4XiQWh97ull7037i6BHTxqQIlb
	 NfSC7qTcm0/N8tAR3juheEuOwKxnfrHHP5iZSEmLwYO0VErVs0CoI0hMUeu16uK4+s/5P
	 f4rduqzystSf+Li8ktYcqPb1KRHFYntg3In3sHB7BDWj9OCCLS/JlOCWEZGXD/++1HDfY
	 aHgPc8J18J4jFo+7sfmdBh/N8kFWzKEGwfhiiFKX2/fpmrNe1w6v36Wc3yXXTocCb7oNp
	 fYo2siPJefSmYJnCKTXF4du4beP3DMuUO0SoBZM9l6Miv2O5rDfIsMtSWOXIpwAPPMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536572;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=V8VBuUvZm9p7ocNjEYc0ttA71j5Vg7Vbz9MK7Rupc2c=;
	b=y1AS3Z9fXe5zBiXA8oS5D7QxwKa8p8xJ34i93aELI2ufoWvLK/nV+6v+EloQxYeiFi8N
	 dVCwEix3U5IXEfqhfIyHzzwHX7jPtVAc5n9eFeRLnmFEPp20NrUSABC3Aq8I3R9D+XOwQ
	 8ZcE3xXqLmnwG1jk3HFEsF9dFacjMYL0SjxDpvuTty3wHmNA25xovxqQF/jL1WyrJJ9Ye
	 +ojhHx8AhAvRMujbjafUkEfft0wF623kQIfubgJoyqPL92wFzNhK4y4x7eL46JXjpoSjX
	 sPf2Lau1uEo4HzvxsCJ75CKQgNksJZce7yXBmWXgAWk+wfoHxGPr1daW56Gm2ZYvRdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=IlUCQyBW;
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3743F606A31F
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 09:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3743F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=IlUCQyBW
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C69722821D6;
	Tue, 29 Dec 2026 10:29:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798536570; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=V8VBuUvZm9p7ocNjEYc0ttA71j5Vg7Vbz9MK7Rupc2c=;
	b=IlUCQyBWNyn5QlJx8MzyNLIM+iBOx3i+e1E7vWA5Tehy+BaBqKpOXos+xZVmE8Gq9F58N8
	KhQuWCFO2ObL+hyjqYqHfG4wFOodFsBuCPrSAUw2EGT8uZ9LX0xwUP0Q5pXOx9qJ+G0Amb
	LMRdt/hNLNoz7W/PcXQ3Dsb3R2k7tU99cnOBlVsm7hB5XN6ycZpXMkSJyNNfNYYm5ddIhn
	g00jEnhfoRX7JORjZJFQr54YiqTQGyX4cyJ6fAXdLApQQoioBjykGL7TprDpMm7EDA7i6i
	w1wg89fPnB0rw18MVy70AocKQ1ujixwMRjCVF3wHeeTklAyyW/Avk3QlZOQ0zw==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>,
	regressions@lists.linux.dev
Subject: [PATCH 2/3] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 960
Date: Tue, 29 Dec 2026 10:29:13 +0100
Message-ID: <20261229092914.79885-3-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229092914.79885-1-ptr1337@cachyos.org>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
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

An ADATA LEGEND 960 (1cc1:622a) triggered an AMD-Vi IO_PAGE_FAULT
44 seconds into a 7.4 boot. The reporter had seen no such faults
across 24 boots on 7.3.

With dmapool_align_512 enabled and max_sectors_kb left at 256,
the drive logged no faults during more than 250,000 reads larger
than 128 KiB, including 132 KiB reads. The original boot logged
only one fault and the workloads differed between boots.

A page-aligned 132 KiB read fills a 256-byte PRP list. Align small
descriptors to 512 bytes to keep the last entry of such a list
away from the page boundary.

Link: https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8124462047
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 97700d209304..482caeb1dc27 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4545,6 +4545,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1cc1, 0x5370),   /* ADATA XPG GAMMIX S70 BLADE */
 		.driver_data = NVME_QUIRK_NO_FUA, },
+	{ PCI_DEVICE(0x1cc1, 0x622a),	/* ADATA LEGEND 960 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1cc1, 0x627a),	/* ADATA LEGEND 800 */
 		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1dbe, 0x5216),   /* Acer/INNOGRIT FA100/5216 NVMe SSD */
-- 
2.98.0

