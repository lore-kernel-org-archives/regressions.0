Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469673;
	b=xjY0OAPSgvIKz8OhjZj6XMKgbH4s/kCd4Uu56o67qQftDZBqtN/aOL2znvMHCAbiO5ac
	 qzq/vTEVqZEZNolNfeNjVhBW93UHCDcZtSIAWl2P6t/+d/uRTqPOL45KpFvvDjRwwwcYP
	 4BHa8gf6DXXv2s7GP2ns7mvtrm5dm0TEoxZUf+ZAUI00RgwrbptcOIhcKD3RXG7Xepn0l
	 H7H3GpotcWpou9NNnPtvriTN7jyPBfXeR2hGHxIOw5Zwse+jbwlTUZkYpm5fsCgpI7xPn
	 UaGv5xN9TnDgp5qhDWxxkQyHKxuZgmMProhvtTWmCBBFUsS684pS0uCwBuXCHGVTTmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dNmY+WAlp8efoI0gWUnW4mgUbdZ3yENsh3DFNUzWEbQ=;
	b=XfxjL1G8XUjqVwwmaUIgxBwHZbMnuQMgqP9g8ynoP53Kk3x5/rZwZa+swTDQWACNCYgy
	 emBx965XG5gLWctn+murJV/2n6XQbvUXxCQ/UrlupXyGtWcUqnVhtXffYimStyGW+X0pD
	 1jzG0QZmM35N7w7PoUhW0u6Pz3wCszO5h98Kt+kyht09bsDnwlxfqei+rRGJpwa6utfKJ
	 GrxTBWN0GmUGJ1aWX3FuDe/ZO2BUvOZdQ314njep+Cgz3j68R7A9cJo0+zb5fZsZayj4L
	 6Nqb2MIXAegItxaHFDhEc5DEJyZ56vQqBEo0SztgOGQ5KFcZaeFbBOQk/P+lhqaKDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upXoWZVG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E7A606A693
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 14:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E7A606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upXoWZVG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3042872f8f.0
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 06:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469671; x=1799074471; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dNmY+WAlp8efoI0gWUnW4mgUbdZ3yENsh3DFNUzWEbQ=;
        b=upXoWZVG0LfiLLg6PjXpwNtN9HVXuXhOvtfzJ/Zzcpqe8yXGlJ8riNBAsj1ukiEay1
         8YckH0sO+ijwYcSGoZvlWNeSwPJFRr5RTZs+qEdS/a9d4v9ygsOpk7vhOg42PtmaWooy
         63Kwuv6QgGIWBMjTIahrQP/R9Mct5Zz4rDl9Np4vEVuwkqBNgjzV7SB7s/8UjD56e5aA
         ioiErv2L2kf5bxKiUsVY2UEfgdxSlRxUgfCJ6zWiDdC1UJJheXOVhlT3OVOqwD48MFos
         6ZuaUwFOITqW6EDDpO9scKUGlEl/2TeRI9347QgD7vpYPa5WQ9B4ywGEsqBPCRZNgjrJ
         wqpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469671; x=1799074471;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNmY+WAlp8efoI0gWUnW4mgUbdZ3yENsh3DFNUzWEbQ=;
        b=tqZ7PvXCexqW8+1pugCiGqbvjA6d/ZD2a32w/kKIyVOmu151LVLs6UFU+hgr3+qAPU
         6c/YdrvT63tVxKmHIZaSGeKhYDvaZNSwBXBDzyRCAoWtfXWBq5rjLbcqDz4FHnAyCNZ4
         SVvGeohPIhlxUmZxrnHWOU7Y9YVBXO6Zt2N31UDlQYarkXAX13MoAlk0V5s63AkrOMuK
         DFIPpIjwFhwok1NlbXBKB+5iPP0TOzjXY3kx5hWbvAaRa/zZv84Or8KF0IM06vCeI+eU
         Ph4NwVV2Po2DnXH0CDw3P2jmNotfwhl8VyCl1XogTgX8JedZeGwy82tYKYuVMjuiapCg
         eCgg==
