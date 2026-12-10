Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897382;
	b=RR7BDpswCqqLQz9OyNxWoXJ1aqpEthaPfKToj1R4Eeqfwl2syRz927FM+l9GOoJbFwtN
	 Hy9MqVkhdgaAbD8Pk27J3kSlhyQWHs/7U3ge6Ic0qRZ62e45Ic6ye4KEe0vDrMDkTmn2r
	 T6HhRGmBygBv3lks0UGTrgmPYF+JZHge2DncC4qauFKZln3rusK6bCi6VDp14gZ/MzhAP
	 A0AW6VguDohLVFUfx3fP8tGyw0jkFYM7r4bBEfh9Whi8YnG+1NZpiecx79PX7AqlrZ7C/
	 1js7Q2bNQ12KZDqHaRtZya5GnP0Wiapm/eSi4uOkp9MT7+ET6HaYhRoVbKQqPK+N/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897382;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
	b=eDcOEv5RbCokLdGZWCoMyqXWOMv+ThbcLBFNeqobxd7Iz69VuI8lFSosbehe3e8aQcUM
	 WFDkFAHzdj+byH3ap84K0xshzBN9tQln5SdQOWG6FtdVPxQFmYa2YNlFBu3PQUnF8pMgE
	 w8CqN9sUy7qU1okv12FyPVbvzVAlLJDldCG1NV/Lky0CxLdF4D8ZJZODRVb0HD4cGrmhR
	 iLzUwVFHlhN2oBdU1ElkFtjJn+azPUI5a5wLe+4CxI0Hn+mAsVmDBgDBIcDqSZNaf7YbS
	 qWhPzEyp11kuxW1T+aM2SP8WYJ3qw2RE3cL7sYVY9Rw4WwqbmaafxlGXNkhhAy+If7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WqiULrLd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFE7606A6A8
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 10:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFE7606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WqiULrLd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796897381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
	b=WqiULrLd1DrjvX3GaVYtYHvN3jE4BIxX3iB6yEoB96Zk9Op+FvjPX0C03VKhoEWFLBmfJ7
	3VuXBFdBBB/V0tJn+/Ag/ltDURFEgc9KF9HQeUQVZdBV9NS3nayOYvzuUzvLf3HjwJU+c4
	rzG3vyoa5qinF7uujzX8yxS+PamzXHc=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-396-ITcmcuA1P3eISGeSNNSOdw-1; Thu, 10 Dec 2026 10:09:39 +0000
X-MC-Unique: ITcmcuA1P3eISGeSNNSOdw-1
X-Mimecast-MFC-AGG-ID: ITcmcuA1P3eISGeSNNSOdw_1796897378
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso257566f8f.2
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 02:09:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897378; x=1797502178;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
        b=ZZ/UpMenmaG9w7DIhwwRPq1CwprnoMij7yG6BZH8VW/5yWnu267RO5MeSivZGeE3rh
         kArvJgiIndopfD1Q9vdn0x+2VHsDYT0DgBr68hdUZDQRhBZUEMOmQ4O8Db3llXuYkLcM
         NTfjNjjrr/BgeiYb1gVimfdUqkqaVy7LJ4jXOO46ZsY6YK0DgnY0U9BzsxwkrJEYh/Ob
         vbWmEV14Xx5/Iu+HMHy6scNsv2JoGfqU17Nm2IOAayl8WulJPLEwrwJmNgs4F2B/VhrY
         1r2GA0LJphFdyt1AaCAP8u2tT8gslO0H8pJ36yxGwClNspD/JpVxUo04civWKglqNqTC
         3gig==
X-Forwarded-Encrypted: i=1; AL+hErFT88wGyUwCiKrB9ZzLg0vQU/1Qcf1L6QWMAdXOG1nw+A+rYdhgJkF5Sfn1BBatm9abMiHOAYEMg88NdA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGFbvt8ogq2KZGalElJymZX0dq16HlSul7P9r3zGQj7kf4BfCjC
	D01P+ILoGx/nFpHwc8Vhz1/vASxW47ZJ1OxgzOtq7KzkTKH4tRKy8r3ZijskeJKIuqZxil6+ZNd
	xUy6qr0+IP4xZnwKRNVFBFPFkKcGKQA5OrWJ/WEJAeVkvmKjr8Si8SpUDMV/498Yq
