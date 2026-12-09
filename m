Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789680;
	b=p/T8oyj5oCI+lpclMoQmvNLijax2sU2ipChnwZRMtFiAXP6J4md8J6RjcHK4JgkaxCNH
	 qTI6YU4FMw9ioATWe5CDkdBmwPWYvDisy49Ic/JLAFbnrN9EDgXM4NdW3ATZxRtY6TsKE
	 olP7zM+Iw5uVGboe8eq26owaAYd0n/Q11hpkPxguk4V15zEAP6mtONHxjXc7yCANizNyf
	 cxxewHEBkxNMH3o+J0eXd9YOZVASKGNx6AgyL0Y/Ciydwes6vMfQYw9lWF3uBCvyRZFMH
	 L16g+x7NUiLCRbx+Njpc8vYbeizsbkVByU1IrS6lnICxPLWk/+ofbcDEXkJuOTX1pKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
	b=BivGFUsfL0tFNnM04AbjBjJh9cYGYqULwdxe7biXCVoMz5iNNl23AieBUw6AGWCwxydz
	 jr7mIFuH0FqZVonvHDsUM6KrFEndlHOljx1P4KG55CAGLPZv4KwivFFJ708rw5RlGY1QZ
	 2LozzcTZQsnK5F2ldHTmFQQ/TRL9eeCTtcsmIydgPOmNz/RClOepWw0Ef4ukq15oh0fnr
	 mzOH4luJnpQvU1NPAIzydFAiNtsIHgdVEBrWBXPiC95BN5UDcdnR6qyf8B1K1K0bFdndd
	 f63xzmCa7JE6iyaKOXIDvt0Q0IR4YSC4SoEKMOe7g/EjMiGiXsx+dzWkgPrcAsITzDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrp1JGNa;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29B8606A32D
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 04:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrp1JGNa
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so425421b3a.3
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 20:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789679; x=1797394479; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
        b=xrp1JGNavQiA04uiglS7i1P6VyLEsdJ0+9z6mK1x71Sx9GPAbgaumuQfJ5YM8CnYQ2
         hO7W3KxEv4JMrtx9Hm+nhk8lRmMrfiSmOIzZOqy0YpjgmxDHyFKvmxiggexDJbYIYD5W
         2XyBFEvmrvYQFnC6u15tw/JiBLK48qppOI3a0UwbUs4XgCn9PZJqd40LGwE9Iz8Xsy9a
         FTGX7WcFq6H1sP8BwE0Y/p+X9unEmv+cvRJB40a9fJItdRl9Ir0thAX3zMCN2q859c5V
         Ym0CW/a5b78KvC1rlLfXKDB7zacy0xxSosN+1aOH4WuL/qk97+lXiWCHQSfykDtZWNbE
         GxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789679; x=1797394479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
        b=VIrfRm4Gw0sV09acQvdD/kMpoYTq7RiqkyTee+g4OEjmyMNLdLjV/fi45RhUyPPKM2
         rQmjy8DKLQWE7URwaLsAe2S9yrepVMzwVnUNaKQJO6ML3Awt7k41GsIIi9aon3SOvRCT
         oDV+KL30ObzWIGOUMx24bXxnFNwBtfTzHaIgkJbFNh9ikm91EyiOVvjwn7R2jz4kViBG
         vXKC0hLznJgsyEDs9FCNip1x14fDYXDFaHDMkqliFZZ10L70FiXmJwLPJguik+OS/Rtp
         6PyyRJLl6RLvs/XGMQqyZw9hKZpNROBb2IjbWEPB02GDOKuJY/yR+HMBA0/qsaxg+G5H
         fO6g==
X-Forwarded-Encrypted: i=1; AL+hErGNKxSeut/OQPVbwARRH3/OjLMFbiZzkz7Gm6tKPSYpeAdOI9fYWDKeNGnZqkrZNUlBlGxqFHiZPjlDSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2VyfnlR/+RTiuBt0qL/tjD5t6GyMM/xYJkGjipiwKCo3mf5Bk
	1v+NzJLlsl+ktSnxGiEDHY07Of5jAX87H2Ksw3CypQO6Fe1Y19UinSZANiAtC+ao
