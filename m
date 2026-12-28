Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474610;
	b=z1YALjV61A5R7RSpSob8m80HM6mr03B6+wvKgQ97ss6d/F5xYn37g5QVPyi5+w2MC9v1
	 xsogB6OxI6v3/w8I4xclKS979GIKYNXWPE7Mhdh3t93UfAWI0V6t8YdAOhA9KfZzHULTJ
	 viLyHqVNo0NHZBKstBAq6EN6BBTWmT0FeA7XVSGoU2DuqGJL1z0aIWupgnOp1/4UfxZQq
	 d4jV6n8iVOEi1SmnTUSVikoMdMK1Y2nOvSEe1+bHEqeyBoboS+f7zb8R7yiwJiDEZ3m/5
	 TebNxBkgms+pivDPIBs7S44o7fefqyvglJf9k9BcuKoSqTQbdtNbFXshBf/JWDGTYtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474610;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Zy5Sc2QJKRThwi7kC+PMwxUhdwxaGJdB6hrgezC8wLI=;
	b=jQR+zAWBtrzJQlJxOOubSUvy/YYIqjNhHkMYEa+b13o8APkc4HCUgpb5mx7a3NlIK/Tc
	 nrNCIV2AEg6XFDNyXdED4lq4QVj0bCIi9E+NenWHQoYjECkPdsnC2iywFWLL5Jn6q2tko
	 aTtWXB5UYjC83vd/ZN2BByt/UnCg79DR32rGFLcV2lzhZQfoScaugNAuHPUG5r3C1W4/F
	 dEWAIGcIIym4j5cZx7ggtUMgJTODaz9+/DcVaoqvgi7FB7Gne0ET+PFlqdsq+E5VD3ziv
	 BofEojX1feuIzUJwWMyXxI4x6sIqwIWXkkub2rXraiN7cpLuoPkJ5gFc4AipzUACsIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=H85+tb1p;
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA55B606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 16:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA55B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=H85+tb1p
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 525BC2825CE;
	Mon, 28 Dec 2026 17:16:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474601; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Zy5Sc2QJKRThwi7kC+PMwxUhdwxaGJdB6hrgezC8wLI=;
	b=H85+tb1pxvAHcFX/JCOdFY24Q+7lgKUwZS9xfeaxZzNbfEX/BXMqwhQCFWSx8iMvfNnEIw
	tzEwCHo0CeDkVmE7e1tw0OuVVSsYkJTHzmywTcp5bXY1TF8UFlAhm6/ToKWd6MhFsdoTqa
	mpLvzMGOsS7qxDb8RacklJmLdTl5jcHP7aeWay6Fm/zuj8IYXgQU4dBROzqqbrK7ivMMWv
	Ztyf6185vaVBdSYCslfCL/65FWDpUVQX6O6VXRoOWA0HqIXBgzI6IyU96c33cWmXav5A+Z
	IMStCSS8JZecpsZaFuXcv7IE6Xyh2bYY/WeACoWBtEhuJK8rr7/V46R3ukJQGQ==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev
Subject: [PATCH 0/4] nvme-pci: align small PRP lists on four more controllers
Date: Mon, 28 Dec 2026 17:16:28 +0100
Message-ID: <20261228161632.188571-1-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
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

Hi Keith,

Following up on the 7.4 regression reports, here are four PCI
IDs for which users saw the IOMMU faults stop with dmapool_align_512.
Each patch adds one entry and leaves the default alignment alone.

The clearest trace is from the Intel 670p. All 60 logged faults
came from reads with a full PRP list at offset 0xf00. With the
quirk enabled, that offset disappeared and the faults stopped.
The ADATA test also reproduced the problem with a 128 KiB read
when the buffer started 512 bytes into a page.

Dmitry Bakhmatov already posted the UMIS 1cc4:6c14 fix. The
SN8100 and FURY Renegade G5 still need a comparison that shows
the quirk helps, so I've left them out.

The hardware results come from the linked reports. The NVMe PCI
driver was built for x86-64 with W=1 after each patch, and the
compiled PCI ID table was checked against the original.

Thanks,
Peter

Link: https://lore.kernel.org/linux-nvme/azKHUPuxkPwG0A8J@kbusch-mbp/
Link: https://lore.kernel.org/linux-nvme/CAB6ZMDzz8V1Jw0v9z8eVYz=cScD+GyXrX07ggjerMOtDGuv65g@mail.gmail.com/

Peter Jung (4):
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 800

 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

