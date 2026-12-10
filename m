Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869303;
	b=UzRVNk3mnitfvts1M5sqOVUsFgjgezDqtn8Rck6INzKCtdX5fUnGKtSDpLlZjg3ZdxYF
	 LQKB3TMaEFIKkje9jPyCaNRzt/Fdug+TV453SBWxbIGG66AXj6aPZBzA9rmj53E7WRrIl
	 7WEKJf/xG0je1YE+rmfZFlM7Vvc5meOLBizl/dHZOORFslMdH1jcfwvJ32WLyz1mcaHze
	 m+FSQElnGOg5CCNc7rrwzzSK9gxuq4beA5BSNW8oiDqX3tZ+YPqBXnYmyzPKiqoG8qJiu
	 gYxnWIWepHGKVWy98vRxBkbo/HhSXt/CIdXBh9zlgkOHWlh1RGuArXmYKqz/0IgDvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=O+4xBMI2oLlV+MSnZSLWmb2Tiz6iJR/6xL8rKePjqmc=;
	b=SyMUwG7gc5h27ElQSocfGWtbLqwNvho1+OVNrOxRSnpIOuL8rRJORE2I8MeyOQgYU7Id
	 +UJBBf5Cr9lj6bQ3TlIK/H89kpLNVNe7FbgoduWhemrsucZmH9htd9HQwFVRIVM4xJLCR
	 Evu1wn5uBmFdKmonjfm42rTY9ssKgKXJe26+Tq7epsSGqM9zq8J0qPC9Je/u1gH+vsvw/
	 ZBixTqxXL+5PbkfIwgDwPWSJ7FWWZEeoaxqrtL4XTg/W1H5ZRgfQgDlkE5C7977hLpNy2
	 Hj6hoIIk0JstMFOfHqCllVw0W12Bv9Pq1mPNiR4Er/G0UHaDbJ6WkyTYBA9XkNzfTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTxfy4fv;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08FF606A325
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 02:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08FF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTxfy4fv
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e62bd929acso54530b3a.1
        for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 18:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869302; x=1797474102; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+4xBMI2oLlV+MSnZSLWmb2Tiz6iJR/6xL8rKePjqmc=;
        b=eTxfy4fvDIRFSPHZ4LZx+kvpHhRyrJpOuJJ8iNQvySNnWG8sbJs2yLwJAtGmMaXkXi
         WEV457P+KJWA/sqvMcpEXFaaaiVvD30wIDcA0/Iom2ssbQHklg3OsmGxYvDGl8QJZnE3
         jBgsizvwOxq6ZboJXar02blniXEBc2EdXPHenfU1nJlXHVlLBbiArjKQ0Wn6udJFMitw
         6yZjCILYtqErGUutbquVG0GozsPCzckgIs/9pEGBuIjkb+rCvTOFCALmd5Ovoaphh1Zy
         Tzud+TRbRpdrwxamtBbbN3dSqueLhmKp3O5GsVqIuSj5G14PxR1PjRxlZtUT/FGTDtXF
         cs2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869302; x=1797474102;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+4xBMI2oLlV+MSnZSLWmb2Tiz6iJR/6xL8rKePjqmc=;
        b=A8Ti11e8pS0aoKsefT4TmFo3CwcvbslRQg6RY5GHNsuLpBwy4GNVOx0+m69pT464He
         LE4Vx8+idAUCsPBZGB7BWPeDj1NdBUPLM5Gx20grmfqvZ2VPxZCKBnIcPsZ+kiYcHwLV
         uT/yt89KItPntn86iF5QQHh4uPjnbR9SpJVPH7tcaSRaIYyJ8AugD212rtMu/gTK0tqz
         +rDePz2TbBlYqrXBSG+cwZ7pUUyoug2fItUGITsS8QANbj0QH80814c0T7V4Nv8yg6+4
         8OE/ukZB2OBzYnuvlIBxRywbF1VV3UCU9vWLk7MSvSch/UHDyUMegm0txx0rpwGEyJA/
         QUCg==
X-Forwarded-Encrypted: i=1; AL+hErFu3vRR/5jSuw20GMlV04i5nFJB2vpjhHynbs+E6FU1/YMlWQ2QcI0C4PjmHwFLkUBpLwXDeQOhzVOk1w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFU39vBLKIEuOCGJhSBWqQCf85RhTiB7165YpaMpiADnKqRECoh
	dgRXsJ+2tHPGKw15we0QPeGAO0oa4DKGRba/J5/YXbSv2op2REkG4clI
X-Gm-Gg: AZFdTZeBxcGoTgzDLiKJ+/4UdNu6MJ66NDBgLiZzQWhfgPIbkRd20xCWjTLDZl9XZxj
	dVoJY5wQcNeLmFNFGkFYRFA3++8OXh1qm8X0p4sP3wdYnsS+/nAohMkiJIYMLHXiIgZkYgBBj/x
	LZ0kne3q5Zz1zr8Go6nkKr3j6Kn0+rn9pf3A/wRwH+5ljtlqIETn4rDUgWMbPjU2D6S4BiavB7C
	Z0E7EOxEPxyVKSdlSQa8C+NOGHHhjX4gDiudtSwRg0JR6TZWvP2AZjWDdha0Og9K0Y+8LIrgRWs
	o2VGZxMftpXywLCUCkYOyEULNyq6VraY0kxJhkLEIDxtrUTMaVND3Wwsrnusuiod1UvM3e5+7sy
	/Y2DLmBCdf/lpHfL+qX0xF6kLiW4KZRMjuthYRhuUYrHAdxMx7RFga3aAlsjBDquOQWy3MexJbw
	lJo94EngpBTYfOzL82xIVMjd7z3oi+PhJ22L2Rr0ayBwwYGtfBoZZm2W3Sg6nv4gF3xASNSrxrC
	d8RoymZCCPzcMAdjan2sup4RLwNSDsaBWZVfp2oW+NJBtLvrjU95iNwn0Qc31+x9/D0+7tWt8U5
	7hiQc3cEc9fQoQapea+/yGtowQnTWBQQt2T/HaB5Ukwv1z6QeQ==
X-Received: by 2002:a05:6a00:1898:b0:8e2:bb3d:bb95 with SMTP id d2e1a72fcca58-8e4fffae139mr5271093b3a.49.1796869301660;
        Wed, 09 Dec 2026 18:21:41 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e6b52ea479sm249549b3a.13.2026.12.09.18.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:21:41 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id F2C714163B7C;
	Thu, 10 Dec 2026 10:21:38 +0800 (CST)
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Michael Walle <mwalle@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Thu, 10 Dec 2026 10:21:31 +0800
Message-Id: <20261210022131.337933-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <871p7q6bb9.fsf@bootlin.com>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com> <20261209014028.233661-1-chengminglin@mxic.com.tw> <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org> <20261209090009.267177-1-chengminglin@mxic.com.tw> <871p7q6bb9.fsf@bootlin.com>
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

Hi Miquèl,

On Wed Dec 9, 2026, Miquel Raynal wrote:
> Isn't this already covered by the patch from my colleague Paul?

Yes, it is, sorry I missed it. The MX25U51245G is at SFDP 1.6, so with
Paul's v2 the octal page program bits are skipped and the write
protocol goes back to 1S-4S-4S. I won't send my patch.

I left a comment on Paul's v2 about the revision check: these bits are
already defined in JESD216C, so < JESD216C should be enough.

Thanks,
Cheng Ming Lin
