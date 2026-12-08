Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721951;
	b=bMi0kJbbysTyYMXF4XMC5vFpCah9gUVBldg6VaRN29mTOvIKdAz0kv2nEUJYB5h3CPRs
	 pvNQZfX3HIJAdPi6zzcaeLMAUFKO45DBpW436uDrbeRhJfk8dAQYX6zBAb2QqYWE9M/dv
	 FuYCNHEVTC7+xbUKZ7Migs/vv7tkU5gMCPdF+If5Qz+RUeXLeVr0qU5+e9WKn0Vcseib9
	 Dxp1qY30oQzNuNYPlsvE3pylcokiTpsHUi/kqbozP2lHvxx9lAGKrZUcqmYSlwA0ogfx/
	 x99MNMdqj5SwbT4X+Mropp6cwFHv0Hyp9XFQ+2XkB6ve+y5dIIUSHKRodCwL0NQr/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721951;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=A5WqLUhjU+sArPx5bOc03GE59A+tc/uUx8Ju3pAsdRU=;
	b=uFFJ3y55ADgA5wVEkUUiGTnfvPOk9vh9L2JQpHdwIaHDcwapsnDaEEyZvUfI7n5icLg/
	 rbyZNPwVnt0A+rE2f3hseSEcGJbhY8zF1a8e/gCG9/V0MLGcdXEbXI7AD6Rs97A3wor0e
	 dgQZGrsUe5sxPh9GQNLWs+PBVIoWbQP8eQkQZOA59wAwRom2UB0Ilu/DvsdGlFZOiTkt9
	 1yW3adYKts++fFgF5ZQUaoNbxN6O1UUjtXZZM7RnyJtQhChCRVGu+QsNqgxSh6HqhOcRq
	 3mOGfSSNbFO1ep9OSWlUuN6xUOhiSZd/D9LfL4imSSIjkPH37kRMCmc5H3RhMrK7P1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RmjHIrmt;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 60AB1606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 09:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RmjHIrmt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796721949;
	bh=A5WqLUhjU+sArPx5bOc03GE59A+tc/uUx8Ju3pAsdRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RmjHIrmt7MzZj9Bj0yU8KJd8DFHw/Ox1mre53nRR/79ATcZsVxU8LZbd7+AJ38Xzj
	 TRFC9Wqt83WikV/In+bpHqsrJmbA05LYLJPZANtW0Lpxbixxjl3ZUqw4uqd3SfGlc8
	 pJ8P2SjQqro+NMe4JyUWTT2TB8GPIcc/H1cQRMh7Lpnzg2kBr+AVA//nLaBq0U0HTn
	 gD4wk4COh/RhTnlBdYMQE5xoAzSdeA567lpKO8ur/9oN+nfYHRGTq3SKJcTJuzkVd9
	 h7bAogRrIsii9zR6Q+a/PNhfPIWMHURKe25bcPrwn2huyDF58E3Ex599k6INfkezuc
	 Eke39Eth/3FOQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 3CA4460056;
	Tue,  8 Dec 2026 10:25:49 +0100 (CET)
Date: Tue, 8 Dec 2026 10:25:46 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Paul-Louis =?utf-8?Q?Charri=C3=A8re?= <plcharriere@gmail.com>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	netdev@vger.kernel.org, Jalen <jalen.lin@gmail.com>,
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>, regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: flowtable: remove hardware flows before
 unbinding
Message-ID: <axfNGhqpyMk-5lYr@chamomile>
References: <CAHqkChbVoGHrWtaFyGFaLQDiAunWw1qOpW-vKSgkKxWEfQ_tCg@mail.gmail.com>
 <20261026035651.40052-1-plcharriere@gmail.com>
 <a41e4ebb-cee7-49f8-a4e6-85bb94492b17@leemhuis.info>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a41e4ebb-cee7-49f8-a4e6-85bb94492b17@leemhuis.info>

On Tue, Dec 08, 2026 at 10:21:44AM +0100, Thorsten Leemhuis wrote:
> On 10/26/26 04:56, Paul-Louis Charrière wrote:
> > Since commit 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable
> > binding"), FLOW_BLOCK_UNBIND is called when the flowtable hooks are
> > unregistered, in the commit phase, and nf_flow_table_free() only tears
> > the flows down later.  Their FLOW_CLS_DESTROY requests then find no
> > block callback, so the rules stay in hardware: the flows keep being
> > forwarded, and drivers such as mtk_eth_soc and mlx5 keep their entries
> > and reject a later flow with the same cookie with -EEXIST.
> > Commit 5acab91458ce ("netfilter: nf_tables: unbind callbacks from
> > flowtable destroy path") had placed the unbind after nf_flow_table_free()
> > for this reason.
> 
> Did this change and the report from Jalen (linked below in the quote)
> fall through the cracks, or will this be addressed by one of the various
> patches from Pablo that are trying to address problems 13210fc63f35 caused?
> 
> https://lore.kernel.org/all/?q=13210fc63*

This is on my radar, I'm testing different approaches on real hardware.

Thanks
