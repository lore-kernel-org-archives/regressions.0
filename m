Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536571;
	b=RfcMnxnDNp6VfK4jG3PL16H5sZYTWvd1bMRdDI1/JRmBSRKzadDLv+N4byzWo1WSzwqJ
	 PoqyH5aFqKa2fKxmzdDVOQPUyGsT9YR7hNjfL4iK27jPPEDejAbZDpR5aWh79z0KXn9bw
	 gyGQMdL3O3IFJqWqgpki7aVp8cH+RO7Svhq+G0pVHo7x1vvJ1qjZunhNfODhhk5rmYXsq
	 bzyDZtmPqVtu3HKzFRZU8C2FxoxDfiySzNOZnmJZjX5WNkOOSI33MZ6YGssdlq8+YHQ93
	 55VPSvusxqRu5Hjm3JfqIQH+n2IRYoy85CM7yGjNYyt1/iO+jR1y2TwXPnljS2Ozk7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536571;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=0Hy++g6XwIixkyp4pA/EJslkAZye6EAHHQHN1pMqwI0=;
	b=Z6Mhrttqt0bvG2sWAufvwVuxBqBNVjrQCrwirm+McIOMdsXVBOruf/7gq26JlofAbSj3
	 3PLB8m4cD5zG1b3WuM884RmfK7I8t4xxTvh7/k00pX5muZUSWWmOTkOnGAs24KThQxdgc
	 8+Ty1TjvfENomR5nz8ZR4/4pWrsQepEttjtLJcf9zg3vj/pM2qQwkXYbelVCODLIUpoiT
	 wFgjbVsAQtJAip+cHPHovXtGVqMkmAtIo9CQNDpkXnzQasi93cEk3/XoolS1OMmSl7ugf
	 0lh8bsaLtwEmauT3r8RrDL6RHkWn0drziK6hfQyyYhjysYIXtrH6dkg/1M6bcoIfZEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=A+iT421P;
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8560B606A31F
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 09:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8560B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=A+iT421P
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 82A282815DE;
	Tue, 29 Dec 2026 10:29:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798536568; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=0Hy++g6XwIixkyp4pA/EJslkAZye6EAHHQHN1pMqwI0=;
	b=A+iT421PdCpT9e+FT2nLvjeR8XV+57En0K2clVWIHSh8DZ9RWP56as5BCmcZIs7dvscOI2
	kqkM1wamU+z4WhKZI0QFGRQS9RHNEAUnmhu1X/2x5hPGH62AepO3ib7W6kevMBvShRX8KE
	FZQIMtyaZ6TCZJGjp+MZpTaaBLwgvS9UiL+K4tyVGDJlgezAf0VrqxHgiDCD6mIEpikh9O
	vk5XrO7aojl0iccB7Z0jHqBaAHLo8Ar8KI5jlOowYHayoUPKINR2PwA5WlnWooIhnqmVT/
	3uVa+xY7Wrwx6J9h50Le3wFRfJorPWkRc95yl1RW5W1tKZSbVnygOjBvvXlaTQ==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>,
	regressions@lists.linux.dev
Subject: [PATCH 1/3] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for WD_BLACK SN8100
Date: Tue, 29 Dec 2026 10:29:12 +0100
Message-ID: <20261229092914.79885-2-ptr1337@cachyos.org>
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

My WD_BLACK SN8100 2 TB (15b7:5050, firmware 830ZRR0A) logged 13
AMD-Vi IO_PAGE_FAULT events in five hours on 7.4.0-7-cachyos.
The first fault appeared about 32 minutes after boot.

On the next boot of the same kernel with
nvme.quirks=15b7:5050:dmapool_align_512, I saw no faults in 16.5
hours of normal use. IOMMU translation stayed enabled and
max_sectors_kb remained at 1024.

Align small descriptors to 512 bytes so a full 256-byte PRP list
cannot end at a page boundary.

Link: https://lore.kernel.org/linux-nvme/12b37283-4300-43d1-86de-16431369d010@cachyos.org/
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d594160b14e5..97700d209304 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4444,6 +4444,8 @@ static const struct pci_device_id nvme_id_table[] = {
 	{ PCI_DEVICE(0x15b7, 0x5009),   /* Sandisk SN550 */
 		.driver_data = NVME_QUIRK_BROKEN_MSI |
 				NVME_QUIRK_NO_DEEPEST_PS },
+	{ PCI_DEVICE(0x15b7, 0x5050),	/* WD_BLACK SN8100 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1987, 0x5012),	/* Phison E12 */
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1987, 0x5016),	/* Phison E16 */
-- 
2.98.0

