Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536568;
	b=dP4eehiUbRKWklwkeZ1xr9F77t4l+fVr2gVNnJHqsMpFHqn8G/HtIpVEOHKIWikfcPvD
	 XjiHdoAMwUpkWtsphkxlVulpFY2iMx4L6ZnaiXiQO0IAr7gEQ/hTPpLfdc2NnOSTocaid
	 vNgsr6v8GnwyRxY4SRqe+8u8uErexg8GapXZdneJyn+mqeZ7ezo6fNVIMMo0rGpyEricD
	 CsIi7A6Ri9oBpDjVzIynCOsZ6wO1Rs/unRJzKgkXNHUX1zPP62MyyAI7Xau9E7qCGzxE8
	 wq4JIKp4X3VX1JZlVmkIQpqkwY2GHlVSut5Z1qsrlQaP2+LpTImTaUtby1+kVk1BTbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536568;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Wq+E+vsidtHOwEjq9A/4QLXOvavmY/Ltfd/A1JaUi6A=;
	b=FDrlgFriK8o/YQbqgsync5DEyjne892ZFoqYbAB2mUs5iWAvUieZVWsUwgSGN6AcMXoM
	 24DNQSvjk0uABGGmSPsYfxFugn7stHKbKG4GFcEK2RgEppMK1d1+2bzMzYhui+fTTpkp0
	 mcCDgniegyuuiw7YODsdprUGs4iiq20AcdZamwianxrDfadGuWez1q+NqELbSb+osii8I
	 6cM6PtcJ/y4L8UWLF1FVI2EbUNZT4bovEnHcsA+4Bp65uKPg/xSzIqEJD9Cj/CMnoxjzd
	 o9bqG0tCn49L748LJY0tmbuTp8LOKkEDf6DylDeGXD2N+k8FEe+N83kMeT41DMiEesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=LDc1ux6S;
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3069606A31F
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 09:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3069606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=LDc1ux6S
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B97BD2815C0;
	Tue, 29 Dec 2026 10:29:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798536565; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Wq+E+vsidtHOwEjq9A/4QLXOvavmY/Ltfd/A1JaUi6A=;
	b=LDc1ux6SOUAgGpBeJ/CDcRtDeSgu5ChwMIZSNSZdJDUCz/3ZOWHt7ZJ0rChyYZW3zTerMY
	kf512S3he5dFLP2wicq7jGHkI5zx927beXTAMl7o5Mfmm9aVegqbJz535TW6aZAURLMLeF
	6ntQJTyZJGfmK1bYM5gaTsyOPm6SVGWG9OvlymFiL1kJ3zmTwtXTXA+SuyrINAciOy/6Dj
	jmA3mBzcHxfBGSmVXD+C4iGUDvNvOjfFtRg8MO7FAe9V7lBtje5uFNE6x/jiB2rx2MiFay
	4lu2e6uV7Rx1rCS/DZOS1j28y9VG8PeMtFrEYWZJxDnL6aZWz3y3+Zb5Ceueng==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>,
	regressions@lists.linux.dev
Subject: [PATCH 0/3] nvme-pci: align small PRP lists on three more controllers
Date: Tue, 29 Dec 2026 10:29:11 +0100
Message-ID: <20261229092914.79885-1-ptr1337@cachyos.org>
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

Thanks for picking up the first series. I now have results for the
SN8100 I mentioned in that thread. With the alignment quirk enabled
on the same kernel, my drive went from 13 IOMMU faults in five hours
to none in 16.5 hours. The request limit stayed at 1024 KiB.

Two other reports describe the same symptom on the ADATA LEGEND 960
and YMTC PC41Q. Both drives ran without further faults after enabling
the quirk. The LEGEND 960 evidence is weaker since the reporter saw
only one fault before testing the quirk.

Each patch adds one PCI ID. The series is based on nvme-7.5. The
PCI driver object was built for x86-64 with W=1 after each patch
and the compiled PCI ID table was checked against the original.

Thanks,
Peter

Link: https://lore.kernel.org/linux-nvme/20261228161632.188571-1-ptr1337@cachyos.org/

Peter Jung (3):
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for WD_BLACK SN8100
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 960
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for YMTC PC41Q

 drivers/nvme/host/pci.c | 6 ++++++
 1 file changed, 6 insertions(+)

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.98.0