X-Forwarded-Encrypted: i=1; AL+hErFaH1UwT78tovCpPk/KDHt+yDJxprbRO0bX7nGnnCYkmjJIM1x2asTYag2p1cVBb+cNdwv6AriqhDG84g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxa05t0f9lcnqfmVo3e7lnaETyqszmKryJgHNOkrtJVdMPjS7O
	WCCK1shx8bS0CrdsoiQa4x6Z1iggK8Qb9TiJpvIPLIP9E/Frd6C8hjk1
X-Gm-Gg: AZFdTZdcTA1irqlY6qyIBlmrs62QNKwnXy9pf8YsK+dqLLx/xvsdAyig+GTuStRycms
	E0swVNHWOcQSJyh6POpJZiVgD+QUqgLGQvWReBL7fts29wQNQwzQ+ubSoMwT6P75yrfF1qiYvns
	njpjy0DKeLfjXt8RQJrGKwFP22bY/UZswh2z04DdZ/3desVdKnMEaZcxioLkZgnk5Kdkh9h71Ty
	l/5QgPjDAF40USHVGK2iqNqHz0a0gIDGjTXwu7RQJ4v7/S7xUcr383i1zBKjtPcVNe52elhRB8H
	tABBrZ7uZQz91esHrcEHhRgdeeAuWBAoGILcOooYZcHShrPmo4q5ZjFAhQfcbFuJmrbs4ZY8QM9
	CFVCbhzbQke8R5lTu1fSOCKUGKyr+NAizSXfl0EViiDKjLsyd/S0gCm0e/Y/NHu+AyquxjeXUUB
	S2IWv2ifzGLnI8iMF8MYyYVOrhFEM2jhU8VxWEG1TFXWmfodk4vbdjsrUtqWVs6XrG3Q6iECi9B
	iGaEtRHvjIIimqZQvPA2AwcFRQQBFggC+6R3S0MjLtVtltgvXrSDdTnxWrAQerHnUvkd8yV1hrA
	mjocOVWrj5UMAiIdwNO68XrsuYpjmay2L5IUrgfJc+eH5W3bbA/af7tNH53qdwo2BUJ9kr4n+OG
	Rb3yazYGxlROT
X-Received: by 2002:a05:6000:41de:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4effbcc015cmr35267415f8f.15.1798469671326;
        Mon, 28 Dec 2026 06:54:31 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm58628642f8f.50.2026.12.28.06.54.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:31 -0800 (PST)
Date: Mon, 28 Dec 2026 14:54:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: James Sawyer <jamessawyer@outlook.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, Kuniyuki
 Iwashima <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "regressions@lists.linux.dev"
 <regressions@lists.linux.dev>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Message-ID: <20261228145425.2ddaf307@pumpkin>
In-Reply-To: <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
References: <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
	<66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 20:52:16 +0800
Jiayuan Chen <jiayuan.chen@linux.dev> wrote:

