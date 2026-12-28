Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474614;
	b=gkh6qR9RazKUZMzhiWystBWgWLpDTgk15Q4Wrh0AcT52RO+YrqnYiJ8IJFPxOXnhCrD7
	 MXA+O/8WKbMKiOHMVmpz+LMW9+Xw9804++/11VG9LtZQU00aCJt5nHB3HK7J63/q8Gye7
	 6ZfP3k+QO3mkyqT5CDS8T60LAWmQy+H9e+zihJbucbsDLaZcvcKX/oS4/EKGToZY3WzIT
	 P6OIWnfZSdzBRunWlpbKnhD4SLom7b+kYSH/L7Zr0kUIwVEd40hQJ9u06UIB938FuKKQX
	 MDwSPIP7yO6r+T0pnBqIM4Tsl/YwCNSrNJGkiC+LoWA6mHAqAABn4H1xXWeSx07KBZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474614;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=BP6EjvlsUfcz+cF87vBgyg+Bz5zthPLhvWFZsUCnIeg=;
	b=uYhW+jPZ+shEIMxRHVM7Cox2WaSVgOGP5zTPx5JWvFA7AEx4aF/izWQO+X8c3HqD4p2h
	 GRJLRSKGKdVXHv04u5OqsKNgmETL1UU+xFcTp5ffY6Auk+LtAhD4KRftgIJCUpsl0c91s
	 qKgBmpMRA/5LGihpYqN/tBZI84QjhGkfCTgQ4r4E3DvJ/pbykWHmXCXzSXv40jPvMxNfE
	 Una2aAKT2bJeaqHOmL8KtcXWh/pxrrQZWuIwSViFW24rdpN8As/UkGC02dezFHe/+zaku
	 hfXKkl/rTFPVaeSUqQEfoxWpc4EOubSAfynwWc4gHRKdxTP7pW+/ALEJTNZccTNfDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=mSdEH7jH;
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3710606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 16:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3710606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=mSdEH7jH
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C429B2825E3;
	Mon, 28 Dec 2026 17:16:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474610; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=BP6EjvlsUfcz+cF87vBgyg+Bz5zthPLhvWFZsUCnIeg=;
	b=mSdEH7jH+mlV27v/YsqWcemDFV1/j0fATUhZE7TFT57/zjh5eYGvQW7WSs7yfnmUaOftFm
	b3zVTLsaVMgakOi1C1zfOVS6pt4I/krlp/Bn2uuhsi8uyCaF1fE9G+oNArMZOIBCpR0VQV
	p4FK05zNnezFNLOG54eBs0ndsk5FPmBLLMOWV+h1ny7xPQXgShTM/0eL67jllazyOU/TBK
	Ja/N1oEBljhSlhCO6X6RibzMwDUOwO+CUqCZ8IpkpDDcXKS8uJlMOtRJPvJYU/yEGad9+G
	D1CkqBSdoo+f79vvaLseSaA2iCvDTBv4CkeYubWDv3mjZvdBSfVFgS2hjkGTnA==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev
Subject: [PATCH 4/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 800
Date: Mon, 28 Dec 2026 17:16:32 +0100
Message-ID: <20261228161632.188571-5-ptr1337@cachyos.org>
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

An ADATA LEGEND 800 (1cc1:627a, firmware V1122B0) logged seven
AMD-Vi faults within eight seconds on 7.4. The reporter reproduced
the faults with concurrent NVMe passthrough reads that filled all
32 entries in a small PRP list. The passthrough test bypassed the
queue limit, which was 128 KiB before enabling the quirk.

With page-aligned buffers, all four rounds of 132 KiB reads logged
faults and none of the four 128 KiB rounds did. With a 512-byte
buffer offset, even 128 KiB reads filled the list and both rounds
logged faults.

Align small descriptors to 512 bytes to keep full lists away from
the end of the page. With the quirk enabled on the same kernel,
none of the six aligned 132 KiB rounds or three unaligned 128 KiB
rounds logged faults.

Link: https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8138726985
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
I left out a Fixes tag here because the passthrough test reproduces
the fault independently of the block layer request limit.

 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 3010fb49c9d3..3d94905e74d9 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4539,6 +4539,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1cc1, 0x5370),   /* ADATA XPG GAMMIX S70 BLADE */
 		.driver_data = NVME_QUIRK_NO_FUA, },
+	{ PCI_DEVICE(0x1cc1, 0x627a),	/* ADATA LEGEND 800 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1dbe, 0x5216),   /* Acer/INNOGRIT FA100/5216 NVMe SSD */
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1dbe, 0x5236),   /* ADATA XPG GAMMIX S70 */
-- 
2.98.0

