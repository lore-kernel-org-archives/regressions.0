Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399337;
	b=4IoZs4qQfYsp9suqlMPszxp4FFzSf8dkzaGD4/SYy7jbHUZ0UVGPkR0QIqPvhxe24Yvm
	 8S4cCnVhNJAZ+erTL2ZENo8Yiyo5Qx9ixsQI6XrvDfYdWZFIktwzpdAJrqInbPRSLOZ0p
	 WIXDYeq1IhTdy0QAIrWY4XylKWHFRv2oFlD0w4OdY+S/gZt7/XG6sWqTewQZXve9yTMOA
	 0DcgsH6V75yJtqfYv2gtwRT67AXdf72mJ6Vp4O3iiy1Ffp7MPGoIF36i+nt6MAsgzJR1p
	 lPKXuUGKyKO8AA4/t27J2a0l5nzceYwp8n1bqKbmUUz02OMXStuKc0KUjOFdmlBVUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To;
	bh=RA0oSRcDnQ14VZFRaEqrxK07m179cEdHjh3q5933pWc=;
	b=btJUoc6fBmr+ilptvXptNAvl9oBjEM4weaZcKGBnZe+ipZrv7vOfAtTX7KI0iGpI/8CS
	 4rnPPS8V1slwnJhqCnxt1gaZRezYtmImZ/pqGJQS9678hYkGpiMLuvInBI5hPntbat7fH
	 4XMZPpEZkE6IHy2WGOu8Az/EuaTe6p4slMTJvI8Pz8bp6mG/Zf654P1F8r44lJlA37Iwx
	 FQ4goRKrw3yC2mqw4jz5n5d1ej/ktq4Kf3FzCdUWowfzUH7rD40l24cbWzQAwZOTu9GwK
	 1cVSha6z6JN2EJMbCgFkM+YwyeyAh/jyxNl5qVrywKW6blKPflCCBZxMyB+lR5k5OEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+ZlR9Ss;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB41B606A31D
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 05:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB41B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+ZlR9Ss
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db23484485so453310137.0
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 21:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797399336; x=1798004136; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RA0oSRcDnQ14VZFRaEqrxK07m179cEdHjh3q5933pWc=;
        b=T+ZlR9Ssty65n8NfLimYGDJuRTZCpXnHYNsh3IQF3vJ2z+j4LZVNrQZ9D/lTxr3++e
         QXxOx3BDblkEdW1N7UoNAmmGi/2ndsrihqQVIdi7WoHa1EVRFW+v+0E4Vh91HytfwrcY
         ta9aByYlxhpTNxNhhYoHXKpZiKjVTjbzCJ9xif99O2fgPHjD3xfGkFsd+QhrKsc1xL2T
         kd0iUEEyPybnMMaWrjxgvQdJX9gEXFyCi25W7o50ArJFR3C3gqVaK1iNz99yk4tzRlGQ
         cN1WymVCr6xh4IFfP1P9UbbHMN4xsTZE4iLt9f4r1b6vdDZx24lvXHDa3bx/jwdL51z0
         +/1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399336; x=1798004136;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RA0oSRcDnQ14VZFRaEqrxK07m179cEdHjh3q5933pWc=;
        b=2rPiSwoN2mCBp79+OHNPQn2nrJuOfJb+OjXl3EHz3RF+nfNCIeMvxSk/GrqyrJ5Yjw
         4eeko5doCM2dL3sHutyk2+s23igWmVT+XR2XKKn/4CIPb1TXXraBhajBOl0I6gG3s1nZ
         afbguXMFNJPsbO/Xkzx4l+0r1Sh04Hc8eYbiHe75ItR/CRSd2OffoSptTQyrYt2NA5KV
         WiwJySjR6oxs8sOFkpzWOPO7We59cShASx8jAAXWlaQTMUFSBq1pMyrbE7wm8twOqlnl
         b8v/Nswc5JagKSgmAwNhTVMVFIVZgToGcKUmOaSTIWqM/Vk4DsLa0IbCwRqRCt8794KX
         kaow==
X-Gm-Message-State: AB4q+uEK/wccoXE8f/8vpnsEAZVUdhW5r3E/nXpZDKFMxZQRsZoAX0S1
	bNlSS3JLS+DwGsAMpene5FQOVM8SBnbiCYj1Ubr8MxDPa/HSQWthR8SO
X-Gm-Gg: AZFdTZc+bCU+f88CMILEDfpvPkT0jRw+ELCLD6Dc+1Ryf/463NL3Jkljiu/Hm5P6HIy
	GH8rrm/l00rHsLy4bJ+Zp/JcTf0orBJqMVlTHVQEht+goAcfpq/tIV7VtTAl9AWum5Au6u15JRQ
	7wMwtqnrclHWjgkvMj7xs7LdU6xfmP2UPZThPFJLWB44trQawaKpOH0smayoPTUVbAA7WkJ0wqw
	x/BGdBZPSXAsLGo82GeHd0BZ4dhOtEf6zh3qigT8zqasodbMUzWEG3a55/cn2vkRVV74BdxpYm2
	COpuCc1Plc6qV0KbzjKwRwOvEYlVz5+QWsTyPKtjuCHfoRUunLmIVMoh3FL/674NpeHfs/HythJ
	TlKJjOsQ0rxbcYrA30HVMurPYfXS35BxCWKUIRTxuRCJSuW9eLNFCuFQIdkhm+gzs7YhsBkqgsf
	oRuUD4cWw5ejuLAlEieeja4uZtKvAeRSNAyV/thUiWi093TVkFpEY7Zm0wTFkNJMj5UM3OAE6IN
	xgr5x8TESFEHaWGfJwwEGp//WSEkHDC6VUvNl0EVffYbXfXo3Fs9ruYFHlZXF7jaXiaNb+Py9je
	EDjFfI3qc4sqIHdiUcfE+EcGzjMLHtGu/tetvkEuM44vpL8qG6+9M4IrT1ivlXaC3nTEczsEcpn
	eZPhuk5/LX2BhK96eBE0UY1hHQOzwaALvCawVeaiAP7RIQDQwb53ute4=
