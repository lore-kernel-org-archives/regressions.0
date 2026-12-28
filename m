Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462346;
	b=mER615MAVrl+gzcmStbURixJR+qJ7MKO7djWPNd/pnzcx+Ann436SKBblLmiiNtuUMhn
	 Y6LHEG+i5iIxnIs6Y6zZFgir6HoQIjk6ScTVZpe/Q0Achjr8s9bR/3G7C0AM5UBsdoxhp
	 kyecRlyaMpWp6JNm46vShCwYPQuY3lmseThhMozuuFyeswcnqS0GHVRyxeQUtfNqm6Yd4
	 3VKTI/ROxAqPVcR3d01sr/A4GOrSscagtbJlyy4N/McYDCL/h0b2u8UqpWH5NUz+8Aij2
	 La3YEqEUs+aki6gChyZZGDAAIMl0gDtZrIkJZuzyYQ8f1cb9f/tJ/ClwhKF/fwW8wsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462346;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZLnpd855tOTrWKZPmwCzEsxe2REerXM0pCbg7oZJeI8=;
	b=J3Jp53YQtbT8vg5+M7xnXT6FFR/CX90JVOIUjKFJ02FiIp4sZ4cK7C1bZl4IX+QOTMdV
	 elEWceutNZYpofqdDpnoVg3D3Os4PhIxdTDvM85x0+FqiOHbFm+YmrfHxftaYp3ctCArk
	 VirwQn2JBL43ycUHHB1KPkMtCgYLNyrw3xZDVu7gzfkMZsje6DNYpTbGTs5Kl+alrvGVN
	 qakWkMpaYKhirlcEVBOoY4O6ZDxwGl+WcRjUiZxyohI62LuIJJbye5gI0HE+VUF0HN1o+
	 lYlpmg6H4um9OzNzcg1cTD7+PpU7He6ogqvHEbi70O6Oa4cew2Y1Lq2xdoD+xW69Qnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pObjJ39O;
	arc=none smtp.remote-ip=95.215.58.14
Received: from out-14.mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0E2606A693
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 12:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0E2606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pObjJ39O
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=97FQqc6BqWLBjW5lequhQEL6pxHd7N2POjHKqRtPIso=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462343; v=1; x=1799067143;
 b=pObjJ39Oj1FgfrDsvS9706Oaim2UtBxxzO4YOIvy6rHgF7D1oAf6Idc1dHR3U9ERQ5GrkBdn
 oE0Eyu0I3yqajrOR9PowOLde4yfaSl4VLdYGhGg1qHzrn979Gy0BGtNcbO1/Nr6fBCMfdDCdKB0
 +exmrJY87sOzPiX9IE/1dLOQ=
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b43cfed080bc0b97;
	Mon, 28 Dec 2026 12:52:23 +0000
X-Mizu-Trace-ID: b43cfed080bc0b97
X-Migadu-Flow: FLOW_OUT
Message-ID: <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
Date: Mon, 28 Dec 2026 20:52:16 +0800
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
To: James Sawyer <jamessawyer@outlook.com>, Eric Dumazet <edumazet@kernel.org>
Cc: Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/26/26 6:47 PM, James Sawyer wrote:
> Hi Eric,
> 
> Since v6.16, a loopback TCP receiver that uses small reads is much
> slower with the default tcp_rmem. I bisected it to
> 
>   d59fc95be9d0 ("tcp: remove zero TCP TS samples for autotuning")
> 
> This is that commit against its parent ea33537d8292, with the same
> config, in a KVM guest on a Xeon E5-2698 v3. One sender does 1 MB
> writes, one receiver does fixed-size reads, each pinned to its own CPU.
> Median Gbit/s of 20 runs over two boots, and median final sk_rcvbuf:
> 
>   read size                    parent         d59fc95be9d0
>   4K                           30.9  1365K    19.3   331K
>   16K                          39.0  4015K    25.8   419K
>   64K                          38.9  7411K    34.1   582K
>   4K, tcp_rmem[1] = 1 MB       30.9  1260K    30.7  1061K
>   4K, tcp_timestamps = 0       17.4   329K    21.8   395K
> 
> On the slow kernel the 4K reader is only 74% busy and sleeps about 1.2
> times per MB. On the parent it is 100% busy and almost never sleeps.
> 
> Mainline is still affected. In an arm64 guest, 4K reads, 10 runs each:
> 
>   ea33537d8292                                   116.8 Gbit/s
>   d59fc95be9d0                                    70.5
>   a79543c10b20 (mainline, 24 Dec)                 75.2
>   a79543c10b20, zero TS delta counted as 1 ms    121.5
> 
> What I think happens: before the commit, a zero timestamp delta gave a
> 1 ms RTT sample, so tcp_rcv_space_adjust() looked at about 1 ms worth of
> copied data. Now it uses the window based estimate, about 3 us here.
> In a trace of 12000 decisions on mainline, copied - inq never exceeded
> rcvq_space.space, so sk_rcvbuf stayed at 128K. The parent is just as
> slow with timestamps off, which fits: it has no 1 ms sample then.
> 
> So loopback was fast because of a wrong RTT sample, and I am not asking
> for a revert. The smaller buffers are clearly intended, and with a
> receiver that does heavy work per read, a larger buffer gained nothing
> in my tests. But here the receiver drains the queue and then sleeps, and
> the buffer still does not grow.
> 
> netperf shows it as well:
> 
>   netperf -H 127.0.0.1 -t TCP_STREAM -l 2 -T 1,2 -- -m 1M -M 4K
> 
> On a 7.0.14 arm64 guest, six runs each, this gives 57 to 84 Gbit/s with
> the default tcp_rmem and 84 to 96 with tcp_rmem[1] = 1 MB.
> 
> It is not only a VM effect. On the same Xeon without a VM, running a
> patched 7.3.10 (xanmod), 4K reads get 6.9 Gbit/s with tcp_rmem[1] at
> 128K and 19.6 with 1 MB. I have no before/after numbers without a VM.
> 
> A veth pair between two namespaces does not show it: on the 7.0.14
> guest, 4K reads give 80.5 Gbit/s with the default tcp_rmem and 82.2 with
> 1 MB, against 71.5 and 85.3 on loopback in the same run (medians of six
> 1 second runs).
> 
> I only tested single flows, and no real NIC. The commit was also
> backported to v6.12.35 and v6.15.4, which I have not tested.
> 
> Is this an acceptable cost for loopback, or should the receive buffer
> still grow when the reader keeps emptying the queue? I can test patches
> and send my test program.
> 
> #regzbot introduced: d59fc95be9d0
> 
> I used an AI assistant (Claude) for the bisection, the testing, the
> analysis and this mail.
> 
> Thanks,
> James


possible solution is that we ignore one mss in inq.


diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index ac236ec958a8..e21f5fc22f9e 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -1021,6 +1021,7 @@ void tcp_rcv_space_adjust(struct sock *sk)
        copied = tp->copied_seq - tp->rcvq_space.seq;
        /* Number of bytes in receive queue. */
        inq = tp->rcv_nxt - tp->copied_seq;
+       inq -= min_t(int, inq, inet_csk(sk)->icsk_ack.rcv_mss);
        copied -= inq;
        if (copied <= tp->rcvq_space.space)
                goto new_measure;
