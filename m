Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643917;
	b=5gNxWMKMFH+Z3N+CCagzau32P2jcSMOvfnG2Qgw7VCvKSVSVlN/mDcf21U2uaq9pbpUX
	 kVQwcBSd3mwQHVmtni6ij2HqklLua/3YNYRli+s4vPosk1N1CAV/tL0LfIp9C4djdAFZw
	 ie+FWVaBB1cUiJtVHsQVSZ4BA0qFXEBMpsHhj8kK2aNhzBavi4GOtDh8EY036xPB878bT
	 JdRA/3J7YXLWKjiUPVNBQ00P7vooBSMVvb8AR53Z3G8vc8TQ7QqnrUMqau4/2gvC3y0Ud
	 mN/3VshDbbiX+ETQW0I2Flrtu++1zywu06BqbDE+f1h/PnG6TH3HNpEdku2QLn010Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643917;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YwnBa+ksUulb+pKTyaQK7G/DnfOn1z5wR4ekn+TzhPw=;
	b=CpEPX5P5uya+RyhzYb7GAAuqYdFjtOtdHov9yNUXutqfAtZyEJRE96EpdX0E1rdAdd9z
	 qZlZXNvJOUbHZB1wK8gfWZgpkg4Q08Wbvkd28yBqBo2a8aLkKQQBWFMHZjXHYKAfmVaqv
	 rJLiIGJuH7Jn7aniulBOSjXjJUOOGEuSX+fH7aEGfOqutNQ9T5QmORnZ4GeNCIVRL6i8e
	 iU2vtvOoLTbk9H6JofH2cZht7Gz9rFFzn52GwS80nfqnQmnXW/97oA1EAQlH/t0gJg3qf
	 6Zv9yn5chwx7rrLZMgD8hEHmYJSwc5VnTU0ImwsHyeN2scdFjqgGlNHKPdWGcw3psGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzMd27JD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4BA606A683;
	Wed, 30 Dec 2026 15:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzMd27JD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EC11F000DA;
	Wed, 30 Dec 2026 15:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643917;
	bh=YwnBa+ksUulb+pKTyaQK7G/DnfOn1z5wR4ekn+TzhPw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RzMd27JDqLZGL2x4jYa7aAh4AkL6cPXDmsEffU/m4AwsXZ7lwqtpCcqU689eHbUWh
	 Y1AXW/8xf4rksRhL9bgx0VfuCDoJlLXpHdXyWi+UahtLuEZfaAJiFcUHnZe6R4MeiQ
	 MbAAxZrO8/Ut7LlDR2+MvKow37yYEU70xwxuEDr0YcDHso2ciWsJjrUKOvW7+2XREZ
	 865r7U7X9TK3wiGHBXE4pKJ0DaE5yGyK3+TQoxVNXHjFANeOrwP7XS7LLufs3FfZMZ
	 tRylIzUgKDiUCKZKeZFZmAXCocl4on6NZCq+htvtgIzpomiRxtBlPHR7UY/sPHuh9L
	 D4e1b9Hg2Qykg==
Date: Wed, 30 Dec 2026 07:18:35 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: James Sawyer <jamessawyer@outlook.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, Kuniyuki
 Iwashima <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Message-ID: <20261230071835.2855e6bb@kernel.org>
In-Reply-To: <64ed1d6e-91de-4a34-b322-5cf77d5eb9c1@linux.dev>
References: <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
	<66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
	<20261229144606.38012a6a@kernel.org>
	<64ed1d6e-91de-4a34-b322-5cf77d5eb9c1@linux.dev>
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

On Wed, 30 Dec 2026 12:19:46 +0800 Jiayuan Chen wrote:
> >> +       inq -= min_t(int, inq, inet_csk(sk)->icsk_ack.rcv_mss);
> >>         copied -= inq;
> >>         if (copied <= tp->rcvq_space.space)
> >>                 goto new_measure;  
> > 
> > I was hoping to take a closer look but seems like that's not happening..
> > 
> > Does this work for all local connections or mostly for loopback because
> > loopback has 64k MTU / MSS?  Similar thing happens on veth which is much  
> 
> veth with the default MTU is not affected, sk_rcvbuf grows fine there.
> If I raise the veth MTU to 65535 it stalls the same way as lo, and lo
> with TCP_MAXSEG <= 32K does not stall. So the problem is the 64k MSS,
> not loopback.

I should have mentioned - the problems I was seeing were related to
mismatched MTUs and poor scaling_ratio. Off the top of my head outside
those conditions we just hit the initial DRS threshold of 10 MSS and
we're off to the races.

