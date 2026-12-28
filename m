Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474613;
	b=5eSpEFYHRLaqS7QXRxdLsdeuV1adOkndqRYENeVJlybReVNPnnXsrAIiYElbjMoAlBgL
	 QhReTab7RSU9sSmBz7Rwky0+0d9h0WRAXXoitWcCWL3wwFNzHQfY4I8oS9Vru3tWnpEXS
	 gOUTC+CkBOnzfgVMEn585frYDrjhtTeDaqDdLGiSJXq3ecblXun23QFpOfQ8ObWvkV58R
	 Nq+fL9bvJg/ovibwAyatghNYDekqFOMcUbgrVQUBpM11XVHOhcw4qyP7F/EygtfjZQ8zg
	 pkchJ5j3GdglYEXE1j6pRuGyMTTckhLkQ37qo6jNY5No4f4EtkDPgmMiIEmBw4bLT/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474613;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=sK7ab4lvi6ncsIen9HMroZ3ELoo8fHw8FNikBkMO+mE=;
	b=PgzH07+W7Wu03trkytpjcbMM42fCuXTIfxFERq9hCqSQJyDMqA6Po977SCGx0nKqWLgf
	 ci7EUVOQO+h2B6HFjO459reanWtC2gER8CW23yp0FPbbI0gB2K+gGU8E8s+9mtjv2BB82
	 aDwX9/aHR/D80NincxlrY4SPGfnWhPNdZPKliWX29pqz4RLIegx5nOy5ruPGnNJCD07TJ
	 O9kGaDRd0rM8wlX+veIxwezNHlhGjwiJaWPPIufp5eyBM/iLoUcFeamcPa9UQs+T2kxmc
	 e+fW+dmueB6oFJBMUsFUvilB/7W/iUI821+ONVcq4I1JOLY1kphNYHtHI4dI/9fqvFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=VEVs2sCV;
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCE1606A684
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 16:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCE1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=VEVs2sCV
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BBB492825D8;
	Mon, 28 Dec 2026 17:16:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474605; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=sK7ab4lvi6ncsIen9HMroZ3ELoo8fHw8FNikBkMO+mE=;
	b=VEVs2sCVLTqWRf8/XXsdYHrYd5ev2v1/yjisrgwn8X0nFRh5gqlpaHpSsoJqdSX7UxhA8q
	wo3FAmtNzGwiXL8DsHLhmEzcbQS8NZvw6ylR98ycPbID2CqE+N91ZoOAxgETF/VEqjiAUt
	9lrlOipnalc/PnrR2HeME2BljKppKu3ArVQFjDIwQZbqFCepNaPKdmt91m21T7t/2W7A8I
	D57nSnllZ5Jwm0Lmm2K7bpKAviYrHipvGD9cp/iygwOd1f7bf3SEn0dj80JIE3rdg0Tjr1
	jsyZz9CF7h46Np+i4+fFYOBNYmGBtPy6tome1BGdq5uIbTnIdO3PHltF0jHEew==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev
Subject: [PATCH 1/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
Date: Mon, 28 Dec 2026 17:16:29 +0100
Message-ID: <20261228161632.188571-2-ptr1337@cachyos.org>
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

An Intel 670p (8086:f1aa, firmware 002C) logged AMD-Vi read faults
after upgrading to 7.4. Limiting requests to 128 KiB stopped them.

On a second 670p running a distribution kernel with a 256 KiB request
limit, all 60 faults logged during 242,709 reads of 132 KiB came from
requests with the PRP list at offset 0xf00 in a 4 KiB page. Each
page-aligned read of this size fills the 256-byte list exactly.

Align small descriptors to 512 bytes so the list cannot start at
0xf00. With this quirk set via nvme.quirks and the request limit
unchanged, the same test logged no faults in 242,968 reads.

Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
Link: https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114913
Link: https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index ab4ed0ac23a7..73a96c8296ad 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4403,6 +4403,8 @@ static const struct pci_device_id nvme_id_table[] = {
 				NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_VDEVICE(INTEL, 0xf1a6),	/* Intel 760p/Pro 7600p */
 		.driver_data = NVME_QUIRK_IGNORE_DEV_SUBNQN, },
+	{ PCI_VDEVICE(INTEL, 0xf1aa),	/* Intel 670p */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_VDEVICE(INTEL, 0x5845),	/* Qemu emulated controller */
 		.driver_data = NVME_QUIRK_IDENTIFY_CNS |
 				NVME_QUIRK_DISABLE_WRITE_ZEROES |
-- 
2.98.0