X-Received: by 2002:a05:6102:1608:b0:7db:2005:4c24 with SMTP id ada2fe7eead31-7dbd03a6f7amr865087137.34.1797399335496;
        Tue, 15 Dec 2026 21:35:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc052e37dsm1300488137.1.2026.12.15.21.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:35:34 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 21:35:31 -0800
Message-Id: <DNLWVXX32S8R.3V1QLH6G5KANC@gmail.com>
Subject: Re: [REGRESSION] bpf: SCEV loop widening rejects packet access
 through pkt_ptr + loop counter
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Eduard Zingerman" <eddyz87@gmail.com>,
 =?utf-8?q?Aur=C3=A9lien_Deroide?= <aurelien.deroide@exoscale.ch>,
 <bpf@vger.kernel.org>, "Alexei Starovoitov" <ast@kernel.org>
Cc: <regressions@lists.linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
 <776c17ab04c306fa22115c825b280b571da9820e.camel@gmail.com>
In-Reply-To: <776c17ab04c306fa22115c825b280b571da9820e.camel@gmail.com>

On Mon Dec 14, 2026 at 9:47 AM PST, Eduard Zingerman wrote:
> On Mon, 2026-12-14 at 11:00 +0100, Aur=C3=A9lien Deroide wrote:
>> Hi,
>>=20
>> Since v7.4-rc1 the verifier rejects XDP programs that v7.3 accepts. This
>> happens when a loop adds its counter to a packet pointer that was
>> checked against data_end before the loop. This is the shape of the
>> memcpy()/memset()/memmove() loops that aya-ebpf provides for Rust BPF
>> programs, so copies within a packet using these fail to load:
>>=20
>>   invalid access to packet, off=3D70 size=3D1, R4(id=3D1,off=3D70,r=3D0)
>>   R4 min value is outside of the allowed memory range
>>=20
>> We hit this in CI, where we load an XDP program written in Rust with
>> aya, as root, on upstream kernels. The program loads on v7.3, and
>> is rejected from v7.4-rc1 to v7.4-rc6. The program also loads correctly
>> on bpf-next.
>>=20
>> Minimal reproducer
>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>=20
>> This is the loop of aya-ebpf's memcpy(), 'for i in 0..n { *dest.add(i)
>> =3D *src.add(i) }', for a 6-byte copy from pkt+70 to pkt+0:
>>=20
>>   0: r2 =3D *(u32 *)(r1 + 0)       ; xdp->data
>>   1: r3 =3D *(u32 *)(r1 + 4)       ; xdp->data_end
>>   2: r4 =3D r2
>>   3: r4 +=3D 76
>>   4: if r4 > r3 goto 16          ; 76 bytes are in the packet
>>   5: r1 =3D r2                     ; dst =3D pkt + 0
>>   6: r2 +=3D 70                    ; src =3D pkt + 70
>>   7: r3 =3D 0                      ; i =3D 0
>>   8: r4 =3D r2                     ; loop head
>>   9: r4 +=3D r3                    ; src + i
>>  10: r5 =3D *(u8 *)(r4 + 0)        ; reads pkt[70..75]
>>  11: r4 =3D r1
>>  12: r4 +=3D r3                    ; dst + i
>>  13: *(u8 *)(r4 + 0) =3D r5        ; writes pkt[0..5]
>>  14: r3 +=3D 1
>>  15: if r3 < 6 goto 8
>>  16: r0 =3D 0
>>  17: exit
>>=20
>> Every access is within the 76 bytes checked at insn 4. The same
>> program is below as a selftest for verifier_scev.c.
>>=20
>> As a control program, the same 6-byte copy written with incrementing
>> pointers instead of a counter added to them still loads on v7.4-rc6.
>> Insns 0-7 are the same as above, except that insn 4 jumps to the end of
>> this shorter program:
>>=20
>>   8: r5 =3D *(u8 *)(r2 + 0)        ; loop head
>>   9: *(u8 *)(r1 + 0) =3D r5
>>  10: r2 +=3D 1                     ; src++
>>  11: r1 +=3D 1                     ; dst++
>>  12: r3 +=3D 1
>>  13: if r3 < 6 goto 8
>>=20
>> This loop is widened too, but the widened registers are the packet
>> pointers themselves, and they keep their range. With log_level 2:
>>=20
>>   loop header at 8, widening r2 to 70..75 step 1
>>   8: ... R2=3Dpkt(id=3D2,r=3D76,smin=3Dumin=3Dsmin32=3Dumin32=3D70,smax=
=3Dumax=3Dsmax32=3Dumax32=3D75,...)
>>=20
>> r2 has the same offsets 70..75 as r4 at insn 10 of the reproducer, with
>> r=3D76 instead of r=3D0. What breaks is a widened scalar added to a pack=
et
>> pointer that does not change in the loop.
>
> Bacporting [1] to the `bpf` branch helps.
> Alexei, how would you like to handle this?

We wait until bpf-next merged and then people who care about
old kernel do backports themselves.
