Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480238;
	b=Wm1/PkNjqcGNjFeMHVmREdF0rh4zLUxPpK27Kku9jM3e1LbWuv4aBXF1i37kwFS/bYIg
	 n8rp6PLWtSKbqizy5l6L0H/lA/8s5LL6Ra0c86rXEsjIloRW+VJEz9Xv9HT2XtnYrjKdf
	 SBlOkv+9DZwFJc6cuRGm03XxWihjPoxgtaVVqDno21YeTauosBytqtvxm9o8mWOwkzQqQ
	 3iMVoJFxr+0t2fI0R+cKWwv9Rg8NKB326flrehXLhc905gCHP4ChD2/E4iUTZc9zMgo5q
	 rHqnunjFO1NkOIANQTnedVWJTzrok/vNlluOtczr86zQnhKM+8UY+HKluN8/OMPA73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480238;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=ab6OKgv2zQhHwbw44dxOazeY9BLZMxmDeoTY4LYfBcU=;
	b=C+/5bM9+mP1h5ju35FoSbptuBaV7A14uPUX6Pddn1kAPSd9f8AlLd6kH6goxSzPCX86c
	 pMVTX2YmQ5220yi3ZZPIjq3fDlG8ON0LZLuDgPEcdbkPYJscSTic5oUTnN0W/jLznSSb0
	 mU9WEsUKVTpg74ZkrootRwJOfTStT86TMM4hHpwQ7wJ+1iRtkq/gvqVs2fjFoNQqGiIpl
	 uPjvH67mr6EVkhwyE8G0el9bUJSH357IipZj4/bejstYdTW4MDNl43mzYcE+3k3WPM9lm
	 c8+l2pn4OG+SsljLGOOM/hPb/FHiv3ZNaL1Ly275egRTfpQranA+wWfUDjkq+IzFTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ODoXI6M4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76A8606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 17:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ODoXI6M4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798480236;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ab6OKgv2zQhHwbw44dxOazeY9BLZMxmDeoTY4LYfBcU=;
	b=ODoXI6M4z1zDSMShtmnY9s2WstjTik3iT2pgFCbXsvZ0UTuaJvC5dqtGjediuOOq5i1DV2
	pt5IkNgtyXtCjk5jk/70HniIlheLxXSADf3pXK5VZ6px/SQ88w0lcX7gxOF+nrIJGHU3S7
	KhdBuZACorMijEy9Z3jusY6keErrPz8=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-349-AahMtxk1Na2AHdJMj0LWWw-1; Mon, 28 Dec 2026 17:50:33 +0000
X-MC-Unique: AahMtxk1Na2AHdJMj0LWWw-1
X-Mimecast-MFC-AGG-ID: AahMtxk1Na2AHdJMj0LWWw_1798480233
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9528b562a8eso672986685a.3
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 09:50:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480233; x=1799085033;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ab6OKgv2zQhHwbw44dxOazeY9BLZMxmDeoTY4LYfBcU=;
        b=iORj3iRyQeVcbMEpSGHFRKlPi/yCsijB9ucEPZAjqsVn9PgOitzV1IOpmAlgZ5TvpJ
         IalMr1DN+ZmQZnhpfYPoCktGzZMFPsJWW29PrcjYZ41iuhATtX3WlVjlcBNnLMGAI4V8
         sbSVbciZ0Y4P1S/SQawUTzOcMCpf5u8hle0A9T8uKknA5TW8pVvKKOubOpgqeA+GJ76v
         8/NFTTZNahizkizqhUOFoNHgaoMeE5xGTmiShvcTf5ynxWMBo68cl3IzuOTetuDn4c8l
         iMS41OBJqIv7wmALZTze7jJ2k9/amu5dFwbFzH+KKOkSFqo1dcwBB3FeZS0oIeACEjbn
         rTdA==
X-Forwarded-Encrypted: i=1; AL+hErGeZL/YDc0sos9RyOpTyApjDO6s2rVB/+3O90kyFJRsm/IlVQ5hrjpgJCTDBSZDMfM1+KLzHxWLSnHhdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdYno75I0uGnmsO/WMMJq1goZThupqlwIEqbWcsL0DNdqrDMz4
	IR2isrBmi7auvxIA6jrtLrsqUOSLYSDpj7LP1cvcJ+PArS2bqkBbXj6YYdkvgHU87z6y4CG7wJ3
	NcTcEvv1iN4cD6Aqv2XfdK/hmq94d+JSzZ2pKpPCBNNw8UH6m744s0Bw4Ba79UYNu
