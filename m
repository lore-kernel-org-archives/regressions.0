Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945402;
	b=nkgQFVjfNQ2wFDlW7ZXAZfW74PsAYXoQOkTnIMBiAJyZH/FmpxztBsKd+SV+TXxhhvi5
	 BmmFNAwpqLfKPg/TDzzWBMEioGTlkDwis7U+MR0C5zEUAhIWfcvy1AJYS7e+6nII6ea8L
	 xnyb3Z/JavE2kNK0PYsMvUcpeEMSU539ZYkEwkJOdpvhiMiDCFIIrPPalsuJhVeRDOvNt
	 pbI3IibE+SYM+ndJrZ5Y+o154jEcyjFYV8hN7XOx66D5HHhWpHJHCYXLFIkPnz/SCRRC5
	 +Z+IprrzDtl1CW0WuSl5/DxSXDAWdKDD+huyum20gljyQw8zzfwMDnNbboVY3PfnaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945402;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nvmSBNDGOv6dzXaZX/SkqAnY9Ty+yzmc1MOmPB0iw7U=;
	b=ujyOqPIlusf1lo1bsJgPmSf7OKr9aMrVFsq38vuSxr9Z698wm3EIQLT/adXusqMLD9sl
	 uhW60xw93UCUMG6jYpDLWSPXfSwGO2R54EpzSVmMFHYiHR5z3X2EdBwtdPbkUom/cdPyq
	 VA1MikCDoKFuiulm0Dx9KnvqrH8ZbkggxQXZil1OCbvXu1tHQPum7m1xD8Zao/BY8fnGI
	 728ciM8Tygpn5bTQZkdZIt+XGyQ7J9PosxEulaVCtAtkalXPs/cZAb2sTzv05AhQiceHh
	 nh1xjXAU1IT6tw2W8P7CTb+kM2NaNvpdiCXJ81QGb3OemusUGurRE4YquZqj7/uAxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoxLdd2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34C6606A336;
	Tue, 22 Dec 2026 13:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoxLdd2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15F71F000D9;
	Tue, 22 Dec 2026 13:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945401;
	bh=nvmSBNDGOv6dzXaZX/SkqAnY9Ty+yzmc1MOmPB0iw7U=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KoxLdd2nGVEZXln6XHm+O9ZOqtsukhM4YToUVkMa6dM5F9oD0mKdeIUsgmP5IBy96
	 z3fhrFG42xWaI1i8Wxsh7ULliO5RWGqliFhGwimuzLEbdGYayfWOsHkDQ4M3wZItV9
	 XKiRn1zbBsy6/Z8DfoWZtzKRRjR2tIUF1xYhr//Jb2VoKxc+B9TbkpIDmIijpDRnkq
	 Ayw16Drse8nDB2rk7+pbmvKEBajHOVfCCX4KAwP9GllF9+a5e74JSPRt3YDj4oXf2q
	 OAIb/mh4nuuJ+l3Jcrovnz7U0zhuZofdT+kDLry/O/dXRcac1/fbFFC6y1zeMaSl+e
	 kxuPAG2vuIMPg==
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree
 property name
From: Pasha Tatashin <tatashin@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
 linux-mm@kvack.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261222071055.597-1-kazuruuni@gmail.com>
References: <20261216102159.1434-1-kazuruuni@gmail.com>
 <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
 <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
 <ayesLWYsZz_OB3H1@kernel.org> <20261222071055.597-1-kazuruuni@gmail.com>
Date: Tue, 22 Dec 2026 08:16:39 -0500
Message-Id: <179794539956.2593083.11726110912018451516.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1031; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=t2jqlMaw+YRWjFOJDjcrs37hZbcLTHeoMwSNnXOokb8=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKng3WggxJrkXroIQZX1nf131QLFEeLudkbP9m
 Qmr64Lk+reJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayp4NwAKCRC7dyhM23N6
 3rKpD/wJare7Cru2jr0L5siJmvX6iZJPOpJjtLNPj/GyVRpgheYSDYpAqoLNfythjEVaaN58shQ
 6ycLO6nwKHnIgl0PIGvzgX1DCw/E78RYlJtN3Q2BT/wMvL4S9DtS2JSCS+j8KulGtPcMBq5P2DT
 Fk8fD+2vXPjNXATPsnEEhQmq+6wvkH66BgdY7WhbRgYinP9YvXuuG7l8MmYQ4CKZ1JqvQ8+SKJt
 qLAxgh32otygun87ZUYoRrbpOlnt7xouMIwljOPP6LcdOKNZXnVTMMFE7eFfd4oD+s6g1ohTq5G
 4IAXY0GBZABCXXOxZvZLujXVZ135XIQneUeoi6sC6rrMQC4rVSvnVMc0jIf+WEG9qY6suc0qtmb
 Fe5lI66VkSq5S6zF1ivVF/hFiy2OvHnLA05Wq0uT4zubVbjcaxVXKmz0ShDCkAtSlXNztCzIVq9
 7ORX0vLzxvM+Z68jMw+ar4EFPFYjD/9pBNfrp8F5WF2y6szjEZ97qhdo6ALI+TGY+PzEloZYAkz
 LL3gl4UTbE5IA53vjZi11XVMJSHkcuSt1su2rLxi4K7ksMw/P3Yf86xtyd3Bg3kRugLGQcFJ08V
 JnxS3KtmHhs/nWS3y/YopLEyU0yZ7OGFDIk5gBysO1Hf4wadL6FbdnAsuDCKR5mVIUDJhslhsGE
 c9pcDBIqrHg2Jug==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-22 09:10:54+02:00, Seke Kazuru wrote:
> Hi Mike,
> 
> On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> 
> > Please don't top-post on the Linux kernel mailing lists.
> 
> Sorry about that.
> 
> > https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/
> 
> Thanks.
> 
> > The renaming series should have bumped compatibility string, that's the
> > only fix required.
> 
> Agreed that the string should change. One thing on arm64: the
> compatible check is in kho_populate(), and early_init_dt_check_kho()
> returns before calling it when linux,kho-bootmem is missing. So with
> "kho-v5", an update from v7.3 on arm64 would still drop the handover
> with no message. On x86 the receiver would print "incompatible with
> 'kho-v5'".
> 
> Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
> and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
> present without linux,kho-bootmem?

It sounds good, thanks!

-- 
Pasha

