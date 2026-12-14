Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289295;
	b=vIuIuLSEYAIFOYNCvBIHaMpNjehR6h6AVIMmdgyZxNdTnhad/9vpFaQu8HWQo7fP1CIv
	 f9T31C6UOmuRRRR9Qp5ShuR/1f9OlaF6Xh49blS9uIf+KmwrMrYsVzN2m9CZko3kSZPQQ
	 11RLgHVWNSqn9UsoAVEMoQHmNWiVHpv6ierixB84tOWz57O/NQBuKq+fyRwx3jCYEbDc3
	 cc9EoVfQKbslAQDadfCPjnccwLgFlhFpAjUUK46H6hk3ctUYuHqRAdkpJ4dJSxP1OMzv2
	 bEnAooYfmbeE2f8JBhETBY8Kuvqg83lVSTaMDEWrEym7jRCBxFXPNUgxhadAoE6MnnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289295;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZT9b+CjGk9A6YOH7JxNmZkSjorQB5gGIQb24FlkV64o=;
	b=XAyccG6WYQBh5gsGC6m2djsQuil4i9xgjxAqUWVb/MJo91CBIDdjFJafdiXQcu93DRid
	 daYKK+k85x8r690IqCaB8LyMilUN3VBbEn1EKH8B7fZKh4xcPixYxNuPv7byce48PZ7C6
	 MNfU4Xq2DhMkgOz6srJFojqYvYWq6W5LD+2shikBhrpptkcBGQVhMn/6A3WJKJGJHzYsd
	 vH68oaDsaIf6E6r6MALLyujP8uw0AtAdA38+2ngOkWLwBsOCUwo205wuoA6Kjrf1tgXlS
	 6IDBG3smqIF59MSfUlZzCKQZXyqp9ak6cbgOa3MjgT2ItAf+i/sqlbNNQzQIwzEsNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=pzl5obnx3be2ngig4z6u6e6djy.protonmail2 header.b=lbfj10Jl;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3127A606A33B
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 23:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3127A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=pzl5obnx3be2ngig4z6u6e6djy.protonmail2 header.b=lbfj10Jl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=pzl5obnx3be2ngig4z6u6e6djy.protonmail2; t=1797289277;
	x=1797548477; bh=ZT9b+CjGk9A6YOH7JxNmZkSjorQB5gGIQb24FlkV64o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=lbfj10Jl1xJ/aZNDakmOJhbMyuJ0gruYSQJ7NgGIHe99oAhLm7ClAn/hzyL5uniju
	 bipOpTabKDpP2QfRyGDTIlOgzdwhlrjE58xilX1gh25hkPBvcsJqnxAwkM6W5UEdym
	 KLV64/l5FvSwqwD1f0DOi/ZMOVvEWy7kgI5o0Eq87zH6VedcKd7hfqZdqG6xOL0yok
	 zWVNh1ZP8Uav3r3VI3M7qyBxEAFGR8w95+cDRMCMXqAJM6X4ABiPNiEb5RAikYNq5P
	 1vordGtXHcpxCH4JcnT23c1gsNlU+bnJdJHDEE3j0aKH0ECJhJ1UVgqY3woYy7V2IQ
	 P/T+lUa0sfEnA==
Date: Mon, 14 Dec 2026 23:01:13 +0000
To: Sasha Levin <sashal@kernel.org>
From: "matt.doerr" <matt.doerr@proton.me>
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>, "macro@orcam.me.uk" <macro@orcam.me.uk>, linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: Regression due to e9e726107170
Message-ID: <6ho4QYQPlVCl8-Z4kmYbtExxRMiv-a7UeOQYEtrwc4eoVFlGqZONPsLHww9eJQ7U21O4x2hZ-BENmqNnZkFkSh-1t28YtIcEPDHFIjA6Ndc=@proton.me>
In-Reply-To: <2026-12-14-1-daily-reply-0003@kernel.org>
References: <fspGJefcb1lIGeuOswT1bKIsloYOL0r-wtq3O1oIGggfjtvuhW1J-9EYjkxRWmU12W-BgDRKYNTyGoTZNHpPu0DFb0GaCLuYmaVMaUFey6o=@proton.me> <2026-12-14-1-daily-reply-0003@kernel.org>
Feedback-ID: 241567555:user:proton
X-Pm-Message-ID: 1317d0bd47770d483a22543677fc46f45944dce5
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

> Could you check that v7.4-rc7 hangs the same way on these machines, and w=
hether [2] fixes it?

Yes I can confirm v7.4-rc7 hangs the same way. I applied the patch from [2]=
 and then v7.4-rc7 does boot correctly.

> That points at a second change between 6.12.96 and 6.12.121. Could you bi=
sect that range with the write still commented out?

Yes, I'll start bisecting that range

[2] https://lore.kernel.org/all/179543878283.1348.10115969159184460350@gmai=
l.com/

Thanks, Matthew

On Monday, December 14th, 2026 at 3:09 PM, Sasha Levin <sashal@kernel.org> =
wrote:

> > I can confirm that linux-image-6.12.95+deb13-amd64 works just fine,
> > while linux-image-6.12.96+deb13-amd64 through at least
> > linux-image-6.12.121+deb13-amd64 fail to boot.
> [...]
> > The issue starts with this patch: e9e726107170
>
> Thanks for bisecting this. The same change is in mainline as 72780f796468
> ("PCI: Always lift 2.5GT/s restriction in PCIe failed link retraining"), =
and
> v7.4-rc7 still has it. It is already tracked upstream as a regression on =
a
> similar Intel PCH root port [1], and there is a proposed fix that restore=
s the
> device allowlist [2], which has no maintainer reply yet. I'd rather take =
the
> upstream fix on every stable tree than revert in 6.12 alone.
>
> Could you check that v7.4-rc7 hangs the same way on these machines, and w=
hether
> [2] fixes it?
>
> > I tested v6.12.121 with the same `pcie_capability_write_word()` call
> > commented out, however it fails to boot.
>
> That points at a second change between 6.12.96 and 6.12.121. Could you bi=
sect
> that range with the write still commented out?
>
> Adding linux-pci and Bjorn.
>
> [1] https://lore.kernel.org/all/CALJR0nehJ5+d7MrPk8rxkNmee_1L5FFsvuF+-swK=
1nyJ7oJJ8A@mail.gmail.com/
> [2] https://lore.kernel.org/all/179543878283.1348.10115969159184460350@gm=
ail.com/
>
> --
> Thanks,
> Sasha
>
