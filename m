Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030219;
	b=oEEL/j7VpVDCg/0xPVx8sEF3Tqwks0F6XTnUuZEq+sLhdQnvWLa/ffqw0He06SZFsbPk
	 G9zLCU+kyKsLuV84e4oIyc0zHqY9ht/0VFXceOBkJnSeLDe0CpTPeeZ6S5Kx5BqKeB5P+
	 c4KFT3+N4eDM4za6L+2CFtpRIOyKftZIp8QRXhEQugEeZAKybuhH3nLQvghPxNgrSzLl9
	 2V5r2W7szHzl6b1J4248J4m2G1gG95BBn+uwkj0zwZx4PZOuq8jEHEBT8LF3z7kNEd/4m
	 rUagVPMcV8jwBMvlTQOuO2KyDue1IrlWKVYf4Tc4gbbr9tRa2+bZvyVduhaWkEqm6jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
	b=VFKkFgiM4RCWbMLwvbUK3smSNf32PovJfK2VdECpZG/CjzOAGu1RISD4jezZV/h+wNNw
	 I1MUpc40wyZZazVKhSSFThWuRmkEdlYGaKcxKmyWSd5h0DoGnf1enTQ0Q15PJRuMLVKQK
	 TJQp5b6eM+gkAKXN7qVhZ3BIOsmG2jb45LpmpMnwD6pdvwYcxUa1cMz+v+kIvx9unDdwG
	 lN/3GuKNUDve5pAQsxyJjNDQXWauoawLCuRdqOIPMqMXwn0FbK2MrAeXCT8aEsCZMapAp
	 WKlA31M1laZYEPyEtXNCUqd2/Z2ApWAwfNofenJCmX5KQIrqEFAdnvWyJx2XOXVizmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+wStTpE;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389E9606A325
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 23:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389E9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+wStTpE
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so232828866b.2
        for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 15:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030217; x=1797635017; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=C+wStTpEvGVS57iEAmuwi8m6xAmhy+Q1d58urdTxqjd5/2NiIFExTf4ECgP4liQKPp
         O/VEzAr65Dt7vixJ12D9Z6paKR/DoPAYFKuBdqGVFNAo7II+C3g3LFze/DbppVhTnvzl
         1LQRA5XshRm2GhIcySa24m545wzHkMjzb7ifJc3BXnujsfxxKVTlzwRMxvbiSkIvzS0c
         uYx64U7stNAdJfa3LlLEFOo/O/LH0/Xnjl+6Dte4XiUMy81GijkJiKUxv2ycPivYE+wp
         NblyzSgTWyruI2OkP2IItsvNJtuUOKKgVvxIHztKNsQ9ZlxtZJYRkPrA3vr24IdTLXeH
         sbeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030217; x=1797635017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=WkIW3eqnPF9fCNhxnsI3CQUUXoj1fM5jDN4rXfFJPtck7s52Kkrz6FvCDrgFDMMIf5
         1lLEJRO9kkJgNvDUiipInDsKjpEM5KB4/8ZS58u0VEoMQU8WTgctHrFxSdoajCR1Bfmz
         Jwa4hy26N62DhdgUGpveCaVkb0H1lhhr5+l/zMtAgZkah1fPQ9EV+a+z2//Ctxse58I5
         XGd+ej2352IA1HDl/8d/rHWNicOTYtyEUu/sxryaMwvTOQeDJNT28ccKdB71bhBoDlpb
         SIrg6Kv+ODBDGkAb752WSC0i90l7HezmEV8TKSe+i0embq9F5thlkOIX5cAcpyrjEGiY
         WN2A==
X-Forwarded-Encrypted: i=1; AL+hErG9W5hekr5565Yu61woNJH1YjFSQGFvntN91WFg9y0FRBpAd/jpnyAhsx2DXYFx9FggMzQsMvGDLMj2og==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKy9s8DXwsY0rZBP0p7n2kkgRXYRZQHtN/qg2sQAusHO9+6J++
	fnaWy9Hde9w57+cnC9R1QK8eKn13MBkGJRmP/pzKM9FC8g6XTHdY++sx
X-Gm-Gg: AZFdTZeatWTDziZSxfBx5ELvaUMHdMlP/I8YjV/dHdZEhAbBxl5KUI3n7rBInTSlZ6t
	Zr97FN2acyOTsOG/7prRsTA9iCncrKuuAJq2lP+BI3yQ04QtMWrrJnYOJxNpyiBjf1qIW0g7nyC
	gI80r7SKuLQWUAF42MDb2aZDipLAC6WWlqdetnAQtmuBHpVfdh/nl5quuA9N+WqBVtNPgGhcwK6
	WO1yQzvCkTXtUg/90tyxP2H+9UHzCi1gZUREnn8lY9eApMVVlHE4fvFul4Be/6ylbP5DniKqS5I
	/wJaB8kn0uFZolsq0sh0IbUneNZQbE3U1UVKgG8rjpnDgHvvUv2Xym8bUbRKtCP/J70nYPevV53
	PRafvITR3hJVDUz0UFkkZnv+Jd/dFrh51itXYlVt6RMcYRwYYldHPq8F7161E5i+YMQaZM/ijgH
	q0Y8PN9a51JZy0CZipJy+Fy8QzMomB81tKE6ueSUJb+YWKYuGVA86dQmL4zL+wPdvgyQbh5nB7k
	wrQ6iOrfvENXutgkseH87jmewyVziHlgbNWVBxrtJ8OqVkERkkfAJl2LM+eBOsrsXh4q8N2JhtS
	OC6j13tJz8BeywGgx2+cy/+KjJDaLJ6X+/NwTaAuL7Y+NwqqxgZikCqg2OmPB3sEpU2dPIRyB70
	=
X-Received: by 2002:a17:907:3f1c:b0:c55:c418:4c30 with SMTP id a640c23a62f3a-c55d1155e7amr295155466b.32.1797030217287;
        Fri, 11 Dec 2026 15:03:37 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae8b0sm130200966b.55.2026.12.11.15.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:03:35 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: Laurence Oberman <loberman@redhat.com>,
	linux-block@vger.kernel.org,
	linux-ide@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Johnathan Chan <johnathanc@novasilicon.dev>,
	=?UTF-8?q?=C5=A0imon=20Posp=C3=ADchal?= <70sp@protonmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Baolu Lu <baolu.lu@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	David Woodhouse <dwmw2@infradead.org>,
	Will Deacon <will@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Aigeus <info@aigeus.net>,
	regressions@lists.linux.dev,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabled
Date: Sat, 12 Dec 2026 00:03:17 +0100
Message-ID: <20261211230317.809355-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> Since booting with intel_iommu=on,sp_off avoids the problem, disable
> superpages early during boot with a PCI class fixup when a Haswell
> integrated graphics device is present

Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
this patch, booted without sp_off. This is the AHCI case I reported in
https://lore.kernel.org/all/CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com/

The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
superpages"). There were no DMAR faults or ATA errors using the fio
reproducer (30 s, 12 GiB read at 411 MiB/s, err=0) or with a 4 GB
write in 4 MiB blocks (dd bs=4M conv=fsync). Before, large writes on
this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
ext4 corruption.

Tested-by: Łukasz Sobala <lsobala1@gmail.com>

Best,
Łukasz
