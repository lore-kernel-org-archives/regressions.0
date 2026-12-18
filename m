Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606209;
	b=YKhzJw+QLzdCS+a+SpIYnBZluTpY69eeEvKMT73qZAoQ4Dwt3ZxVR0KF6bdrIES5GWH9
	 p7qjsEP3QbPfKL3inzGmpMaJ2cvc3TdYy6BcsOLl8e1St8RhRLGBVFpdYKaNM9TJWeRHJ
	 md70xne+1DyychBzfEN24XBDD9Z2d9vJMmy8Z0I5Cvbvq7SGCd/t7J+yQDpk8mQKYojqz
	 6SMsaeor7EajrrqiadAPG7BV0MY6gpWivtQEGxM6LhFt1dc+1jTmodwnN30L8WNNP/c0i
	 9tOQwla2vmxTO+G1BnGL+Q2frZ2pw7j5zPSc/VAsnKDcM1Avwapc3N5/XPj4oYd+QuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
	b=UTrKuPNTtuZvJxC9ozpFFRp74wzcXM9jQe3uxp5yhx04LAGESpFqurQmoL+qxPrI4W/W
	 um+dOmM2lIymnGElqBFrRb1jtw/t2OtRM4UtSdq9WFE+cbaz4jb/m3liIoHL/mIaHGw6b
	 dJdBns4bC0yjnuSahGcaxlf54QX57zVAZ5OxZFLjNtr5yU5VRhfHcgPlqnGr0vM0tWmnk
	 vQ4LgcufoTfPkRlw8rz2kRHQ0aSecGoiLH/sNkEYXWOPOFglXFO5pBmDAQpxWazjCaOqm
	 w8rEfl/YE67OI2AmYRztt89JAIW5KJ0mT0b/fPBW2Nh8uskBykE0vy0ZRWyaohaDxSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kJiqoUUm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847FD606A32F
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 15:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847FD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kJiqoUUm
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so3048912a12.2
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 07:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606207; cv=none;
        d=google.com; s=arc-20260327;
        b=ERPDlvtI8k4FSN7CROEm99VVz0KUaf5gl3UqRsr81FlYa19bCjmIytIBgFjmXKTDVS
         IFu0fPzWmcoIOrXuvqgSZqPo6StpKQM3yE50VofMnl1JYWeixtNKFGkgk71Xw7ZoMsNb
         Kbv9ts+idHSqwqOJnZNtX7kDQdmHoRj43ASvM14StD4tgSZdigJ3m9EBPfXHygwPwIX2
         dy2U9zvF/0Zms2Ztpn/9eBC+wPUWawOBcOFq0qDba6y9cgRaxZv02gfBK71p/WsU/oPz
         3bFvQlCaW129M1ByWEHmM26LVCZwh97wvmlW1nBgEQQInH0Q3plGvcvqDiuz8o7Bsfmz
         OoJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        fh=fOhEYPOkDUM9sVrJw6LCbLsCDE9Ui4ITzaHXwQYaCiw=;
        b=I8u2wS49PjAlZwtvbSYUgATEsMpAuFK4Q5QBUj9+yXPk3OCvxH3aJmZhdHdVL//Pet
         P4TdiqA6+3kIGBCGT6FaoeaFB/OJ837hQfJf+gNPPcNrzLjULZZmXLJBbT7lHOnjC23+
         t4xz3zv8A/YLswqCPbunWHSDWFdgx3Q3xC3stNEF9Vc8gwjDgQxvvchYr9/qKCffyctI
         b5UBi/nMsTQO3ZM/EwTIjSm5jhR0K/plGfqOoaV2oVMx7BsPNN4W/uS76+Mm5e/Og9YL
         F1lBvqdUxGS+TACFg5w+GJwZSM+gXm8KjyUfWwy+m9hUzV3JwVsXfZqiy9IVuIJf9cmB
         JIeQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797606207; x=1798211007; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        b=kJiqoUUmiZhZ3om4kGgCibQysMFkciCeYWZhliUdmfd66r/Qz3lYeP1hPQWPraxYgV
         C1Gwva+K5in0f+Z9RJQMJivNdx0Im5hDJiztKi54gXJmysLx+mUEQR7XP6ryA2SuU6Wt
         jR/X2U7NVj7fDfe6ICOA44zEpDrXE/Apne23HMEmaHBvhO+ClbieMqczdGMyg/dHxoCa
         4LjbZ6qsN0nqR9G6P/RuNm3xsXRTRTNI9wj/ZbU+g3Q1Zb0hUKV4N8NTHzJHIjIiws84
         vkQw5/NczFHHXat/mGD5IeNeZtcNDZvNAJTe/tpXYONb/jll+0gnpUiiZowd0q2J5Am2
         IJ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606207; x=1798211007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        b=z8mRoRd+hl/HtgLUrIs//cGVi8US37+/2POn/KWDYWs5L7I4HwmuEiTx65sbC44X+a
         rR2JFQUpEpAbeCb2inrG28u1vJMf+Kjk8ZlJsEWjorzrKGcK4HpDbp6Oy5ZwfTJPisaT
         RWEna6UJDWWuui+oe3NwDMqugDQgXtmf50cAD5pKxapSmDO6dlbZGhynW0BVbRvGNiiC
         sSNXDcDJ4+vi0Ti8o0iHv/y6ASqXwNfsPC2CerqXK3xjh5Y1r/ih+9a7hZ6oX/EN6E33
         WH9miSXgqDBqFCdFGB0/e5h0ZQIOdwOLKR4mTxEybXHPC8sEaSXCha7h0OSrkGBEBBzd
         QByA==
