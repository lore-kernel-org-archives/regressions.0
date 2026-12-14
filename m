Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270450;
	b=ZCC27LiX+KAG3VvmStHi4VS+K+DaIEuizB3f+xLdCAc6jlXalk+cC/qZjFyM9XsLiMVQ
	 X3UTZgbR8CcDI5EuVWAcaDa15meL/qadKg7JTEDbL8IG/iGQFh3Xc3gfHl16RmC6APtDS
	 tR9DOfaI87wgyTnthzKztZ8KMpqqSMZ8eG7zPSVAwn6j8y65LGz2ZYMLXq715Cz0MK/dP
	 EroR5clg0St//efinY0Nj3iY7r/YuVu+e640PmQsy7Z/IEueHmnfNkLp2CPoTYEhNAcQ3
	 b7zJaLeYKLOtU+UWPYdkzqjVQVJhusbuWYkgEhMTrVell6mTl4z3WBs1tf27KmHADWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=RG8Poyuqkkltsr0CQMg0N51ar50L586tW+MU2UXQO9s=;
	b=4lvxxrzQO+IPt2bWMSDoS+b6BUUGjWBk2DkdaQdBezzk+po68uCo2TvQyfglpjcNpdbH
	 Xi/MhgZO9gI5HmnIWBPMnRbpD2AgJdEMA9NQamELHGt7uYdLyg9SIoPp093bubUGvr8vS
	 jCYfVDL6XgOSAWzXIAhL0eLf8DKnXZi7DWJQ6YqHUlIVYIkvao5E/vfMN/UenQotDb7mw
	 IaHrReFfhojfMqkSxH6zR4TyWqo8cRPxvfusa14I01zXhhkbptxZOEPdwK+vChPoc+4P4
	 tEFFUUfR4Z0oVA22nz58ul4S1GKDDtLtMBm8XFMKNrny1wmsKrXWMRKFQeoNN7FCDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXCUNTpi;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FCF606A31F
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 17:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXCUNTpi
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f066274caeso23487635ad.2
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 09:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270450; x=1797875250; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RG8Poyuqkkltsr0CQMg0N51ar50L586tW+MU2UXQO9s=;
        b=FXCUNTpiBsInJqGsl/Bxt1zMuSEoS693y9XBIPLYu6eMHoWYsmN9zuEaUZqJTvjZSp
         Jy04aVRvm9S2qSsXEbrg749eo1JisNTbMjpKOAI2Zt011zWkAEQKt50ObId/NPjncjBX
         fFVbD3zFnWpsxJNvLOvJkjXwcOMLj78Op3Dp2WnMFFwx09Cx9OUJcMV0PNm4af2jR1Vj
         pwtKd01QggmK5BDMFz6iLU6JJLILr0cSyG1m8wOpRk/4vGnb/VrzS5L8wPin4S5kqRQU
         wEw84QSnHMqiJxlgPbwyoiWlSGw0N4GcHO3ysamDp/rAGSwLqGrEbydKHMP7LwIqTE0E
         lkJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270450; x=1797875250;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RG8Poyuqkkltsr0CQMg0N51ar50L586tW+MU2UXQO9s=;
        b=rYqmoY11X7gZf8UPK2JxTONN3Ct7rHInrUElnuVLzgns9M2htAAhKdytsaHC1FNuHg
         N0FvE9Xuwfx0xVep1rz7c4IsTfZ2bxm/t9BXLXd9vCuXMR73dL8t/eATAER4d9LZM8YW
         SH8AdaQQw3vnzhhiTSruDVSxm+8L1Ml6V1eBPJn+OkbEIPaIOyJa81Kwvf85UCFSKFW1
         /WSbQwB4ufZu7YWU3t6RpUUqAo3nQU/jG+UR/FdW5jeOilVjuhHeaxR3/cGrTDsswKvC
         oh1xPNXvKg7mInv3YFJG7QoSFcE0+P1ttizKvRB5X4nxHwHcxMPPs9ub23plV5pmc04s
         Vg3Q==
X-Gm-Message-State: APuU4Z9JTNqdeaXzUUicUtEHQ2U8uJat91nF8w+QcGQYf3Bf5ywK3Mpg
	IYgCT3iBRe7q7BCQagTuayA1qPdtcFp+nhJvuIW2aazK5pgdUcSsIzng
X-Gm-Gg: AZFdTZeyQLuF2foRj60Sgsd6Qh8vTcW/Lb4Zz6kk7eMgrwxJiWw1/4tQMAH0FWp6UyX
	kLPtfGc+o2ZEStYG/em0tR9rnSGik6UH32EI9Jc5OpcqvrP3HLT6dLPS5fV+l+W0pyPW/ZUP3J+
	/JWrErII//39zEHUXWB+Qckf7p2G0mkIyJuwtA0uME8xFtJ4cLSS2Y6//C0Sm+AcUEJplHlJRIq
	nxB8tJyN2rX2ZPuL8USI2BCLTPOOvJFQA3PyfYkrDRxXN1IcHe3GkyouE7hqBK/x7h+48KTDKZO
	Bziuf5ZVyyzB8OuIXOocHpPDH3xYrRaVzJdQ7JCtNVUnLiEwYv8V96hjQbhQjZdc6xFJfG3mJwT
	VdeBYROan2nTKFA75ncdf7cOAmzrC4KJNCS+55cJBrp1j7TxbG8V8gMBcfbF2tODsFosL8288DY
	YObmGl0Fu4wm/ejnoAxmNGM7DAei1UfQ2s8toj01K8j7WK26TRA5mQMW1IyEYZh57d5FaLR9D8m
	+n21nvQ4sC3GJEOJbqILPmbW1dnKa7ETMYYdC3xZq2lCKyl4jabpd6JG6oTMizUZhxS/xFuNhsQ
	Ev9SaD2opP8+iuyHGr/5VLnoULsm3WWxcEmI3DiF9GL5kNlt4TPUcTD8dw==
