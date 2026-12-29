Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536573;
	b=y3dvesSY4lsRkW+rJ8553ouuNEszu+Ts3fsUIizkeyoewwa4m5akea9TwFz8zIDJXY1K
	 EdCiRaiQARN8nv8mURL19VNrytGP+XLfboqBikYZKZdoffZwQZGl1jZnZ8jsSsbER2Szn
	 +uur0yEAISllZA+GfI+AuqV2idWQRoK1BUYXCtDUyaDyJEhEyeW6B1PAR6c8LWrHI61aw
	 OkfzX7kdjqdvgnMeaXmV87KqdZ78ZVxZtPupk5MnUeDoi13S08UxlmBHOOB96IZh9sbLF
	 8oWNoM528a2BNDpFWqeEuJBDpcUVrQOgLujuTUR+1XbKA3+gRWjZHzvmPT/QRqbffwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536573;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=VBHkWQYVCzczevtZWf66evk+T1nr9i5Gi28hJR/x50s=;
	b=t/PQJy8p6aevZrSswJBTuWfIGLuq7jd9wGes8fl3mu8db92XAKCXWQw65mgMoX4l7Duf
	 mIbZYIb2imsc0tjUGsTv90fXKam7pQxhsrCaVUHFM6oyZ/TatvyFncToTGhJY5t/znqI0
	 B+hTqT1mz+kRmDFHdwzdpKEIDQxiSF87dvvQyJrEVEmUfUUYOff2cTSBLk9rLnqXyG5mF
	 vjZkZaAsJBHSU++wWwba4lrt78K0uYbimVl7A4KNHgT+O7YSTK910aa4RtICEbAG6Cjex
	 P7xCuzB9zmMjF+r+cahppeutes4abqZ4KkUrX+QLBj3Duu1eC3v7tV6VcnDzopxvy5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b="PtFdGvA/";
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5610D606A335
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 09:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5610D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=PtFdGvA/
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 286A3282594;
	Tue, 29 Dec 2026 10:29:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798536571; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=VBHkWQYVCzczevtZWf66evk+T1nr9i5Gi28hJR/x50s=;
	b=PtFdGvA/AJcbnN1aOb4N0CFaYmrHZkXltvX8Q2sCawZI3QLSZ20t85OOrnBK2QrenuASHn
	gOMVvrdLwV3zdBlAiEI6+NHRm9EiUAWZqY+fUmFZyP7Cdzwm0GabsXdmukx58tUkNgULAw
	FDdjVtkq11P0y4dsg1Euk8zE7hOOJqObobYFTqmk/OxMe4q5tMtltxOy86vhU1fFcIJbCP
	uHwBp4u+u95tNcL9KDTdXeqHWPyCJKcVC0cdqqAX871dyWv9HQ0Y8t+Tsqbt3nWqU93s6Y
	QiJB6n+pLgXPiqLAH5XrROcj6r6FnUBmGoNlO0UXyDCi3qFchzfPGql4vDQ6dw==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>,
	regressions@lists.linux.dev
Subject: [PATCH 3/3] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for YMTC PC41Q
Date: Tue, 29 Dec 2026 10:29:14 +0100
Message-ID: <20261229092914.79885-4-ptr1337@cachyos.org>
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

A YMTC PC41Q-2TB-B (1e49:1081) logged 2,361 AMD-Vi IO_PAGE_FAULT
events in a single boot on a Strix Halo system running 7.4.

The reporter enabled nvme.quirks=1e49:1081:dmapool_align_512 and
restored the request limit to 256 KiB. No further faults appeared
in seven hours.

Set the same quirk in the PCI ID table to prevent a full 256-byte
PRP list from occupying the last slot in a 4 KiB page.

Link: https://github.com/1bit-MONSTER/engine/issues/2478
Link: https://github.com/1bit-MONSTER/engine/issues/2478#issuecomment-7054885049
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 482caeb1dc27..2e7eb011b2cf 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4557,6 +4557,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_NO_DEEPEST_PS, },
 	{ PCI_DEVICE(0x1e49, 0x0041),   /* ZHITAI TiPro7000 NVMe SSD */
 		.driver_data = NVME_QUIRK_NO_DEEPEST_PS, },
+	{ PCI_DEVICE(0x1e49, 0x1081),	/* YMTC PC41Q */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1fa0, 0x2283),   /* Wodposit WPBSNM8-256GTP */
 		.driver_data = NVME_QUIRK_NO_SECONDARY_TEMP_THRESH, },
 	{ PCI_DEVICE(0x025e, 0xf1ac),   /* SOLIDIGM  P44 pro SSDPFKKW020X7  */
-- 
2.98.0

