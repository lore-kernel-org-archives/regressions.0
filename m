Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678260;
	b=GUYQeLEEpA96vMJY3iWbfOMAjXYUQAIo8AjN0YzzrZBT2knAYdfTX2HvdQxlh3+SmxLJ
	 gNLitCsof2jDsF4qL0RS5c2UNtPMPEfy5RG6ak11gGJVYn9wDf4CeiInM1iMNvVyj+5en
	 914pqEYkNPshw/LkzhfGrb4vcc5TinQcg8kFsH/pjO7ZcIp+vZGQMvgULU7LwhRINnugo
	 MlCjPjiHieI7J+J3vGygFJuWfkf/x52su7KwNWrxP6q6wHtVjdUwzCzzIIol2PoBcLlqS
	 aEK3SXYc8hUVhTE/4Cdk+snaItcqL8hBQxJghMw5EJK5O2KrZEJLIgAOM0S4EfOHMzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
	b=D9Fruq2C4za9r+OrBRUrLRzARE2m9fSBwwGjBSCHOemVGCQS4RrZDzweO/+PdeScsJX/
	 6d0ez3Vjz885XtJD/OLER0wLiRgqx0xiWehaKeVstOGz9xSRKoHlr2sw7itj+pOBUnP7a
	 1wCRU2RH8e/FNR2vwEOQldnmwx0wD116fOzaf8GA9D8jNatTa/PK2ijCFsrGBLu3OWCfl
	 I5gihVUozYipvcHKKslHp4WvqjGmapvSEJ088S4dSIhBgqMY5HkZHyYeU2N+Z5na4Pjo/
	 /d57XdqKtnHHk7UfzHIswiEctTtxzIxuNkUFAOMWKcXrGplBlzr2PSlR6SYZdW4wBYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=LQ7SxjFi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F41606A32F
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 21:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F41606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=LQ7SxjFi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3166972f8f.3
        for <regressions@lists.linux.dev>; Mon, 07 Dec 2026 13:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1796678259; x=1797283059; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
        b=LQ7SxjFiwhGcBnWHCju+SwmtZkp6f3i9ImqrNHKwdd+71jKf+mDmyoUNnv6luo4gIz
         Ccvk7AxfXjUk8/Ab/PRsZxzpbNiXVfAPRqmVwTPprnqg3658XYcck+SO7KaJ7kRTTikG
         I4l13d6y0X9stIK3xQXRUP1797bIWU/OUxfAc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678259; x=1797283059;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HYU+EdL7riEFnnvIJW+6NlMBGiOGR+x86nAG4bc0H5E=;
        b=aVCZ+al1Hn13r5a53cqgOYmRgWjm0Q2oNqZEYeJ9vxh/ND/O2oeuyVCR8MaORF7D60
         FjE5hemSvQNRlj7zaA+X7yAt6pdUPlp0inCHWAENNjh1BUduhOT45noeiH3nXNWX/U3N
         +8dfn23+Pn3GLg/KBELUXieWPakxxh6iN8rAsbqehPKFwIkpY7Pcitqun5P9HHPSD/U6
         hMewWHK3gK/KM7PDbI0CG98dxzc+3vB9+/RkFYmUUY+zO9CbVGcQp5fDSkxJ6YyBUiND
         9dkSKZbPWKSifkkah/A+jpQLdk5UfP+fANMYlYurcvXYTEP4nGRfidh0HBz0PKyyAmNN
         UYPQ==
X-Forwarded-Encrypted: i=1; AL+hErFN/8P+C9U1FANPvWfIm6h1VgqtfasGHIhAlj9SbDD0RgXGqWqtovb+cSq1IVa5wBa0BQtgo8XV5y/WhQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHSn/5cMeAEUMgSlGOmkUgLX+R8+zgb8QCva3wyOYiz7YIi3ck
	YN5XhV+t9YvshWjtzXmFccTMSOmdPrETd8fYENM/mWnQykKZxFUW8sbQNl87biMhMTU=
