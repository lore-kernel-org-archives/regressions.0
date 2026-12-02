Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208889;
	b=x7EliJkQuhWttsGhvjvrYityGV9om3r69nFHDh5qeBH0FMlTswYimxxeZb8mQ3CivTJq
	 tYnWNS5k+rNRK39SKMafK82W4LQd7swXd2yZEOSeVFAK1FnHn1g2QvCcKAz/Bf0VXTSDg
	 z1DPACh4GHStmoS+pniqff1kivVuP++kvW9n792XZk4lgIksCDx803QUuKPcozH48RObu
	 D88PpA6VIdapy7BGg2qccxsS12b/6XdTQ0i0vkQkq/vhtArzmys0Ug3DtPGU6HmCcUKDn
	 3ll+MuRZSBBd4rBZG9mIurj+8EvOl0cfl8aJFY0a2KLGvCgk4JsNU+OyhaCkwBXfrIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
	b=IxmBUQSbaTe85xzp9Gzn6/qSv9pTA+Pook+/lWIcWpTvR6sXI47L4TLX7KtHJh8BwZRi
	 p6JMzABaUwzXwR207PzDU8Iun/B2Tet+fyhGWWrRqL48MB9Pd3r31MouaA8FVKgLtM4rg
	 T6qGYYUJ339kAaj2rwttddtGewPwpvCNpF8KIl0aCClKbi3emS8VpYLZu+tx9nKkyplay
	 /e21WLUXzfyEMIxHg5ZIfgM3Z2T9QoNKzX+hOHMmN5nQeketyrVrrYOLkQU9ZsYz1PlqA
	 lfk6pefvnR0SiNBuejFRYRIXrA9JhiMy+vvNcNeGGs4iz8KruRv7SmDUDiQ1bCPVbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukMuDLZw;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B424D606A327
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B424D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukMuDLZw
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b3d544148dso177869b3a.3
        for <regressions@lists.linux.dev>; Wed, 02 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208888; x=1796813688; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=ukMuDLZwejgseg3SxvneWeLfANTVjhsegJRn3+VtZGnDZLgQuJ9/qP2NcJXV6sqeiO
         vJNq6tD2GFjYFW4CZ93VnN5GPB4EzsUWzHzE5XXqz04Q60/bzpUeHKtvd9KZFIrmhJwd
         WEBvDM9U+9CmBNo/Do9RsZvSVTiR3SqFzpILlJgVtPI1QUZEzi0YhqMUNqyRG69JZd6C
         OLB1jeEb7EmPj0mfqKjbGSXKGXEQ/YATP0GkEV8rVCij9pCp93iq64ZuI/pz1GB5zmKT
         Z25WpOiREO09Lpv/Qrp0ZepIrn61IzfFli0x0YPqEGsUEkBSQ2lNWhT8a1Uoxsd9kx8+
         8QYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208888; x=1796813688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=CRrCdud7ndpaBNuUlB25TWkvq7aTO+XhH1KUD+lGF7YfGOMkXalUdMiRi2x+ouIKCb
         hLRMOHOpht3ZVt9Xz/rLdsS61xYcFgxXLqQPoOlaf5Vg1AwFED48E/hoih85qJ/3HWT3
         SCDw5y+gUlgXIEXlT2zUMsUdoirnf+DHsZdLvQmJ6+HxBqRi/3OBrypUJM1I31DV6vgg
         CuIls7ZoHHzqi8XnTIOztAjciLvAr0oskzP9wxpFB8VIU5uge/yHHTOcP9dGKnFrfaXA
         xphlAKACOzFLdXdRt8L0Nv78vOL+qEXp/yeSLHHQnaZOVVuI/JoWPGDtfkl1Yx2OEIss
         88vQ==
X-Forwarded-Encrypted: i=1; AL+hErFqgq9Nvg+eW0FFBeEA8MZBz6bJBiL1gpEMkQwCb379An64T37qNOgUSrcc0DKdTAFTEQ4jzS0AuHw4GQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/J4m52gYqwzFAGjQhe39ruqhMSc8NHLhdWv6gcqjOmO4P2YqXj
	yiLGCRgWlhnIRtRhcdGI4wtSujp/j9yrd53mJ8wg/prcTExeuMZWjK5c
X-Gm-Gg: AZFdTZfxB32uAkjygfBawblvsLlyeWIz1lcsH/0+dFfz7FLUZyDnbWV2X6UEI4i7uer
	KGUHPjkd+7oyAQfa3+eiiS8cVpDWJE/wjnCyTn4eTKIw1NSQNTxgqBJEiyKPMj29nBYWMRDyXdm
	gSQSuEXlorbpzNpskfgMdf+Ivgy+f1uRVfhpB/O8lRg6a+9O8fYVJkmifs/gEfPgaMCPoQQcimP
	nqLGUQNBLtYzFSGO5FpAN4OFgBBdeMnrl3keayM36ysEaWkdR/6jelJgfVFx4saAP6BCsTAQ42p
	bxeauwT/oCqtEKcUA73+8kJXDyO1X3bwkr7iLpDeotA9GkThzUs1fgpavXrUMbM7NT/RZxln3L8
	9hagTm4rlD7kU0FuEEdC3rxeHBxyTS70DlxZOJzwR3pIpgGpIbzFVeX0iKqTcKirsekrKvT5ZGU
	Tl7dCG62J5J7kBojJongk1mTxkLGni6AbPwxx0Q6uex2BdNOUOuzxKZVPFnt+q/yCsXa6kzYvP/
	w18aLNpUs1BJkjTntceOSyYPpGI4ywa1C4b5NAtAxWC4jGUAePqjhReZrbrxfBbJZ7U4fIZprbI
	Cd9+ZWKkWkLf9ZRSzYwuYAh5RYZ9KkJUL+B0qsOj471DN2Ay+w==
X-Received: by 2002:a05:6a00:198d:b0:8a0:8822:e6b1 with SMTP id d2e1a72fcca58-8c87b9cf815mr62425573b3a.3.1796208887887;
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1483288b3a.46.2026.12.02.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Wed,  2 Dec 2026 10:54:43 +0000
Message-ID: <20261202105443.403-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202091517.367-1-junzheyu1@gmail.com>
References: <20261202091517.367-1-junzheyu1@gmail.com>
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

Hello,

Adding the stable and regression tracking lists because the same reproducer also crashes on 6.6.163, 6.1.193, 5.15.226, and 5.10.275.

The reproducer does not crash on 6.12.119, 6.18.65, or 7.4-rc5. Please assess whether a fix or backport is needed for the affected stable/LTS branches.

The original report and reproducer are in the parent message.

Thanks,
Yu Junzhe