> > more likely to have a normal MTU and IDK if single MSS is going to work
> > there?  
> 
> tcp_rcv_space_adjust() runs on every read and sizes sk_rcvbuf from how
> fast the application reads. About once per RTT it does:
> 
> 	  copied = bytes read since the last check
> 	  inq    = bytes still in the receive queue
> 	  if (copied - inq > rcvq_space.space)
> 			  grow sk_rcvbuf, rcvq_space.space = copied - inq
> 
> So if the reader took more than the largest amount seen so far, it is
> fast and the buffer grows. If not, or if data is left in the queue, the
> reader is seen as the bottleneck and nothing changes.
> 
> With a 1448 MSS rcvq_space.space starts at 14480, far below the window,
> so the check passes and sk_rcvbuf grows from there.
> 
> With a 64k MSS it starts at one MSS, 65483, which is most of the
> window. The sender caps its segments to half of the window
> (tcp_bound_to_half_wnd()), so the receive queue only ever holds one or
> two segments. At least one of them is still queued when the check is
> done, so copied - inq is about half of the window at best and most of
> the time does not reach rcvq_space.space.

Yes, but IMHO the problem is that we count the "just arrived" data as
"reader not keeping up". I've seen it playing around with veth with
mismatched MTU & scaling_ratio depressed by attaching XDP.

> So the diff ignores one rcv_mss in inq. With a small MSS that is 1448
> bytes, far less than the window, so it changes almost nothing, but
> nothing needs fixing there. With a 64k MSS it is the one segment that
> is always queued, and the check can pass again.
> 
> 
> It is a heuristic, but tcp_rcv_space_adjust is heuristic too......

Yes, and I hate them. We should probably wait for Eric to come back
and tell us what to do.

FWIW I have this queued waiting for a coworker to test:

--->8-----

Subject: tcp: keep rcvq_space below window_clamp after scaling_ratio update

When tcp_measure_rcv_mss() lowers scaling_ratio, it also lowers
rcvq_space.space (since commit f5da7c45188e ("tcp: adjust rcvq_space
after updating scaling ratio")). A window-limited sender can't deliver
more than window_clamp per RTT, which tcp_rcv_space_adjust() needs
to grow the buffer. DRS never starts and sk_rcvbuf stays at tcp_rmem[1].

To reproduce we used two hosts 160 ms apart, MTU 9000 receiver,
1500 sender, rcv_wscale 7. We installed a XDP_PASS program
on bnxt to depress the scaling_ratio.

Around half of the time sk_rcvbuf grows within first two RTTs,
but half of the time it's still stuck at the initial 128kB
when the test ends (after 64 RTTs).

Note that the advertised window is rounded up to rcv_wscale
so higher the scale the less likely the issue is to occur.
Unfortunately, 1500 MTU segment per page ends up with
a neat scaling_ratio of 84 (33%). tcp_rmem[1] of 128kB
gives us a wclamp of 43008. That's divisible by 2048
so we won't see any rounding "luck" up to wscale of 12
(tcp_rmem[2] >= 128 MiB).

Keep rcvq_space.space one segment below window_clamp, so that a full
window delivered in one RTT is enough to start growing the buffer.
Full segment of headroom avoids the issue reoccuring if sender
wants to only send full segments (we mean: clamp - 1 - (mss - 1)).

[...]
---
 net/ipv4/tcp_input.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index ac236ec958a8..a0ab7afb152e 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -284,12 +284,18 @@ static void tcp_measure_rcv_mss(struct sock *sk, const struct sk_buff *skb)
 
 			if (old_ratio != tcp_sk(sk)->scaling_ratio) {
 				struct tcp_sock *tp = tcp_sk(sk);
+				u32 seg, cap;
 
 				val = tcp_win_from_space(sk, sk->sk_rcvbuf);
 				WRITE_ONCE(tp->window_clamp, val);
 
-				if (tp->window_clamp < tp->rcvq_space.space)
-					tp->rcvq_space.space = tp->window_clamp;
+				/* "Round down" to full segments. */
+				cap = tp->window_clamp;
+				seg = min_t(u32, len, tp->advmss);
+				if (cap > seg)
+					cap -= seg;
+				if (tp->rcvq_space.space > cap)
+					tp->rcvq_space.space = cap;
 			}
 		}
 		icsk->icsk_ack.rcv_mss = min_t(unsigned int, len,
-- 
2.98.0
