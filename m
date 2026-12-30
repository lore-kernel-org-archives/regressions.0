Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651386;
	b=0exAv1VAKm6j1nug4UtT3vQeBlsJlmZChdK7JDVZDemh2pr+9u8sC4aQijKBxPBLx6//
	 QwCgwxGfqiyRY5GEzJgOOpyCsDVAnTKpZdFI5e1k9nbjfh2UtrNLstpknhzmME1wvv3SK
	 hIze8rR97QloaO2Dz7nFs2IVeXmbmKpoN5lM64JuCCLLKIMJgvdjJCJes4Yg5H0V2EwJW
	 t8jGTbdanmC+0JEwoagpuhEXdum7id+rJJEt9AqFZHnbR5XngKq8mTLjec5Aji0puD3ip
	 NbwyvyIH4irwxF7WdqANpaOaVk+OKC5W95r6vRhPowTMTD9j7F2RTEOtZA+AsR0L1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651386;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xnGdBtwlv0ZENcKA5NjJe9shjvKY1owSTm3jjXU4t18=;
	b=Nw02fdDWTTBGGpeoqosjEXAm0RR39kvhogPw0LuEfbCHp6uS/ehQ4JYVPDr1fORhiZJR
	 oLahZwLaDCZd3iafBRca0fRqiiP32cQ1ErRWqbD+irt0yCRICwKlh3TT6uEBCkaT6mIM/
	 TQhuMRR6zASLU+svT48bj9fXySrnnUfqX3XQMjf/gBFBFbIg7SmqJl8GRl/J9Y+ylVQlW
	 iF8wXwr72uFpNAdG2PLkZH2bX5pAY4eWqsZQZmkmXvBeEcwQFkwxqHGZLzUWb5b2k5kfq
	 00GbRLJ5IpsJ3ihqsn6KXLuEzaKAD/eW1cg+zYS2VlOtF4AFyf300rxifneY5pvbdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNkZTj3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8C1606A683
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 17:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNkZTj3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 450A71F00934;
	Wed, 30 Dec 2026 17:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651385;
	bh=xnGdBtwlv0ZENcKA5NjJe9shjvKY1owSTm3jjXU4t18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bNkZTj3jNdRYWnFE3Kg6pKNoRCwR47taUj9CcBBMZu8MMuT8CdXKN6rTxgNBxdKPx
	 zT76buUljIokB3OZuse2wU1bHSInFxoCk42vRIiP5SeLT/DEAuUqd1SMUrOy/MQiOR
	 SjHynxG6p9qAH1++ftGGWdKyPcAPNZpZqkrVZYqwa1O7lngnjHhJeIgE6Cmz7b9d/C
	 8SfUTtzpuf6YYiyf7JMDUPrsZkuvqU+lQ1pQAH6K2R6+SBRFkSw2zptfflKNQhzE8+
	 9DyFBU1Rj0zPL9feBbWrZ+wKyHAQsU1icdQXatk+7MvBUruclS2MjCboTIqzJazG6Y
	 ZoCA2JJRqbnJQ==
Date: Wed, 30 Dec 2026 10:23:03 -0700
From: Keith Busch <kbusch@kernel.org>
To: Peter Jung <ptr1337@cachyos.org>
Cc: linux-nvme@lists.infradead.org, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>, regressions@lists.linux.dev
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
Message-ID: <azU994KxLUY8pdgr@kbusch-mbp>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229092914.79885-1-ptr1337@cachyos.org>

On Tue, Dec 29, 2026 at 10:29:11AM +0100, Peter Jung wrote:
> Hi Keith,
> 
> Thanks for picking up the first series. I now have results for the
> SN8100 I mentioned in that thread. With the alignment quirk enabled
> on the same kernel, my drive went from 13 IOMMU faults in five hours
> to none in 16.5 hours. The request limit stayed at 1024 KiB.
> 
> Two other reports describe the same symptom on the ADATA LEGEND 960
> and YMTC PC41Q. Both drives ran without further faults after enabling
> the quirk. The LEGEND 960 evidence is weaker since the reporter saw
> only one fault before testing the quirk.
> 
> Each patch adds one PCI ID. The series is based on nvme-7.5. The
> PCI driver object was built for x86-64 with W=1 after each patch
> and the compiled PCI ID table was checked against the original.

I did a little more digging into dmapool, and there historically was an
off-by-one error there that prevented vending out the last block in each
pool page when blocks are smaller than a page. That's fixed now, so the
driver can get the last block.

Considering the wide spread breakage here (shame on those vendors...),
perhaps we should reintroduce that accidental behavior. This would waste
1 out of 16 elements for everyone (as before) rather than 1 out of 2 for
the broken devices using the current quirk.

Before I propose a driver change, could you check whether this
reproduces on your drive? It needs a kernel without the
dmapool_align_512 quirk for your device; remove any nvme.quirks=
override too.

This is read-only and safe on a system disk. It needs an IOMMU to show
anything, which you all have:

  echo 0 > /sys/module/nvme/parameters/sgl_threshold
  fio --name=prp --filename=/dev/nvmeXn1 --readonly --rw=randread --direct=1 \
      --ioengine=libaio --bs=128k --iomem_align=512 --iodepth=64 --numjobs=8 \
      --norandommap --time_based --runtime=60
  dmesg | grep -E 'IO_PAGE_FAULT|DMAR'

I still don't like the idea of a driver change to work around this
because we still have the same problem with 2M transfers on the large
pool that doesn't have a work-around option that allows going larger,
but maybe large transfers are already not supported by these broken
devices anyway.
