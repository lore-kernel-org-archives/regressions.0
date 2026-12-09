Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809283;
	b=M7r5lWaGnmFGu7+M6NNR27oEHFceFZQsYv18WfHEEaguHVCGQ53UvITT0TnaPEarEUIw
	 0ZiJ3cWd9r4VDKKiSPJtLcgKZsqA9+bhH9CdOGZFhBbGgX4oNozjv63fsfn8YGudjDQG/
	 LEcp5izG8UAKuSGHXl4sn5dEINjvs2gHY9fYXgz/hG4KwSIOPMLNJnj/nGrgOuDTvqeid
	 WLND1ChB2FUzgOXNo+y7IpXmerCFtQd4sNxUnbqN5y/sW0NTTdDzJNsFhhAm5kFDGY4oO
	 VY3sUOvh0ieXIn39HqBy9D0nkSgoTjNiRMmMnXNOoe7Mv2Ear38Q7ZBAQEi+0Aq3IFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809283;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=4k1CFFvivWwqcpfmq2FGoJy9VYjvmhpX1Cz0V8D/EUI=;
	b=j8yG01C6zqu0AwpfGnsPDVtLRFeEqhE9j/OC7H2tQmiQHfrI8Q9zcMjI51MxzOMdHjEA
	 n82h2FKNR/IIyMUJGYYAUmLw+DnHhMZH7pouv5/LoSAIYBCtSXzT3814DqvNbWE2ahBbD
	 asvR+E4h8XYja9lKZEGmqXkJFpAvkCNLYteps0oCXN30LaNNB/BVRAQ/KSKqbvUMBB7PC
	 M46nT3eFkzJ+5/eMAQlW5tGsQA400+I4nVjD/uV4z4H9OneC0w/vvVXGzXjaNNJ4/p1MB
	 oW2Nfsy6azhTn/jAfxAC6vhzF50PZIE3+659b89FHE6pCXR/JJ0aE5BlqyVi0gqZYEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="fA5oc/rY";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAC0606A31D
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 09:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fA5oc/rY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C2BE8C08C91;
	Wed,  9 Dec 2026 09:41:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B7210601DE;
	Wed,  9 Dec 2026 09:41:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 323DD11ED065E;
	Wed, 09 Dec 2026 10:41:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796809279; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4k1CFFvivWwqcpfmq2FGoJy9VYjvmhpX1Cz0V8D/EUI=;
	b=fA5oc/rYGOkzqoqcr6oBbfFbquUK5QCthBEvB/cVMLrEV1T1tmq3MoOgiPcv02/KxhNAR1
	953kt0yiQeG3ys4x4G0+gpkycHAr/HhVwBiGNfAIn9eU2ARfj8P+TJZuRST6AkBs9aels9
	xm6JLni8iyEoduJ5IDaTeUsHZDVL4i+5fobGFvOkV3rhRpfEEPKavtJVZABYRBBclog19X
	OXs+iUmO9ff7uMkRBBLl5h/q+dPX/F+KBB+6N7be7orRrygwXmydt8f7UdaaezrOY86dMY
	/zrRlkUfSag79esT4S4Rar2YqIaiQxfojMcMoWDQfm/GxZf0j+HzfvfUkPAwbA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Cheng Ming Lin <linchengming884@gmail.com>
Cc: Michael Walle <mwalle@kernel.org>,  Nuno =?utf-8?Q?S=C3=A1?=
 <nuno.sa@analog.com>,
  Pratyush Yadav <pratyush@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Alvin Zhou
 <alvinzhou@mxic.com.tw>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  regressions@lists.linux.dev, Paul Cercueil
 <paul.cercueil@bootlin.com>
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page
 programs from 4BAIT
In-Reply-To: <20261209090009.267177-1-chengminglin@mxic.com.tw> (Cheng Ming
	Lin's message of "Wed, 9 Dec 2026 17:00:09 +0800")
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com>
	<20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
	<20261209014028.233661-1-chengminglin@mxic.com.tw>
	<DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
	<20261209090009.267177-1-chengminglin@mxic.com.tw>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 10:41:14 +0100
Message-ID: <871p7q6bb9.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

On 09/12/2026 at 17:00:09 +08, Cheng Ming Lin <linchengming884@gmail.com> w=
rote:

> Hi Michael,
>
> On Wed Dec 9, 2026 at 9:40 AM CET, Michael Walle wrote:
>> There is also the param header version for the 4BAIT table. Would
>> that work, too? Unfortunately, I don't have access to an older
>> JESD216B. But I guess, it should have been updated.
>
> I'm afraid not. The 4BAIT parameter header still says 1.0 on newer
> parts. Here are two Macronix flashes, the one in this report and a
> newer octal one whose SFDP dump is in commit f0a499acb4b6:
>
>   flash          SFDP  BFPT              4BAIT  4BAIT DWORD1
>   MX25U51245G    1.6   1.6, 16 DWORDs    1.0    0xffff8f7f
>   MX25UW51245G   1.8   1.7, 20 DWORDs    1.0    0x000f0643
>
> So the 4BAIT header is the same on the JESD216B part and on the newer
> one. Only the BFPT revision and length tell them apart.
>
> Unless you see a problem with it, I'll send a patch that ignores the
> 4BAIT bits that were reserved in JESD216B when the BFPT is JESD216B
> or older.

Isn't this already covered by the patch from my colleague Paul?

Link: https://lore.kernel.org/linux-mtd/20261203154644.144198-1-paul.cercue=
il@bootlin.com/

Thanks,
Miqu=C3=A8l