> On 12/26/26 6:47 PM, James Sawyer wrote:
> > Hi Eric,
> > 
> > Since v6.16, a loopback TCP receiver that uses small reads is much
> > slower with the default tcp_rmem. I bisected it to
> > 
> >   d59fc95be9d0 ("tcp: remove zero TCP TS samples for autotuning")
> > 
> > This is that commit against its parent ea33537d8292, with the same
> > config, in a KVM guest on a Xeon E5-2698 v3. One sender does 1 MB
> > writes, one receiver does fixed-size reads, each pinned to its own CPU.
> > Median Gbit/s of 20 runs over two boots, and median final sk_rcvbuf:
> > 
> >   read size                    parent         d59fc95be9d0
> >   4K                           30.9  1365K    19.3   331K
> >   16K                          39.0  4015K    25.8   419K
> >   64K                          38.9  7411K    34.1   582K
> >   4K, tcp_rmem[1] = 1 MB       30.9  1260K    30.7  1061K
> >   4K, tcp_timestamps = 0       17.4   329K    21.8   395K
> > 
> > On the slow kernel the 4K reader is only 74% busy and sleeps about 1.2
> > times per MB. On the parent it is 100% busy and almost never sleeps.
> > 
> > Mainline is still affected. In an arm64 guest, 4K reads, 10 runs each:
> > 
> >   ea33537d8292                                   116.8 Gbit/s
> >   d59fc95be9d0                                    70.5
> >   a79543c10b20 (mainline, 24 Dec)                 75.2
> >   a79543c10b20, zero TS delta counted as 1 ms    121.5
> > 
> > What I think happens: before the commit, a zero timestamp delta gave a
> > 1 ms RTT sample, so tcp_rcv_space_adjust() looked at about 1 ms worth of
> > copied data. Now it uses the window based estimate, about 3 us here.
> > In a trace of 12000 decisions on mainline, copied - inq never exceeded
> > rcvq_space.space, so sk_rcvbuf stayed at 128K. The parent is just as
> > slow with timestamps off, which fits: it has no 1 ms sample then.
> > 
> > So loopback was fast because of a wrong RTT sample, and I am not asking
> > for a revert. The smaller buffers are clearly intended, and with a
> > receiver that does heavy work per read, a larger buffer gained nothing
> > in my tests. But here the receiver drains the queue and then sleeps, and
> > the buffer still does not grow.
> > 
> > netperf shows it as well:
> > 
> >   netperf -H 127.0.0.1 -t TCP_STREAM -l 2 -T 1,2 -- -m 1M -M 4K
> > 
> > On a 7.0.14 arm64 guest, six runs each, this gives 57 to 84 Gbit/s with
> > the default tcp_rmem and 84 to 96 with tcp_rmem[1] = 1 MB.
> > 
> > It is not only a VM effect. On the same Xeon without a VM, running a
> > patched 7.3.10 (xanmod), 4K reads get 6.9 Gbit/s with tcp_rmem[1] at
> > 128K and 19.6 with 1 MB. I have no before/after numbers without a VM.
> > 
> > A veth pair between two namespaces does not show it: on the 7.0.14
> > guest, 4K reads give 80.5 Gbit/s with the default tcp_rmem and 82.2 with
> > 1 MB, against 71.5 and 85.3 on loopback in the same run (medians of six
> > 1 second runs).
> > 
> > I only tested single flows, and no real NIC. The commit was also
> > backported to v6.12.35 and v6.15.4, which I have not tested.
> > 
> > Is this an acceptable cost for loopback, or should the receive buffer
> > still grow when the reader keeps emptying the queue? I can test patches
> > and send my test program.
> > 
> > #regzbot introduced: d59fc95be9d0
> > 
> > I used an AI assistant (Claude) for the bisection, the testing, the
> > analysis and this mail.
> > 
> > Thanks,
> > James  
> 
> 
> possible solution is that we ignore one mss in inq.
> 
> 
> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index ac236ec958a8..e21f5fc22f9e 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -1021,6 +1021,7 @@ void tcp_rcv_space_adjust(struct sock *sk)
>         copied = tp->copied_seq - tp->rcvq_space.seq;
>         /* Number of bytes in receive queue. */
>         inq = tp->rcv_nxt - tp->copied_seq;
> +       inq -= min_t(int, inq, inet_csk(sk)->icsk_ack.rcv_mss);

All of time, inq and copied could/should be unsigned.
They you wouldn't need min_t().
Actually I'm not even sure you need it at all.
rcv_mss is _u16 - which is fine for both signed and unsigned compares.
(Changing the type of the variable is what you should try to do first when min() bleats.)
(Just blindly substituting min_t() makes the checks min() does pretty pointless.)

David

>         copied -= inq;
>         if (copied <= tp->rcvq_space.space)
>                 goto new_measure;
> 

