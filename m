Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584367;
	b=mtbx8QIieNSr/AW4z80LGWq35WIPAcf5ixLjpop0lLoWKLz5Q3ipLlFR9ILgfHToIjIQ
	 hxYIQX4c17j8h7KXYdPPLF5ygB6j7pXbuh9pw7TIXzcsFHSjvakdg4lXPaeyN5VYQazR0
	 pOwonT3wOqotTtAPM2VhLCjMxnNH/D016y7eGZnMPEZBEZ9RWCz0ZNcaprnhTX8yfFc6X
	 g+V8lHqeqQfl0Jxou/9UN25QfNoqoXWq8Kh3tXAJhxIsuGXQxoDthKfYjof2HmKHAULUv
	 dgTYMftMVGl3uAqhcnlP+kil0UsVH+QHFXl/NNO7SBe//wECk5gP6NxcIobMf8wGa+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584367;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MUJ0BKvazquGJ0hNcyUDORwYm720h8emQCCZIb6P9gE=;
	b=3qz9ZY01eleCvw/FuUP+ZYCMeJYCdlC1xpcGxcd5bq/KWb+c9I0E1QNlafMCZtGlZwAZ
	 nambokD4ko7JCGEaJsnK4+4plWcXCD9PX4M1kig8+AoaT2/TnlGXTPlBCzwqfX9LXSv/J
	 nJagAxRi9/BCc/7FLPxuIO0E/mDrSQn1Q3iXw6Hf9E/XsxtB/OJmElki7QLBcaHwRAyY7
	 Sa2bVqIRA6KBJuXjKxVBPiX2IWwQzoC7MVe5iKWrJhXnSFetijdFGxVuhNZ+E3dRTuqfc
	 cDbajO6JD7FZQfggsySDPGUYOkUfRpxrBNvLFWAP2BfG4M4/DvOipE1GXxVARMyD6oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQSKslip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50DC606A31F;
	Tue, 29 Dec 2026 22:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQSKslip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DCD1F000D9;
	Tue, 29 Dec 2026 22:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584367;
	bh=MUJ0BKvazquGJ0hNcyUDORwYm720h8emQCCZIb6P9gE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QQSKslipgXt85ebY1LitgGGiUtxHgB6qtBJA5drwddblIORvUXpNUudLr0l/DWy+k
	 JlcasXL8KCqln65lHCNEQ9YLMSNFICI5XHseL1J6V3E38PG/1CijJ4orTwpqLjm1F/
	 LeQhj7hpW5fhCdIKgfxOrxWJLZdDpnPRMBen3h2xo4i0zUCDg29uriMX3SZDqUHKts
	 ZFruF3QT/T4jYhfO+ApiMcnmQVyAveVAbD4ndFSIISCGOkqfapmyBHy2KDpxixVL6x
	 cmzHnqX2lgby2qmAmoKjogF2My4xHLeLSfy34rs2fzpDcHQv5kvlOb2AyHWPO9J2Ve
	 4vfs/WXge0aFA==
Date: Tue, 29 Dec 2026 14:46:06 -0800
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
Message-ID: <20261229144606.38012a6a@kernel.org>
In-Reply-To: <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
References: <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
	<66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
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

On Mon, 28 Dec 2026 20:52:16 +0800 Jiayuan Chen wrote:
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
>         copied -= inq;
>         if (copied <= tp->rcvq_space.space)
>                 goto new_measure;

I was hoping to take a closer look but seems like that's not happening..

Does this work for all local connections or mostly for loopback because
loopback has 64k MTU / MSS?  Similar thing happens on veth which is much
more likely to have a normal MTU and IDK if single MSS is going to work
there?
