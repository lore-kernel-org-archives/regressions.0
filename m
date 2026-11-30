Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021845;
	b=m+bNA/fuQqOr8KUTM4opVPHp2ZfIwbj59iylBjrbH1KB6BdKmvhzZCTPBfVOFiaYRaPL
	 Oap9JJ/hni1LL8Cp9oHVXNW8zmpnu+Cz3FlIP3JCP9t21M96NkYtGdRPkh1OqxZjkM5RX
	 +W11fiFb5W3e7rNE0Tl1ev95FnMA930OAYfl3IMt2vgAIzcLr1Utc/Aviv/9R4x46wLOt
	 4kLRQNzIjTLdzVCa5oH5/68Sduq1ETm/Pa0MLMCJ1DZypLJCPRxphxsZQjHy/3rxk4qnv
	 7o+N9ngAUHx7M+0tk8v4qLfTCyDZI18BmkKgpl8E0WCYFkEY8RW7buEgS1QJWa/znXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
	b=tPeO4ylCb6kA57eulWif1kp4MsxKKzvi5H6Zikakvxb/pNuragUHDi/feJs8c0HST7K8
	 NI48GkVRXrU9H+IRKiZAFN+44cYXoqTO8dymmLf9Q9ZzbhOetD+OKiRavL/6h6wG+37tW
	 1kFf/9Sb1XVBK6ve7bve80a0PL/o1F0SKTGvIlQiv7QiPZDy8LrYNbaQ0VqwnxEzyx9E/
	 33DVhbOGQwe0K7K+kKJt9FihRboAMkfkTDTkSZSBOwfpZ2gtP8Z9z+suq8vVmD4/YpfEI
	 qxQkrFpAa7/ksSkBs7yoPXSqtNNplGrsgsPJGnJO52y5PMh/rE9pR5XrZuzaiOIM4dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0rXS7Ta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944AD606A32A
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 06:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944AD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0rXS7Ta
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so17359230eec.1
        for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 22:57:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796021845; cv=none;
        d=google.com; s=arc-20260327;
        b=Cs/bxIWRtFlpaliDvmcV9uSfit6KK9EWE6xq1zh0m77Kyi88bSNf6iwJU6bn1ee71p
         oK8RSLWqbvkb9C2u7QVicFs4AB0oLGldEH0zDP4W++knu6w+t2oKCoh5czQkyXMFXrWY
         pZKcYi7TrQc9BMVpa1Z9Ynf6foBxRJU+RazUr8C/yD1vx75G8Y33qO01RPCeWDKWNtiH
         XnqOOTAFq/bBlehGgiW5sJnLfNHk/KTEsVYZmlREAhOysUdad79RX49FQSWwHSb+6sIA
         RSDhbeSBUQrHNmJSCrzWktPU3uIlv8ZAOzYH6As7Ma07NRFGHrATEXzC5rwWCLtLdfnZ
         Romw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        fh=vdN/uzt3VU/N+sxja5oamciJVrsV/WzZ5/9e+SRV+HA=;
        b=bBFACSP8HggCgdoyFwaORTfrrEH15+x7RQwy3/IybdANmUYs18JMuZHP8ejJkKskOG
         Ru8hg3YhHsm6DhcdFEnGAWHPce36e6Fe+q6IftYfrpZyKxP1E1fZ/doItZeCnZmiBfES
         ToT/qy1N13NT+uvVqAyeqrCE4qW3xohF37SUNHhgr5tRdtp8G35fNq0vu9NsN2/3Ew/N
         EFgvoonN28N7l0jUHgsDDwg4vGDj4tldSs7DqyVZf6cFMYBtyWtI2x7ZAXoEUH1thSMM
         0G2oN2c+8p6zyOOAcjUCInnQn0ZBYW3WwLkz16JyfHktMb4A+RTkNgWlzOevwNl+hEai
         6W+Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796021845; x=1796626645; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        b=B0rXS7TalSsH3rpPDRSgU1R15QF2YHaYZmMzPCU0DBoSXNBrstzPX4764S23/tceA9
         mYruFEoc5eBrdC7XqSPDYJT6F4tzhe6O+Dd5LP3NMuraogcv+0vF9yjSN0W7xYHPXqKQ
         RrKwVjBkRXVmuVSMpSRmfM8tzCHmFsHQbP9eMbA00kmoKmXZJg1waWxv/eKDZx7DNLSh
         IQrBr8Dgl4kW1AyGykgJCHgUwWHGi7x8VSaPaXh8NNiaCQ6iueJkiU4KrHSDSuTUS/Tc
         dW+aX9L0k+Vy7f9aPkeNFZ74irH/3DvgE3prrMeSvYQ0D0ZmnUJOiJfwK0SzUhqmvqVd
         pF3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021845; x=1796626645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        b=kJpNjvCbzOfa2+mTqHBCOmc+8+zU2syGYbhAXsNExhcLAvNZsFujKqfNKlPrM1cSkJ
         Hewq4g1WnC+Ix5LcbhCMoY5VzCMs76pFs73dJ98EJGr2J9a2OEyvyvV3shycay2zbJrk
         Bocx9txzjJhrviHl5Q/Fv8Pp/9h7GXr4lqNzO/zncDgnEde5TkJmdE1DYONse5xI5ZKJ
         A2QGxqyOHGObBA8L5/utH2+yQGtDXkMh6chYvZof7RbWWPnDLpoVHz+FsEXGu5I9rqY9
         ejsko0756zg86UwUAr4Jmci/16vRL0AyM1DJrs3tGaBhHUVWQVGzX01TF+mg+xtVtrBz
         Nwrg==