X-Received: by 2002:a17:902:fd8f:b0:2e6:1828:59fa with SMTP id d9443c01a7336-2f4a92b13b3mr59652515ad.18.1797270449669;
        Mon, 14 Dec 2026 09:47:29 -0800 (PST)
Received: from [192.168.0.226] ([38.34.87.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm50059745ad.64.2026.12.14.09.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:47:29 -0800 (PST)
Message-ID: <776c17ab04c306fa22115c825b280b571da9820e.camel@gmail.com>
Subject: Re: [REGRESSION] bpf: SCEV loop widening rejects packet access
 through pkt_ptr + loop counter
From: Eduard Zingerman <eddyz87@gmail.com>
To: =?ISO-8859-1?Q?Aur=E9lien?= Deroide <aurelien.deroide@exoscale.ch>, 
	bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>
Cc: regressions@lists.linux.dev, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>
Date: Mon, 14 Dec 2026 10:47:27 -0700
In-Reply-To: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
References: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 11:00 +0100, Aur=C3=A9lien Deroide wrote:
> Hi,
>=20
> Since v7.4-rc1 the verifier rejects XDP programs that v7.3 accepts. This
> happens when a loop adds its counter to a packet pointer that was
> checked against data_end before the loop. This is the shape of the
> memcpy()/memset()/memmove() loops that aya-ebpf provides for Rust BPF
> programs, so copies within a packet using these fail to load:
>=20
>   invalid access to packet, off=3D70 size=3D1, R4(id=3D1,off=3D70,r=3D0)
>   R4 min value is outside of the allowed memory range
>=20
> We hit this in CI, where we load an XDP program written in Rust with
> aya, as root, on upstream kernels. The program loads on v7.3, and
> is rejected from v7.4-rc1 to v7.4-rc6. The program also loads correctly
> on bpf-next.
>=20
> Minimal reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> This is the loop of aya-ebpf's memcpy(), 'for i in 0..n { *dest.add(i)
> =3D *src.add(i) }', for a 6-byte copy from pkt+70 to pkt+0:
>=20
>   0: r2 =3D *(u32 *)(r1 + 0)       ; xdp->data
>   1: r3 =3D *(u32 *)(r1 + 4)       ; xdp->data_end
>   2: r4 =3D r2
>   3: r4 +=3D 76
>   4: if r4 > r3 goto 16          ; 76 bytes are in the packet
>   5: r1 =3D r2                     ; dst =3D pkt + 0
>   6: r2 +=3D 70                    ; src =3D pkt + 70
>   7: r3 =3D 0                      ; i =3D 0
>   8: r4 =3D r2                     ; loop head
>   9: r4 +=3D r3                    ; src + i
>  10: r5 =3D *(u8 *)(r4 + 0)        ; reads pkt[70..75]
>  11: r4 =3D r1
>  12: r4 +=3D r3                    ; dst + i
>  13: *(u8 *)(r4 + 0) =3D r5        ; writes pkt[0..5]
>  14: r3 +=3D 1
>  15: if r3 < 6 goto 8
>  16: r0 =3D 0
>  17: exit
>=20
> Every access is within the 76 bytes checked at insn 4. The same
> program is below as a selftest for verifier_scev.c.
>=20
> As a control program, the same 6-byte copy written with incrementing
> pointers instead of a counter added to them still loads on v7.4-rc6.
> Insns 0-7 are the same as above, except that insn 4 jumps to the end of
> this shorter program:
>=20
>   8: r5 =3D *(u8 *)(r2 + 0)        ; loop head
>   9: *(u8 *)(r1 + 0) =3D r5
>  10: r2 +=3D 1                     ; src++
>  11: r1 +=3D 1                     ; dst++
>  12: r3 +=3D 1
>  13: if r3 < 6 goto 8
>=20
> This loop is widened too, but the widened registers are the packet
> pointers themselves, and they keep their range. With log_level 2:
>=20
>   loop header at 8, widening r2 to 70..75 step 1
>   8: ... R2=3Dpkt(id=3D2,r=3D76,smin=3Dumin=3Dsmin32=3Dumin32=3D70,smax=
=3Dumax=3Dsmax32=3Dumax32=3D75,...)
>=20
> r2 has the same offsets 70..75 as r4 at insn 10 of the reproducer, with
> r=3D76 instead of r=3D0. What breaks is a widened scalar added to a packe=
t
> pointer that does not change in the loop.

Bacporting [1] to the `bpf` branch helps.
Alexei, how would you like to handle this?

[1] 45d59681f3cc ("bpf: Keep the range of a packet pointer when a number >=
=3D 0 is added")
    https://patch.msgid.link/20261103234104.208239-2-alexei.starovoitov@gma=
il.com
