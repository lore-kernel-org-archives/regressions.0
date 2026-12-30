Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604400;
	b=Z8cdA/uZRbh5eI6ksfp4JBknYVY05jCn1muYnMR+yJeUaxGZsbWKYX6h/5PVV4N3ZlvW
	 jIEiIPcl1DDtLgkVIoA6RQOjfuv7gXy6hLWuUKizrQHMWoZ0naNwDUnus0upb16knEuBr
	 Rxk8wiosETiOXhGYDJaDtEN9DrcpiquvwuyNPQbzoijZ2bDFdEvIeLYATFSKEQbCWnzzU
	 NB0ia0GrwJy4zXEQJoD/u5+n2A4wqpQEqYjOqPF/wetkYFGY6ghORPTeHY8GBow9fdl+W
	 MXTx9kPXMkOWv50dog0fg0dFQtbI53wCVplA8ypspMvf7HyqmxGCzLdnZGfe+RlUUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604400;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IPMH2GR0q2a2jNMbxFgcJDfQrsfcDoqeOdWXkHdcoEA=;
	b=KQcnmit1KJkNnsU6RPSbVO4GMIARloSq1pLNjrgZ1Bn98GTcYWsNKbi/+hFvS0QlEx7X
	 RENR+tah81CPSnPUJPHMRNYMPMN461RDU7vVFFpa1b8mTZBIUmWQNiH/M829c0PD/AoAw
	 jHazzfAFDREwbFs7S9mEpJRiXFBSud0GakWTqHwr4VKnBKSBZphxs1UBMyXzD7ewFW5U5
	 E87AWqgh7oVZGmPXyfgNLv2g301HLzJev0bk8wGK+Rri2vhLo2nS4er1WqhuRqZQ5JhFC
	 Nl+aAcE4bKTz2WIRBT1rfaLPFbBzdMrqOtn2LrLUhy1GY+VaWtoDs66IOAI4QIJoIWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tZ63Np2r;
	arc=none smtp.remote-ip=95.215.58.202
Received: from out-202.mta1.migadu.com (out-202.mta1.migadu.com [95.215.58.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8788F606A335
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 04:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8788F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tZ63Np2r
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=nB3eQLaWD2OAmfGp2YsCnvPjZJsP0YdRirN7pKNA0Ck=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798604396; v=1; x=1799209196;
 b=tZ63Np2r07I/UH3Sl5GiImCiKkQbjz/FvgljEtupXIazW4r7MRU1fyeFPdo4QGSQWm0g6I1r
 00LD1g6/Uuq7ML6imiPtQ4Aw8LeaqrEtP6zNs/6f08+5KGaQtmp9D0OCYJ1b36Lpd0+y4HltJAy
 I67YafiLdxRdQPj3ONU/yTBg=
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 45a46c730d6b8d6c;
	Wed, 30 Dec 2026 04:19:56 +0000
X-Mizu-Trace-ID: 45a46c730d6b8d6c
X-Migadu-Flow: FLOW_OUT
Message-ID: <64ed1d6e-91de-4a34-b322-5cf77d5eb9c1@linux.dev>
Date: Wed, 30 Dec 2026 12:19:46 +0800
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
To: Jakub Kicinski <kuba@kernel.org>
Cc: James Sawyer <jamessawyer@outlook.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
 <20261229144606.38012a6a@kernel.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261229144606.38012a6a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/30/26 6:46 AM, Jakub Kicinski wrote:
> On Mon, 28 Dec 2026 20:52:16 +0800 Jiayuan Chen wrote:
>> possible solution is that we ignore one mss in inq.
>>
>>
>> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
>> index ac236ec958a8..e21f5fc22f9e 100644
>> --- a/net/ipv4/tcp_input.c
>> +++ b/net/ipv4/tcp_input.c
>> @@ -1021,6 +1021,7 @@ void tcp_rcv_space_adjust(struct sock *sk)
>>         copied = tp->copied_seq - tp->rcvq_space.seq;
>>         /* Number of bytes in receive queue. */
>>         inq = tp->rcv_nxt - tp->copied_seq;
>> +       inq -= min_t(int, inq, inet_csk(sk)->icsk_ack.rcv_mss);
>>         copied -= inq;
>>         if (copied <= tp->rcvq_space.space)
>>                 goto new_measure;
> 
> I was hoping to take a closer look but seems like that's not happening..
> 
> Does this work for all local connections or mostly for loopback because
> loopback has 64k MTU / MSS?  Similar thing happens on veth which is much

veth with the default MTU is not affected, sk_rcvbuf grows fine there.
If I raise the veth MTU to 65535 it stalls the same way as lo, and lo
with TCP_MAXSEG <= 32K does not stall. So the problem is the 64k MSS,
not loopback.

> more likely to have a normal MTU and IDK if single MSS is going to work
> there?

tcp_rcv_space_adjust() runs on every read and sizes sk_rcvbuf from how
fast the application reads. About once per RTT it does:

	  copied = bytes read since the last check
	  inq    = bytes still in the receive queue
	  if (copied - inq > rcvq_space.space)
			  grow sk_rcvbuf, rcvq_space.space = copied - inq

So if the reader took more than the largest amount seen so far, it is
fast and the buffer grows. If not, or if data is left in the queue, the
reader is seen as the bottleneck and nothing changes.

With a 1448 MSS rcvq_space.space starts at 14480, far below the window,
so the check passes and sk_rcvbuf grows from there.

With a 64k MSS it starts at one MSS, 65483, which is most of the
window. The sender caps its segments to half of the window
(tcp_bound_to_half_wnd()), so the receive queue only ever holds one or
two segments. At least one of them is still queued when the check is
done, so copied - inq is about half of the window at best and most of
the time does not reach rcvq_space.space.

So the diff ignores one rcv_mss in inq. With a small MSS that is 1448
bytes, far less than the window, so it changes almost nothing, but
nothing needs fixing there. With a 64k MSS it is the one segment that
is always queued, and the check can pass again.


It is a heuristic, but tcp_rcv_space_adjust is heuristic too......
