Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397163;
	b=aAZQYM+MFL2dI2wngQy8P4pTtN8xZ6FofQgJ98OR8fz/nKlYX3uriNIVpx7aYDoTvCH4
	 DR8o5V0tC77RIzgu6c38QmEdxFPam76RJcyrjVutksnEBQyMuQeSPN5iV62TA8eMiUfHb
	 ydOwg0l+OXsFCT1kVKkqm7gGKLbc9VTFq+ai8E6sXWstaNSlhhcPZoEdUDUuGL/k3wTxW
	 NuYAUWoq6YERhZAGNdNpnE6evoXvGCxj38XpdWR4BWS9svDO4UZ+mphmeT6AMLPfftoev
	 1I1nBuKBTaFDQRml4pvmOfZ0FtDP/tPXj0KsMfUUrO6enpCsskUBHBjAm1xE2CdJf7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397163;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=hlIux87Ij2Z3bQPBLKxeQu+BZdFe5pZmi9/qw2hI2bw=;
	b=nD6U6yz9gOeN8dqGfQhVsiYhEBxc4bTcqy62QAbLo0v+Asa6qFEaFVIAuIbkE2dgHvFX
	 9HgZ2EPuBlhhLbJw2Cn6xsIgSl/N40qOF87waS43NAMRYxyAxZ16Cwd05PceYBe/yf7As
	 FAPDOnQcP1XPVOsQd1rwgENZvFkaXidS2gHNdC4U4ro1J+dg0DNhApH+8T2pRD0d1SjAM
	 vStoJbzrANT03sR0ATjZ3SF7ULuM5N5WsJ1jKRcvxh3AUN5a1XBQqoSdAmx+qpm813VDL
	 sFeldJAX8DdpFj1+GKjy666rzVmaUsv0bo6NbuUx3bwBejLPHZBcg2rxJ7JdDYk0kqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f0HlQz8b;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D53606A334
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 15:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D53606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f0HlQz8b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796397162;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hlIux87Ij2Z3bQPBLKxeQu+BZdFe5pZmi9/qw2hI2bw=;
	b=f0HlQz8bp/SOuO4KNFTHKKVob/RK2KapLUICRw/PgQR8ddeiG7X9TT78OQwla1LXLEjsLy
	0Wn9fS+acIg2HsEU3K/SrPh9u62uPJHE+Zx+Ws4wWUlTZoJ64UlqU6bevZQI/EtLBidN4c
	RI1uflHGYciuAcx2T+ykC1NsSpr3t7g=
X-MC-Rep: binary re single
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-371-9KGAoHYuNCyppyNFTg3iUQ-1; Fri, 4 Dec 2026 15:12:38 +0000
X-MC-Unique: 9KGAoHYuNCyppyNFTg3iUQ-1
X-Mimecast-MFC-AGG-ID: 9KGAoHYuNCyppyNFTg3iUQ_1796397157
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67c1c64551bso1611576d50.2
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 07:12:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397157; x=1797001957;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hlIux87Ij2Z3bQPBLKxeQu+BZdFe5pZmi9/qw2hI2bw=;
        b=vB2SJSya+b/NpRTPKWL2VnffJ0ZRpNiTtVvRzgveYiPe8D0l1SzjdJ9yJdgoo/3lOo
         5BYTOPtSeLSBHBiqckQ3RK/2KuYZH4XEWslsFAHvouV1CUmoQYWgRrVjpt0OZlsS94Rp
         NzwRW4xAbnWUt9VhtCrF8O+XiCvqcB34ScHvvZLWJTw3PGsRayJgS1xGOO6+gMpxoutx
         q/BWMDj1858S9yf0gRhbqQgDTO0a9dr6rmcN91XSAFyNb6U92jD4Q12Z9O/nFTxlAXF+
         Lch75zgiZowCiJEZmpdOwPuvHXik4+r4BC4nyj6NzU1resriQ1CnPMnCPGtpUoz5Bo57
         NWhA==