X-Gm-Gg: AZFdTZd7dQYXt+tszk58ZHSyUcKQyVJBUgSe7F0l38dVDCG2wzgjR3oAKdWQXeC57PW
	UqcH0HOYz7KnVO1rYw1NZ05SqVeTYsI4nQ2QM4Ojj07GPSMyROLxbRvW/acQwWJ8VDW7kYttgXD
	Yjg8IK1WqoxjOAeWRIqKlOG+nFR1f+jO5qAnheSNI29Wrvo5cYbFhH9b+irAKpijN4Pmc9vzSER
	bOoSHjBqfNrSN0OZjeYS4KuNY1u7e1xCaoMo8HKcbE27F7ImMd/UgHOHJ3FtsslJk1KVtK81GfC
	qc0qL0VfiY37fChMD7H/fExXux5tUVARSUfjSTuwsDz4DNbpjs9d9LDRcEg9DI/yPkyfwawMOcB
	WDZ/hXCLPGB8VU+0qZ2UJpWdUoyjTlYM32dNPsSLN4slByNoewM9fDhcmZKj3QGZGaC7HPUsNE3
	qL4kKFhIhetYZgHIfvty5Wv0MpsPknmxpcOdIBOcCJo54DW09PTjvzGiQo780QntDT8PAG3tKmP
	6jG5Iru8891BgQfCkVp2DBqL3QdG2tz
X-Received: by 2002:a05:620a:1711:b0:94e:55f:763b with SMTP id af79cd13be357-9562c9bd7d6mr4250597485a.52.1798480232676;
        Mon, 28 Dec 2026 09:50:32 -0800 (PST)
X-Received: by 2002:a05:620a:1711:b0:94e:55f:763b with SMTP id af79cd13be357-9562c9bd7d6mr4250594685a.52.1798480232223;
        Mon, 28 Dec 2026 09:50:32 -0800 (PST)
Received: from [192.168.1.108] ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9659dc0e2d7sm166355585a.42.2026.12.28.09.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:50:31 -0800 (PST)
Message-ID: <e902e281f1f01c9f4f795981acf04d9cb45aa7b6.camel@redhat.com>
Subject: Re: [PATCH 0/4] nvme-pci: align small PRP lists on four more
 controllers
From: Laurence Oberman <loberman@redhat.com>
To: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 regressions@lists.linux.dev
Date: Mon, 28 Dec 2026 12:50:30 -0500
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AA-nH7_DeYL9KelqHv4Uyl6lc78aoOt4uLmP_5CGOSk_1798480233
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-28 at 17:16 +0100, Peter Jung wrote:
> Hi Keith,
>=20
> Following up on the 7.4 regression reports, here are four PCI
> IDs for which users saw the IOMMU faults stop with dmapool_align_512.
> Each patch adds one entry and leaves the default alignment alone.
>=20
> The clearest trace is from the Intel 670p. All 60 logged faults
> came from reads with a full PRP list at offset 0xf00. With the
> quirk enabled, that offset disappeared and the faults stopped.
> The ADATA test also reproduced the problem with a 128 KiB read
> when the buffer started 512 bytes into a page.
>=20
> Dmitry Bakhmatov already posted the UMIS 1cc4:6c14 fix. The
> SN8100 and FURY Renegade G5 still need a comparison that shows
> the quirk helps, so I've left them out.
>=20
> The hardware results come from the linked reports. The NVMe PCI
> driver was built for x86-64 with W=3D1 after each patch, and the
> compiled PCI ID table was checked against the original.
>=20
> Thanks,
> Peter
>=20
> Link: https://lore.kernel.org/linux-nvme/azKHUPuxkPwG0A8J@kbusch-mbp/
> Link:
> https://lore.kernel.org/linux-nvme/CAB6ZMDzz8V1Jw0v9z8eVYz=3DcScD+GyXrX07=
ggjerMOtDGuv65g@mail.gmail.com/
>=20
> Peter Jung (4):
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 800
>=20
> =C2=A0drivers/nvme/host/pci.c | 8 ++++++++
> =C2=A01 file changed, 8 insertions(+)
>=20
> base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2

Hi Peter,

The series looks good to me. A few comments:

- Patch 4: "which was 128 KiB before enabling the quirk" reads as if
the   quirk changes the request limit. Maybe just say that the queue
limit was 128 KiB.

- There is also a report of an NV2 with ID 2646:501d in omarchy issue
  24197. That can be a separate patch once someone has tested it with
  the quirk.

For the series:
Reviewed-by: Laurence Oberman <loberman@redhat.com>

Regards,
Laurence
