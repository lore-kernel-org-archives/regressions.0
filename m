Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742730;
	b=m6tcFF0J+vTmWaB/p72zXgPnIPvymhpGYo4VpnIiUxzzG+p9+v//SoVQlvUni/F6EwtM
	 sTw4PkXyT+doLO14IKTURDoPDGtzGmE8P6PCEueA10YeePCKEQ2PlK6XTyXS2bslsrT+M
	 c2dn4jCe++ppvQiItq49zLYOG91szFLCWDM4BA3VJaBJQ8MJIrqoohIvJGMVUU/M+YOix
	 sIiRooaxPKNwDxlPQug8SLcx8E0xixAPR6KZpUodPUPcHuZQwy/K/AOX7DQz89Ln6Nv4q
	 crmrbVN84+KJ+6JN3WJI+XlklKr/HiHTu7peDUoWhoC24ocNMLgVmG6KRYMuTnk0Lvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742730;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FSYRK41cO1LVTYK1j4i/9H6O1MPBgNJsI8/GZ6km7Ok=;
	b=2J/91dpSTOSAH6QyKWmYqTn6PScER5nOWjwb9HjIH82hfI7+TigZ6w76QMuhwk1xlLM1
	 sRoGoqKf0oOZdf9kZ4SkjDK3QUOsRmK7/fZIwKT38KwaudRZ1e0hv8H4ZsdsfSazjlJN1
	 g4GcH+hy02m6uTf5626DHKBVRCOcIvB2TSrFXnzChcfQOdQxPWjHRi63TZOLoJ06mjkmv
	 skkVOm/70UDNH5k10frtx2g7Y5tfm2uDEkFvtKaqc43fNBngz/ARZ3Etv3hiRPWPCwSbU
	 3aWAOt7uUZ0FbFvAZws6GTtxiXY8+V0hoXuK7NFtYOXP/v45tJvkaIMf3R78vJYqpnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOyGzKKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A94606A686;
	Thu, 31 Dec 2026 18:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOyGzKKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32EEA1F000D0;
	Thu, 31 Dec 2026 18:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798742729;
	bh=FSYRK41cO1LVTYK1j4i/9H6O1MPBgNJsI8/GZ6km7Ok=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oOyGzKKhcZN8sYlv3DV5yyduodj4bsXbgyAXle1T9rDPGds8YXozy32736ZHm470f
	 V+oxu9omwvzmkyVOD02sxz5BJxt/s+U8KvCn+lDXLjW5x3ZShcNm3dNeTDaJPnwTjd
	 MeHgaSXpIeCzyyyxAKaI8GFnibMEYBJxLxllN/SCy4wQSs3BINAJNVBwOR6+t0yOVJ
	 FxhYNlFrgNWoV7GnkeL5cPha2LTcv2jBYN904vNdvcUdg/T5Qd7s5jlEjvnML6/0Ck
	 21kbL1huEw1q8O7YnyzxgdZr9PWuo8Rc9MvQN17p0/+fPlBCyYPKQvTk9ecZqNIUfq
	 ivREbfzHqRkXg==
Date: Thu, 31 Dec 2026 10:45:28 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: James Sawyer <jamessawyer@outlook.com>
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, Kuniyuki
 Iwashima <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Message-ID: <20261231104528.4609e221@kernel.org>
In-Reply-To: <DU4P194MB29719ABE1203E817F160DC9FA720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
	<66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
	<20261229144606.38012a6a@kernel.org>
	<20261230071835.2855e6bb@kernel.org>
	<DU4P194MB29719ABE1203E817F160DC9FA720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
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

On Wed, 30 Dec 2026 20:27:24 +0000 James Sawyer wrote:
> I also tried something close to your case: veth, MTU 1500 sender, 9000
> receiver, XDP_PASS, 20 ms RTT, tcp_rmem[2] = 6 MB. Flows with sk_rcvbuf
> still at 128K after 64 RTTs, with a reader that polls every 200 us:
> 
>                                   mainline   yours
>   as is                            23/60     23/60
>   without "copied -= inq"          12/30      0/30
> 
> So your patch fixes the threshold, but with this reader the just-arrived
> data you mention is enough to keep the flow stuck. Removing the
> subtraction was only a way to separate the two, not a proposal. With a
> blocking reader the stall was too rare to compare (1/30 and 0/30).

Yes, when I was testing it Claude kept insisting to just divide the DRS
threshold by 2, blindly, "because it helps". Sigh. I'm of the old school
mindset that things must makes sense, not just work.

> An AI assistant (Claude) helped with the testing, the analysis and this
> mail.

Yeah, I know, probably true for 75% of the emails on the list today.
Thanks for at least disclosing it.