X-Forwarded-Encrypted: i=1; AL+hErGPdt/7JocNQwPouzSLV9Jb0rgmFJ+1X3n9xV98o6LS/Q88Hr77DxI8dsDilt7wXjoF5hFNcsYUzJl66A==@lists.linux.dev
X-Gm-Message-State: APuU4Z+uDaLBO1zEJ8OV49bh60LUnsF5N0m/25gEtLOmcqsHh1rBmmPX
	Xs46LpbXMEICnNGp7E1p49VjFQramZbZnzJfktH5hnSB7LxJJYpIGKy1TtB5ZzrB0oGgFAyLfIA
	AWZlKs88WldILfC5HKUoW28rqfq22oIR+vb8Y
X-Gm-Gg: AZFdTZdy94TMEHR902kFICLYJdEuGriI4/GkFNksUM1Dv4dqU0rtQb2X48l941JU5oh
	utlB6uC3fmsQes+Klw+PraqqFiJiERYz+KRx32+P9WvpUIHSzUnJEg+OV+xOWLe+NFUWzaSDT4Y
	lX3nFaoefPCu2t7pkn/1Bv4Fp6X+SItiFUfJopVW7pWskZ1wJU0aR4UfU2wyXGDaUWXD11iusp1
	+ZwFQjBRdwJg/wp5M/7CfQpb3U9j26ORqHkILLzmiOXKUq9VRvkgqhDRROrnaL6POGNVLrz1B5y
	jUuFuSTjcvWuEmciuRUtdlVyPcYbr9cD4KNT86Q7RWobyEwlPXrL3HyQRYABvUr2NmLb3X+BQLE
	HLpqFaEEFbOHCKOK2y7s5cw9vLyexNdg8nH7CLrzMHrWiL8EUaSpe5ZLFroo8mA50gKw9dd/Pl5
	JUg2Tdrr5jmT6Tzvhcp+2AyJ5DEfISKiowrgHJwbmR4oCMieHX9ivek/jpcc+pTKV73o2PULFTt
	VpYLvSoRGgHt/xti8TazYQzLEEu
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id
 a92af1059eb24-1b5568a32damr31125432c88.20.1796021844643; Sun, 29 Nov 2026
 22:57:24 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAGyO31tYkSetfYtH3pcziC3=jM6mxVYEsw1BieUxv9G_theY0g@mail.gmail.com>
 <2026113026-doctrine-freefall-1d53@gregkh>
In-Reply-To: <2026113026-doctrine-freefall-1d53@gregkh>
From: V SS KARTHIK <vsskartheek@gmail.com>
Date: Mon, 30 Nov 2026 12:27:12 +0530
X-Gm-Features: Aa3M54qcCnk_YNny6narrKb9NC68Qs2d9VwjT-gFtehwhX4wHJ9g-Xm4U3OYnR4
Message-ID: <CAGyO31vHaQWpg_LEg4u4u33RNnCz3DJxiMZy7WfykgoX1cuyDQ@mail.gmail.com>
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel()
 / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, regressions@lists.linux.dev, x86@kernel.org, 
	linux-efi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Sure, I'll start a git bisect now and will report back with the results.

Thanks,
Karthik


On Mon, Nov 30, 2026 at 11:57=E2=80=AFAM Greg KH <gregkh@linuxfoundation.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 10:56:05AM +0530, V SS KARTHIK wrote:
> > Hi,
> >
> > Upgrading from Linux 7.3.5 (7.3.5-arch1-1) to 7.3.6 (7.3.6-arch1-1)
> > introduces a consistent +8.03s stall during early boot before
> > start_kernel() initializes printk. Downgrading to 7.3.5 immediately
> > resolves the delay.
>
> Can you run 'git bisect' to find the offending commit?
>
> thanks,
>
> greg k-h