X-Gm-Gg: AZFdTZff+wLtVPENLEa39hXycmrUs9ZYFXr/ziE5lL9DXGEw+Pr9tmUXGRrmJFhpSkj
	ZR9dLrb2CcBQbdy5u6DIKrGO5tuOx5V/nUwKcFx3/dxKOYMP4EB9QXioM5+RnqnTbg89jIUxcYO
	rMJSSCdlhdGdcRzj8HesoeabLxgSgAyc4BXVc0nLgpLIVnWj/tErBEQGrDm+1IK6+Tx/lxD11K5
	fYzmm5DYnxo8GxPoZwiAz/JZ80K6SpMp2W7QzsO8vg0g6t6Dn7vhUCU5CWqyFamYW3rcgIUpny1
	uLO7GA7d1WxwyTl3lsaPs503bbCpQIW0Dn+2HT9yZWqQkZz9o75WTOydkdBAlnZX6ZI/d1M9eUT
	ODfi/bJtAaE31w/1ukT+2gfmpgyKm4p1EcoNV7Mfmw6d3qj4hAT6RKnWCo6RK6p/sClvXE8+QB7
	pPYdq2r7WbHfXG+L/AU2Ybg7fNDdqq8cyksm0hkqD75oqWPJVri5X1r5mLkvvOdiDGphzCOCSNc
	Np/AxMXbxt3hQ2bUSYA3ASZWPtmGgv/TA3uie9c+KYjyG4tLJZn81nvlnFD4S++Bxg+E/70IzqZ
	9CcLp3H4OMPOLzjTSLazvwaQMznfkjhi06jNoJ2n0ZWjobfL71YfcW4RBi52cLb6bHNEJfMy8ID
	phfvN/J5yEKdOGgs9e22ArWzPx+OKsViQuq57F3W1Ttg=
X-Received: by 2002:a05:6000:29ca:b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4d1ea1d5f47mr17887915f8f.33.1796678258794;
        Mon, 07 Dec 2026 13:17:38 -0800 (PST)
Received: from [192.168.1.182] ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dc5e609a9csm4866170f8f.58.2026.12.07.13.17.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:17:38 -0800 (PST)
Message-ID: <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>
Date: Mon, 7 Dec 2026 21:17:43 +0000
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
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 Dominique Martinet <asmadeus@codewreck.org>
Cc: David Howells <dhowells@redhat.com>, Pierre Barre <pierre@barre.sh>,
 ericvh@kernel.org, lucho@ionkov.net, linux_oss@crudebyte.com,
 v9fs@lists.linux.dev, linux-kernel@vger.kernel.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
 <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
Content-Language: en-US
From: Michael Mulqueen <mike@method-b.uk>
In-Reply-To: <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Thorsten and Dominique,

On Mon, 7 Dec 2026 at 11:23, Thorsten Leemhuis wrote:

> Michael, Dominique below mentioned that it was helpful if you could
> post the forwarded patch from David (and I guess ideally with a
> tested-by). Could you do that maybe?

Thanks for the nudge, I got part way through digging into this more
thoroughly, it all got rather more complicated and then I got busy with
other things.

I have found another facet of this bug that leads to an unrecoverable
hang - it has existed since v6.8 and still does in mainline. I can't
come up with a real world workload that would trigger this hang, but I
presume you'll still want to fix since any local user with write
permissions could use it as a DoS on the mount. Is it OK to post
details and a reproducer for this on the public list? David's patch
does not resolve the preexisting hang. The good news is that Pierre's
v2 patch seems to solve the hang as well as the corruption - possibly
worth reconsidering that approach?

I've found two ways that David's patch can oops (original and my
minimal rebase):

1. NULL pointer dereference in v9fs_vfs_getattr_dotl() - every stat on
   cache=loose, only on unmount on other modes.
2. NULL folio in netfs write collection - occurs in same conditions as
   the hang I mentioned

The 1st oops is simple enough to fix. Would it still be helpful for me
to submit David's patch with the rebase and a fix for the 1st oops? I'm
not sure where to start with fixing the hang or the 2nd oops.

On Wed, 18 Nov 2026 at 13:45, Dominique Martinet wrote:

> I expect this isn't making more noise because applications
> generally don't stat what they're doing but also that cache modes aren't
> default so probably aren't used all that much...

Agreed. The project I'm working on is a development sandbox, and it
turns out that all sorts of dev tooling makes assumptions that break
without the behaviour that cache=mmap unlocks, so I'm probably stressing
the lightly trodden paths.  But for the record, this can be triggered
in more realistic ways, my reproducer only does it that way to make
it simple and reliably reproducible. You can trigger this bug with a
mount-side O_APPEND writer process and a mount-side tail -f (polling as
it does by default on 9p). SQLite can trigger this as a single process
because it stats itself a lot.

Cheers,
Mike