X-Forwarded-Encrypted: i=1; AL+hErHfoPIVANQZK1C0QUl7TUXAoa99a8cG/Ty9rCghXByML9oevCzswDcU0YC4LuZj+Qg5VqM8y/tkHxnzeg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkEUI7lTKdMhRwiBARTqE+AYW9J1MqpaGw36rSoLK3D2KbVkc0
	TDu5YSa3SUSHSIv9gY/lg/rG3jkS2cgR9ZqJn7tEP6bZUxSNrywVpQoxiyMhDtgtzNLC7MDsr6A
	YcKx/VcmL3se6keuAOQ88ro94ERUbGrVHPiurlnwb9inWWkaXYnY5GXS4b9SsubIGLgiV9Pp4Z2
	4taJx435MsjVMjVtnEj4VVzDPlVaEaxxCQ93ZbLCI=
X-Gm-Gg: AZFdTZdOmHw+4cFIXXrWGCSfpFRFolfAJjqv3GfhCJwYuHOuNPgXerUCzNpjT5EypzO
	fnOEn8zqdyoSXdw1UA+/K/9JHbezOMWcF7v7yJEvQBllpN0u8GXonOw+LUo93pvWTYnPRnNiIM8
	b4bSJtErCXZSCd0rbYHtOXcT9U7h8QTwrsM2/TogFwxEMwJQjLZp8683VS
X-Received: by 2002:a05:690e:c88:b0:67d:e9c9:8e0c with SMTP id 956f58d0204a3-67f6ec69e0cmr1344795d50.25.1796397157508;
        Fri, 04 Dec 2026 07:12:37 -0800 (PST)
X-Received: by 2002:a05:690e:c88:b0:67d:e9c9:8e0c with SMTP id
 956f58d0204a3-67f6ec69e0cmr1344774d50.25.1796397156899; Fri, 04 Dec 2026
 07:12:36 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAMgFczAf+kRMSxM3BLzFMquuhGhqxRbjWDP9DKiuNQaJrt0T2g@mail.gmail.com>
 <CAKfTPtB+n6vuozMZYV+fBTgFDvP4z0K0o99GfKvzWoyj+jbZYQ@mail.gmail.com>
In-Reply-To: <CAKfTPtB+n6vuozMZYV+fBTgFDvP4z0K0o99GfKvzWoyj+jbZYQ@mail.gmail.com>
From: Jiri Vozar <jvozar@redhat.com>
Date: Fri, 4 Dec 2026 16:12:10 +0100
X-Gm-Features: Aa3M54rRP_fb2VyMAXC5OoExDkxRJpNS-tLytL52LRWrpbPuwi8euuLJi-gQ-iE
Message-ID: <CAMgFczBOz-no8ErNVh9KHyFiXzmqwSFK_37dXAvkAE72xUpPtg@mail.gmail.com>
Subject: Re: [REGRESSION] sched: 333238da9a19 makes 1-CPU TCP loopback
 ping-pong ~25% slower (lost wakeup preemption)
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: cP3O9gRSzEj2ERnZJbv7U-S1xWpwoKcZ8m5S47veqRE_1796397157
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 10:15, Vincent Guittot <vincent.guittot@linaro.org> wrote:
> > - Is this an expected consequence of computing the requeue lag
> >   correctly? Is the 1-CPU synchronous ping-pong case acceptable
> >   collateral?
>
> Yes, This is the correct behavior and this is something we discussed
> there as well:
> https://lore.kernel.org/all/CAKfTPtCJVBpZNm7bVUSQZ01Q-iStNZvdz6BiNw1NN9+7y0+=mA@mail.gmail.com/

Thanks Vincent, and sorry for missing that thread. Our traces match
Tianchen's analysis there: the wakee's lag is reset to zero on requeue,
the waker stays protected, and every round trip ends in a voluntary
switch. So we will treat the TCP loopback numbers as an expected change.

#regzbot resolve: intended behavior per maintainer (correct lag
accounting on delayed requeue), see thread

Thanks,
Jiri Vozar
Red Hat Kernel Performance QE
