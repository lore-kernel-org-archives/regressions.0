Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722252;
	b=I0BdofQwj88JnuW6ejx6eSOqYKbhpXDQY7LKNF4mEZI/BfMkHIgEhWMJ0pEndKSwh+z9
	 OIxr4VMN2OP/U7oV3flizYPqLYF6lNaN9q79GvzwX5EOmGRuy0L/8PM9UmEyCQ97BGK7G
	 hZbzuVdFdiVMFj1Cggl9Mfaheop+m4i7nE6473kG8hTMp/vSVw42qK0ll1lmUKPx8ZDQz
	 hGKYjnJpP+BTi+RsIrM2uukZW8lEZFaiH4AxBUlHQg/SX6ZhCtXrWz/NGARxWcRL7q6p8
	 gQSuFMPOEO04AP5AKtV3+G5O3opcleI+rQds0oHWWiQLkaOjy2VO/r4eOFzcuJRKo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KdZ9W2/9NiL9nPDEiPtt6661bLWIUhrKn1oIqR5+dYQ=;
	b=PgCFqKQ+AGsSaIz0qEOPfxDrNLYJUZXpVZfIGJbN2t1IbIQut28jehXp5JLK/xg9z10D
	 BGkf4st9mBWzzwdyzd6ikFA5J2ogd3Zz5WDoIiDXrQrP5wJ1bKebTV8bsjF6aYLWv7D5R
	 8ylldQNOqS2KpngZC0C8fG3Obx5HtnLCg9YAMxIM79bHOajVZNIV7lA3m4vaDVSROY0aS
	 3RNj1ANCFc+BZ2U9cCTZRtx+EZFoPP/EmgCmbjkV262tUrdbGmnGuOIBotI0IzcxfgJ5s
	 yRcZcdJwOjVRqbdiILPy+4BGe1nJSnyTsJOsul6VIkeEF2AYuXptcENdKl66DeOFxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bu5hxyiJ;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F02606A6A7
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 23:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F02606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bu5hxyiJ
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-560479d5bbfso32311561cf.2
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 15:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797722251; x=1798327051; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KdZ9W2/9NiL9nPDEiPtt6661bLWIUhrKn1oIqR5+dYQ=;
        b=Bu5hxyiJi9+P2juErqa551I/WgNYZBXg+ieONnGAm7qVMqoCF2jckRw4QdH6xzTOts
         rqo3h/GzzvrsZNQWLnlHSffENgA8XEVB4Kihf4GofXQlpCdnxkEFpF1c3PqCqFVyATqC
         03xojfqRltKbut/3ZxwGZ993UYm1NlM4WYESosw4gNh/84BeYxCS9ivrw7kxAfUwKVTl
         IveBYmZOgCzxH0ifsGbewa+HdploTG7p83q7u+b0HoiEAjOM8WFHX/kQO8ZQEjD8ejjQ
         Og34Z1ROcJTfUbC6I78+ApbMq/XKmK1fN+e3NMTMLNduNM9eaVGy7khvqJiKSaou4vgH
         Q+CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722251; x=1798327051;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdZ9W2/9NiL9nPDEiPtt6661bLWIUhrKn1oIqR5+dYQ=;
        b=kjryXvn0pr0C7vZC24j/ltDmLsxvwViiGLJ1/AhoXl7FEn+2FcEdiIMOs92LiJaQWi
         pwC/W86tG+ibRnIHPEPjqnzkHBEjDoVWZaRnhHaewJOmz3zpr133Kd5I+VLb4g2QcPYs
         RCB3NaXqELg4yqlisI7Z5HOB8hwF/No0mvq9p0ujan5Jbw7z0QJynG+7tzJy32CVkDHO
         4lyNDhqTvlyfULEB4kC38id6oCJB7Tr4m1U6pKtzuFIKK88qCaY4ywkjPKXogjMmUqjH
         bmpCsYkzvgK1rJII3dpX57cBhDQ9+7P2ndrDUh7dr7V9HlzXIOp7WHFsuwpFNIog1+hQ
         v+7g==