X-Gm-Gg: AZFdTZcRWy4d6l2yGYcac3gTt+85XfUzTYhGOVunS8uVo3XWSJEpY+clLBosUmuGVNU
	sUIsgsxjllOtHgXsGWqHXZK7OaAeoIFvMyjgEXkOFbpnW4/l3f6A0838l4JiKLijqJ+a1lLMJu4
	/tsjDcnH159UgESI+xeRUvZ+R8Jj4LXs3Ij6pwg7PUN6Ps6CZYkG0PQu2SGwyBmUDfchKszE5zb
	OcJ2RI8oF+gwAeScd+LwIgUZccUyoq/5YW3ApMfTtkppvRu+phkiMP2dXJGYo/Cb668J4ugHKTW
	Z7ypZVA9YZmutkGmJ8a2RoRD8TshpXCwKz7T7yCmdFAkszshuU9/kVHoubb1rVxAfcw5MUHGPWU
	62ozXzyJH7tzu9sxjtT2dgDVt1p647g4xR9BXM9vJs2tHkZvh/38ylhaC4Oc+LmqW6up/H4qyUA
	EeCE1o4TwoytUsWi65jfiw6jiUkq0hwg/HstoNahQo9eGQ
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10140829f8f.31.1796897377911;
        Thu, 10 Dec 2026 02:09:37 -0800 (PST)
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10140782f8f.31.1796897377420;
        Thu, 10 Dec 2026 02:09:37 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm11281311f8f.35.2026.12.10.02.09.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:09:36 -0800 (PST)
Message-ID: <1e41dd9e-640a-46ec-ba14-b31c5fdee285@redhat.com>
Date: Thu, 10 Dec 2026 11:09:35 +0100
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
Subject: Re: [PATCH net 3/3] selftests: net: test that RTM_GETLINK answers
 from the target netns
To: Chris Bannister <kernel@cbannister.uk>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261129223628.2167924-1-kernel@cbannister.uk>
 <20261129223628.2167924-4-kernel@cbannister.uk>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261129223628.2167924-4-kernel@cbannister.uk>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: B96y8rFFrjqtHQBLz7vCZbIURI6M74tPJcnsHIcG4Dk_1796897378
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 23:36, Chris Bannister wrote:
> Add a test for a property that RTM_GETLINK replies built under RTNL
> lost in commit e896e5c0734b ("rtnetlink: do not acquire RTNL in
> rtnl_getlink() with RTEXT_FILTER_NAME_ONLY"): a request by ifindex
> is not answered with a device that has left the netns.
> 
> The test does not need to win a race. It holds RTNL, queues the netns
> move and the request behind it in that order, and goes on only when
> it has seen each of them wait for the lock, so a kernel that looks
> the device up before taking RTNL fails on every run.
> 
> A SIOCGIFCONF ioctl holds RTNL for the test: dev_ifconf() copies to
> the user buffer under RTNL, and the buffer is a userfaultfd page,
> so the ioctl sleeps there until the test resolves the fault. The test
> then sends the RTM_SETLINK that moves a dummy device to another netns
> under another ifindex, waits until that thread sleeps uninterruptibly,
> sends the RTM_GETLINK and waits for it in the same way. Both are then
> on the wait list of the RTNL mutex in this order, and the request has
> done any lookup it does before taking RTNL. Once the fault is resolved
> the device moves first, and the request must fail with -ENODEV. With
> a lookup before RTNL it succeeds, and carries the ifindex the device
> has in the other netns.
> 
> The order relies on the mutex waking its waiters in the order in which
> they slept, and on RTNL being the only place where the two requests
> sleep uninterruptibly. If the request is nevertheless answered with
> the device as it was before the move, the test is skipped.
> 
> The test needs CONFIG_USERFAULTFD, which is added to the config,
> and is skipped without it.
> 
> Testing: on vanilla kernel.org builds in a VM with CONFIG_USERFAULTFD=y,
> the test failed in each of 20 runs on that commit and on v7.4-rc4,
> and passed in each of 20 runs on its parent and on
> v7.4-rc4 with 1/3 and 2/3 applied. None of the 80 runs was skipped.
> 
> AI assistance: this test and this commit message were produced by AI
> tools directed by the submitter: Claude Opus 5.5, Claude Fable 5.2 and
> Claude Sonnet 5.5 (Anthropic), and OpenAI gpt-6.2-sol and
> gpt-6.2-astra via Codex. Claude Fable 5.2 designed the test.
> The submitter read the test and follows its method, and has not run
> it.
> 
> Signed-off-by: Chris Bannister <kernel@cbannister.uk>
I'm sorry for the latency: the series was dropped from PW and risked
falling off my radar.

The fixes LGTM, but we are trying to keep the net PR as small as
possible this late in the release cycle: I'll defer the self-test
to net-next. Please re-submit it after that the fixes land there
(likely this Fri)

/P