X-Gm-Gg: AZFdTZfoZLWL9sL8zUPXR9uhoUOceGydvG667FH2VbCRXNzYhJtn8TYLInJfVA/Lk30
	PvQKY+tbdhoE3W7olpiliqs13I2qlLl6md9FURqRtThequXUCj65Lo9tOl0BTrpWIgTNOGs3MSo
	yvErpy6biIbf5sLIGse6SF99E0LAl1+Iq3odSOYpiP5vAHIDc+s8afItFssQ/N3Z4sUR3v5ujrr
	PytKmnucv98egOPbmGJXNgAGIWAeEow2jQiwPvUNFbLUeevpAwnk6r1UaofQfVz5lUkU7qJp+cM
	ass6rJcNm4olrWE1favMcL/F9Anuxpef2phMATdqamF4Zkkz4anpnXIP6Zv0HQuMUBqa7zL2pET
	T0kLXz16+lYs3M5X5fLXblfgqJp5Vlq1eMJ4XsiX4Z08TkEq7sf3YbTpNu8N3EkqqY02P9/fQ5k
	rxn8p38CWBCGWj8+lvpaj4oYYz3XX07EQ2+QPCIIT89JYkj3N8FvUvI6cMD6s0saTUJzX8DvTom
	h9XGK/FnF6oadvR4SNEJcfFRSU1zFB96S8LxfZOyIokompLbYE1Icx4VQZRh9m3IZcJZfneh1gF
	ZJ4G8S2gtDTZLmx2uS3lNrBtZqSDodMoEvP6iJ+CmQM0coaY0IUkxbOPfTxQ/FZ8wkSUiw==
X-Received: by 2002:a05:6a00:21cb:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e4fe62a338mr2046858b3a.53.1796789678974;
        Tue, 08 Dec 2026 20:14:38 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbf8cf25sm807604b3a.33.2026.12.08.20.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:14:38 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Eric Hagberg <ehagberg@janestreet.com>
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	Jason Chu <jaschu@janestreet.com>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH RESEND 0/3] md/raid10: fix old data left by skipped and interrupted sync
Date: Wed,  9 Dec 2026 12:14:00 +0800
Message-ID: <20261209041400.1839664-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174621.3475573-1-ehagberg@janestreet.com>
References: <20261130193139.1401044-1-ehagberg@janestreet.com> <20261204174621.3475573-1-ehagberg@janestreet.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

You asked for a check, so here is an independent run, including ARM32.
I ran your script unchanged on v7.4-rc6 without and with the three
patches, in QEMU (TCG, 2 CPUs) on x86_64 (q35) and on ARM32
(ast2600-evb, Cortex-A7), with mdadm 4.2 and a busybox userspace, loop
devices on tmpfs.

                          x86_64          ARM32
                          base   +1,2,3   base   +1,2,3
  far-recovery            PASS   PASS     PASS   PASS
  recovery-small-chunk    FAIL   PASS     FAIL   PASS
  recovery-abort-far      FAIL   PASS     FAIL   PASS
  recovery-abort-offset   FAIL   PASS     FAIL   PASS
  resync-abort            FAIL   PASS     -      -

The verdicts match your v7.4-rc5 column, and the failure counts on base
are the same on both architectures (small-chunk 8/8, abort-far 2/2,
abort-offset 1/6, as the script prints them: stale regions or copies
found / checked). resync-abort was not run on ARM32 (no dmsetup in
that initramfs). One run per cell, no KASAN or lockdep.

On your first question, one data point for raid1: I added a raid1
version of recovery-abort-far (two members, 256 KiB bitmap chunks,
64 KiB written at the start and at the end of chunk 0 while one member
was removed, then the member re-added; recovery paused at sync_max=256
sectors, mid-chunk, frozen there as in your test, and restarted; the
kernel logged "md: md127: recover interrupted." and later "recover
done."). It passes on base and with the series on both architectures,
one run each. A control run on base (x86_64 and ARM32, once each) that
is frozen at the pause and not restarted finds the end-of-chunk block
still old on the re-added member, so the test does see stale copies;
after the restart it is current. This is one scenario only, and I did
not test raid5. I can send the test if it is useful.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU; resync-abort not run on ARM32

-- 
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