X-Gm-Message-State: AB4q+uGOgRAtHZLQ6aEOoPCSfLk99g8WMaAef9AvwSGMI09YF+3Adk4I
	mVYUOvz5of+yISgHmEKKYbWaYyidwxGONNzSDPketqwj5fq1DkZnl0Xrztz9Vn/uiAI=
X-Gm-Gg: AZFdTZe9UhHiRg0vCQxi+OObR+ihNzgbVzECSwloAWLB2rLqxxMTALGLPg8EbD0rOwB
	9jxY1wN/m6FloD0Bc5stKZmN6rkz194/yG5loO28vWhA6ZNzTT970LkHWVjACJjVogAvyFE0c6D
	d32BjnOc9Wb/18g2SM3H+Jm3hUE6zwzdXuEvcfr+Tszey3lm9n7Dw8nYM051I/KrC8Ed9NQPTFB
	n6Oy/uNbr+bMNTY/zYPCr32owzg/TMAKVC1NRevV4/+KyNmGqRDJr8RN/SRnrQvl1jJgRqaLw6M
	iHg9hjk3YNRtzVxCrtu9BBEOoQ1nTHve4uGOHRKeCB2EoB39BlLeuflwyOpcuejGe02p2nm7p+v
	TeLJ5OrJcAs5MsuqlrSVeOM6fchWf9K24F6Vp9dbZqAbgkma17/kA6ph97hTI9iitCNF5DPX+kB
	WFz9Vz9djgcWhU9UsClEXcftyCwe4l9Khkbc79xCaCsGO/CrcCSOKt8A25WeA+dJ7KRDdANCAp2
	8Ggn9qHNC77CwzPltYG0o7dGySwpkP2/nC4n7FTXUKudiIATFdqxexpyUkZj85qEdorgtRwebVb
	G38xNHkwWAij2L5zBEYgxEx5F0DQqwC+8SLc+HtIT5I//NHvvW/gzkzQsaXWK/by1nltR5AgYCn
	dFKY+PXfJUDcreMhtj8Fni2GYyQ==
X-Received: by 2002:a05:622a:1901:b0:560:2bdb:191 with SMTP id d75a77b69052e-5606a69476fmr47994261cf.67.1797722250425;
        Sat, 19 Dec 2026 15:17:30 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92484c67a98sm1064666d6.43.2026.12.19.15.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:17:30 -0800 (PST)
Date: Sun, 20 Dec 2026 02:17:27 +0300
Message-ID: <3ad24a08cc810be1326ad6ed198f9546.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: BC <bencouriel@mail.com>, linux-block@vger.kernel.org
Cc: regressions@lists.linux.dev, Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>
Subject: Re: [BUG] 7.3-rc6: GPF in __blk_mq_do_dispatch_sched - kyber returns
 entry from empty khd->rqs list
In-Reply-To: <58cade69-419a-45bb-8a81-01c080dd25ab@mail.com>
References: <58cade69-419a-45bb-8a81-01c080dd25ab@mail.com>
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
Content-Transfer-Encoding: 8bit

On Sat, 10 Oct 2026 18:44:21 +1100, BC <bencouriel@mail.com> wrote:
> I hit a general protection fault in the blk-mq dispatch path with the kyber
> scheduler on 7.3-rc6 ...
>
> Decoding the registers:
>   RDI = ffff8a2843ebe800     struct kyber_hctx_data *khd (khd->lock)
>   RDX = ffff8a2843ebe818     &khd->rqs[KYBER_WRITE]
>   R09 = ffff8a2843ebe7d0     rq = list_first_entry(&khd->rqs[1]) on an EMPTY list
>                              (rqs - offsetof(struct request, queuelist))
>   RAX = cccccccccccccccc     rq->q, read from the slub red zone before khd

Hi BC,