X-Forwarded-Encrypted: i=1; AL+hErEshU9TwJL75J5hALPwt+uJSFassRgdr4wWjUXZtedxMAG0xZPJ4a1wbNdqi9KoCQAajIC56tayLl1EAQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEx+vzVUsDnfVjUm23kDyw0y9/G8Rx/TLlDHFN3BeRE0IG1Xgoa
	cLXTuyIIzO3O0CCmfBXZnXIwi5tKjEvP2h7JKlYW+yrXvMuigXTC1IbAuM0RGkZDHF4/iwG960g
	jk79G8U8onY3YUmU+rZaWrdaGpsERCsAP8Zc3s4uJMQ==
X-Gm-Gg: AZFdTZdBxL9RbO30RRDty12Kdqo5UlSDHGLK/aQlro9cQ3Fimw+ktwUH9LdaMYUBaH1
	JuSzBpAgarNMnmeg3PJISMxWjdeJUUQEvettFfqUVPNjmNUBJxOLA1aDVR+vvSucm6HwLK5E5Ad
	SBLE8rzSqt+FA+ZtR27uMWTJ/QIarogL31dvjV8NNsZI/I12Cs1hgBywCH6rIufKn9ioiA3i1T0
	nkE643pl0R8htHg1N0vWK7MRLF6xl3bl6I2kdoh3M/gakOtc3iMiknJd6aU0p5B2qIsf8M08dXE
	3b0mBKPGjy5o1X2WRBHSKx89e2WL2wYjXfbZy4cb3Y4pn0FEpYeDGKfUbO3vLviQIX2OfM6o/MX
	JvlLL907WKnpCkzH6UqmtRcmDMwyMidYBgVP2vwUZuiAqoKWmJr3y0fHzLMcan1wfe/EmkPfH4z
	zcLtDu985eQAfboKv5xv5dE7XfT/dPzJbr9uf0zlwmWFOAJ81X6b3KUT9Ag/+uz9bbPYmq
X-Received: by 2002:a05:6402:c50b:20b0:6cb:3a38:6f35 with SMTP id
 4fb4d7f45d1cf-6ccaf496c4dmr1197364a12.9.1797606206560; Fri, 18 Dec 2026
 07:03:26 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218080359.19123-1-frederic.nass@clyso.com> <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
In-Reply-To: <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Fri, 18 Dec 2026 16:02:58 +0100
X-Gm-Features: Aa3M54q9Am7ASui89YnH42NPP7QU_nHRd9nO2h4-VrrOT71-6i6odn9biKh7VpE
Message-ID: <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>, 
	"Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, 
	Tal Zussman <tz2294@columbia.edu>, Tian Xun Ng <luckilystar08@gmail.com>, 
	=?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

What follows is an LLM response to your message.

On Fri, Dec 18, 2026 at 07:00:18AM -0700, Jens Axboe wrote:
> What follows below is an LLM review of the patch.
[...]
> The last sentence doesn't hold for block devices on current kernels.
> Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
> generic_file_llseek_size() only takes f_lock when
> file_seek_cur_needs_f_lock() says so:

This was true from v6.15 to v7.4-rc2, but it no longer is. The
condition quoted in the review was the wrong way round in
da06e3c51794, and that was fixed by

  1448959fe3d0 ("fs: fix the SEEK_CUR f_lock condition")

in v7.4-rc3, with backports in 6.18.y and 7.3.y. Since that commit
file_seek_cur_needs_f_lock() returns true for a file that has neither
FMODE_ATOMIC_POS nor ->iterate_shared, so SEEK_CUR on a block device
updates f_pos under f_lock.

The patch is based on v7.4-rc7, which has that commit. block-7.4 and
for-7.5/block are based on -rc1 and -rc2 and don't have it, so I
suppose the review was run against one of them.

> So with this applied, relative seeks from threads sharing one fd can
> lose updates.  8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR)
> on one fd of a null_blk device, starting from offset 0, three runs
> each:

The same test on a loop device gives these final offsets over three
runs (8000000 means no lost update):

                            without the patch   with the patch
  v7.4-rc7                  8000000 x3          8000000 x3
  v7.4-rc7, old cond. (*)   8000000 x3          4006557, 3887625,
                                                3795021
  v6.1.187                  8000000 x3          8000000 x3

  (*) file_seek_cur_needs_f_lock() put back to what it was before
      1448959fe3d0

So the review's result is reproducible, but only on a tree that has
da06e3c51794 without 1448959fe3d0. For stable: 6.1.y, 6.6.y and 6.12.y
don't have da06e3c51794 and take f_lock unconditionally, and 6.18.y and
7.3.y have both commits.

> Can the commit message say what actually happens, and that the
> SEEK_CUR serialization goes away?

It doesn't go away on a tree with 1448959fe3d0, but the commit message
should say that and name the commit, instead of the vague "where
needed". I'll send a v2 with only the commit message changed.

One thing to be aware of: if the patch goes into a branch that is still
based on -rc1 or -rc2, SEEK_CUR on a block device is only serialized
again once that branch is merged with -rc3 or later.

For transparency: as for the patch itself, this was checked and the
tests were run (KVM guest in our lab) with the help of an AI coding
assistant (Claude Code).

Thanks,
Fr=C3=A9d=C3=A9ric
