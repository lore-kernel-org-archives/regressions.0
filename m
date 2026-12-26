Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314980;
	b=ckJ+H2PC73lNfeD/j19A/tSsELEiSTi2HJwKMsimmXZkK55U080hUmDHV9TmEamn5+Hv
	 BRv1YHlUnACOGXVTldH7ei89Qw6vFYUAWR4uHzLJPVn7CVxjRXeplQsG9tFuib0OaU3NG
	 JVaGHnYWJeuGGg2Ha0wPHlPYNodGxMN5bG0Ovq/4c9+Vxc4iGwILnu4XssxolHn5g6W1R
	 GhKVhnTXwvemcucaCSECYev5ds5nOGX8Q4igHGqgJ+D33Wzth/3lwDDbpqyx6KE/T6IrT
	 ALX1Jj+y247wvkQ1Z37RcL0aShacK9/v71+Ptea/enxBp61wUGK25LVdEXgnuHSps3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314980;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FYOpSenNBEpxhPe9zKmfZp7YTmBaRKh04h+2njfam9k=;
	b=aALuufd+ot4EKISEQXeSPzvGVKto655MBY3IFnZIul+p0FMfCyxhlzVAheVmiv6G8zZW
	 tyjIpfEdTQ9V4UG0j4hAN5oAEM0c4EOBlosYaykar0GBf2+hDoZHwaGJAD8l5gs7xYmuZ
	 hzORoDmUNEzjivV+hjjofS6qWy27Ozrde1J9dxbhkLgSkbXT/Xj9jI1yixCI0Xsyr2auN
	 b1yaFBFNndvYw3K0o23aIAzDSGGOvRsTYkN5XHQeHcREELU7KJ9O2d7Gbjs0MbozEcAem
	 56/yA1AANJKFUD+bvCNtVsTLOoZyXM7gn5F6vI56bLAAr9vF5Rn83Tt7lZTcxXfuQuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SVqvi1a9;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C518606A31F
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C518606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SVqvi1a9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798314977; x=1798574177;
	bh=FYOpSenNBEpxhPe9zKmfZp7YTmBaRKh04h+2njfam9k=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SVqvi1a9CHQQupDZSlrQffimVI2zEtQv1LqKeFKYVyxlndwN8LlbxjxczYNuNC814
	 qFqiI/Ac27LRPmyRNe8l6zPD84Q+zKQrJakeKq4qQAmantoG0UJd0bxGbZoTKsZ0k6
	 DJN4OaSswoPQh42HW9K6OeapxWfcGhS/BkECsiuu4dw5MGL+sWNcR+9Ll3+ia7gYcp
	 H/7P7jJMzxyg341M7bppjBbUX07gLpdy2mXcxeZc+j1hq9XLB9e7YWJWrBmf+ldRNB
	 +ci/4LTYtrK1eJkKI7gYlFdPr5kkUqoiBexe7Q6z2+XzoCmDivdQPWNiyq27+FLol9
	 zf0/FjzZGaHiw==
Date: Sat, 26 Dec 2026 19:56:13 +0000
To: "kbusch@kernel.org" <kbusch@kernel.org>, "hch@lst.de" <hch@lst.de>
From: BadgyHedgehog <BadgyHedgehog@proton.me>
Cc: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Kingston NV2 (2646:5017): IOMMU page faults on 7.4, fixed by dmapool_align_512 quirk
Message-ID: <z9X39ZW_RD7Ta0u5QaexrUpJr56-wESoacLbT3UM3iCK2wHZxOF65ALfejyvBQrztAudXAPCdvW9NMGkKXg2hhIjhgtCSO3p1QZK64jmSWo=@proton.me>
Feedback-ID: 229614647:user:proton
X-Pm-Message-ID: 2e878d0d0567b2c86749e282de6f9e22eb746f05
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hey,

since 7.4 my Kingston NV2 (SNV2S2000G, SM2267XT, DRAM-less,
PCI 2646:5017, firmware SBM02103) causes AMD-Vi IO_PAGE_FAULTs
under heavy I/O:

  nvme 0000:02:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=3D0x000f ad=
dress=3D0x81d60000 flags=3D0x0050]

I got 164 of these in about 5 hours on 7.4.0. On 7.3.x there were
none (max_hw_sectors_kb is 128 there, 256 on 7.4), so my guess is
it started with 2e8e30b3cf9f (the revert of the max_hw_sectors
clamp). I haven't bissected it.

Booting 7.4.0 with:

  nvme.quirks=3D2646:5017:dmapool_align_512

the quirk shows up in /sys/class/nvme/nvme1/quirks, and I got 0
faults over about 3 hours with 1.7 TB read and 180 GB written.
A btrfs scrub afterwards found no errors.

This looks like the same thing as the Micron 2200, KIOXIA XG10d and
UMIS AM6B0 that got this quirk in the 7.4 cycle. Could 2646:5017 be
added too?

The Kingston NV3 (2646:5028) seems to need it as well: CachyOS
added it to their kernel after a user reported the same faults:
https://discuss.cachyos.org/t/40636

System: AMD Ryzen 7 9800X3D, Gigabyte B850 AORUS ELITE WIFI7 ICE.
The kernel is the PikaOS build of 7.4.0, not vanilla.

thanks and greetings,
Ben