I have been investigating your Kyber crash report.  I reproduced the same
fault signature on master at f9a8dc781b30 in QEMU with a local test hook
that forces an out-of-depth bit in a depth-1 kcq_map; ordinary I/O
stress did not reproduce it, and I have not established how that state is
reached in normal operation.  I am looking at a possible defensive fix,
but first I would like to confirm the state at the crash.

Since you kept the vmcore and offered to run crash(8), could you look at
the failing write queue?  The register decode and the attached dmesg agree
with the crash site you identified: with 16 default hardware queues and 16
CPUs the default map likely gives each hctx nr_ctx == 1 and each kcq_map
sbitmap depth 1.  A kcq_map bit set for an index outside that depth (or a
set bit whose kcq list is empty) would make sbitmap_any_bit_set() true
while kyber_flush_busy_kcqs() moves nothing; list_first_entry(&khd->rqs[1])
would then return a bogus request pointer, the empty list head minus
offsetof(struct request, queuelist) -- an address in the SLUB red zone
just before khd (0xffff8a2843ebe7d0 in your dump) -- and the next rq->q
dereference reads the 0xcc poison.

The key datum is the measured kcq_map depth and the raw write-domain
word.  If the reported kcq_map[1].depth is 1, any surviving bit above
bit 0 in word & ~cleared is out of range.  A zero word (or a cleared
bit 0) is also compatible with an in-range bit 0 whose list was empty:
kyber_flush_busy_kcqs() clears bit 0 even when it splices an empty list,
and the snapshot can differ from what dispatch saw because khd->lock was
released before the fault.

At the crash, RDI was khd = 0xffff8a2843ebe800 and RDX was
&khd->rqs[KYBER_WRITE] = 0xffff8a2843ebe818.  If the vmcore debuginfo has
the kyber struct types, could you run:

  crash> struct kyber_hctx_data 0xffff8a2843ebe800
  crash> p -x ((struct kyber_hctx_data *)0xffff8a2843ebe800)->cur_domain
  crash> p -x ((struct kyber_hctx_data *)0xffff8a2843ebe800)->batching
  crash> p ((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcq_map[1]
  crash> p -x ((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcq_map[1].map[0].word
  crash> p -x ((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcq_map[1].map[0].cleared
  crash> p ((struct kyber_hctx_data *)0xffff8a2843ebe800)->rqs[1]
  crash> p ((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcqs[0].rq_list[1]
  crash> p &((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcqs[0].rq_list[1]
  crash> p ((struct kyber_hctx_data *)0xffff8a2843ebe800)->domain_wait[1].wait.private
  crash> struct blk_mq_hw_ctx.nr_ctx <domain_wait[1].wait.private value>

The struct dump and the p commands above cover the other rqs[] heads and
the write-domain kcqs[0].rq_list[1] head; for an empty list both links
should equal the address of that head.  The domain_wait[1].wait.private
pointer is the hctx; its nr_ctx confirms the depth (map metadata is also
in kcq_map[1] above).

If those types are not in the vmcore/debuginfo, a few raw reads are enough.
If the build layout matches your register decode (rqs at khd+0x08, kcqs at
khd+0x50), the write-domain sbitmap map pointer is at khd+0x88:

  crash> rd -64 0xffff8a2843ebe888 1
  crash> rd -64 0xffff8a2843ebe818 2
  crash> rd -64 <map pointer from the first read> 1

The first read gives the map pointer, the second shows the two rqs[1]
links, and the last is the raw bitmap word.  Please also include the
cleared word if you can verify its offset in struct sbitmap_word.  A
partial answer is useful if some commands cannot be run.  Please redact
any sensitive information before replying to the public list.

One other question: that kernel had "a few local non-block patches"; did
any of them touch the allocator, memory layout, or the kyber/blk-mq paths?
Also, do you happen to know the last kernel version on which this workload
ran without hitting the issue?

Thanks,
Nikolai
