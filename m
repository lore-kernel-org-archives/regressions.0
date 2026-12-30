Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667600;
	b=VksAtU/7agqQLYlm0K4pgN5CKYvUBRnifdNUx5d1a3H0Sw/7UgBI1aHhY2HEXSRlQFzM
	 b5lG/I6VQNTRB4vEr+/k5rdOgtQb0X9CmiTr7y0fCMAVY/8O7H+aYzw52eP6Ndz5fqKA4
	 kc39o9P+OnPdFa7pFk0p3OP9e+4N92qTGrOfkvmR3uiU5yY/LDvUnjvoAhY9vzIPX+Lwk
	 ohSZ+sayxzYf1okA+oBsZhxcJrQ7xm8l/vnKj+EXG3jdObCfGhipxHL8vForE/rBKUMai
	 QENOBF0MZiH5a3ysRnZYgsDwNHFwp7EbXkGaAqGSY1SopO3mpO9NaM1t9Ln5ltdLFsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lLyJVcFcpjzyr7cVOkycnHVp33s7+PPrQTC2K5adYoc=;
	b=U63rKj1HXLVatTktprAmPDfSN1GAYBy7bC9AbpbCKNfiPFwpwv5o7Ogq3A8d9pGAWcP0
	 WPwKRYGEVr00CewiPdLqJ5yHY5j6qfoqEd6P3r5A3HNTgCRNDK4HfZX+MRXoiPKg4hjTZ
	 3CsOkMsp3mcRT1rzLdKmtszb9U0FM0SDc8DM0ZYD26N6cOQ1pE+YEIkhsJEIT2q29OC4L
	 kcmZmMiagdHKHFtXsZ9hKGhxfsN0qAOApk/BwwseDRd2t8vT7MCcgSOmK7etZQhEw1k9u
	 9uYYcNZJVwT3iDcLq2/EeiDs6UaNsvmnsPrjzx2bjWxIx4yUdpZbW4jH1NJCg1SXyeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jd42PG3P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73379606A31F
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 21:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jd42PG3P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7501F000DA;
	Wed, 30 Dec 2026 21:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798667600;
	bh=lLyJVcFcpjzyr7cVOkycnHVp33s7+PPrQTC2K5adYoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jd42PG3PqrwvM2j58lV5lTYE4aKNQSF3Fjx82ULGIQ3qP/XrbqAq71QSLkj1g/+OA
	 2lJyyY07OjTMWaBhEqOPEUfpebam66WEEAwpYif/BrFbc67CxOTAQwb/LYpWiiEjdT
	 bAJipXmCJGkz5e0EcCVJXIwbzBW+ceEjL28wtdL/4y+kjJ+4ZaOM0VkIWSLaWKl8jp
	 xZedi3JTnjmpJ49t220NwnK61L41Xy/FK9nz6ETiRXbBuf2uNahXiIOcVMWhv6FJuD
	 A7bvGspiItA08MpA7DeTC4kkPY8EpsrfgXg31WtAEodaeqaDfZtnGi9PiljMXWLJoo
	 oMGgAqaSroFtQ==
Date: Wed, 30 Dec 2026 14:53:18 -0700
From: Keith Busch <kbusch@kernel.org>
To: Laurence Oberman <loberman@redhat.com>
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, regressions@lists.linux.dev
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
Message-ID: <azV9TsMyzxx-WbTp@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
 <azU994KxLUY8pdgr@kbusch-mbp>
 <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
 <azV3xCW3bXCo47jd@kbusch-mbp>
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
In-Reply-To: <azV3xCW3bXCo47jd@kbusch-mbp>

On Wed, Dec 30, 2026 at 02:29:40PM -0700, Keith Busch wrote:
> On Wed, Dec 30, 2026 at 03:59:04PM -0500, Laurence Oberman wrote:
> > On Wed, 2026-12-30 at 10:23 -0700, Keith Busch wrote:
> > Not using the last block sounds like a good approach to me, and better
> > than adding an ID for each drive.
> 
> Yeah, I underestimated the affected devices, so your previous suggestion
> really was the better option. I've got a couple of idea testing right
> now, I'll post something soon.

This is the simplest patch that should do it. This would be followed up
with removing the quirk.

The trade off is we had the small pool optimization for 2 to 32 PRP
entries, but this caps that optimization at 31; seeing 32 will now
allocate from the large pool that always starts on a page boundary, same
as seeing 33 entries.

---
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d594160b14e51..2be8288ec7a85 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -894,7 +894,7 @@ static blk_status_t nvme_rq_setup_dmabuf_map(struct request *req,
 		goto done;
 	}
 
-	if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <=
+	if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <
 	    NVME_SMALL_POOL_SIZE / sizeof(__le64))
 		iod->flags |= IOD_SMALL_DESCRIPTOR;
 
@@ -1149,7 +1149,7 @@ static blk_status_t nvme_pci_setup_data_prp(struct request *req,
 		goto done;
 	}
 
-	if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <=
+	if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <
 	    NVME_SMALL_POOL_SIZE / sizeof(__le64))
 		iod->flags |= IOD_SMALL_DESCRIPTOR;
 
--
