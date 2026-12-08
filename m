Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703990;
	b=q95IHCKyAqkudAGxgfQFSOTvAEVJbe7NkppvJT38ig9GFrCbwjoFaHLgJ0vLXsr/h7ws
	 yKTnALJNiF84DDvLx2BMB6l88TYT25mJxV5vQcpEMZ2TyrBsXbjKEM9YXpY3gwUy6dYu+
	 tQ4svUKqnHpO0CcOS5jcFsvMIOTTzZsJdlaujY10tckPKXtVijFKqnunhvjtvUDMhM7Uy
	 Fsb4JGa91nDPq3ks8VuV5aRrlKOTqHGoQwBSHt0g61l5YlPr3g2RaGz/w0JbklBG8Lixh
	 j1GATemUjNVjrEsnVdro09cwq2k9vOFl2xDb3hWSfH0sDIh9NCw4VQ2By2OeFrjrODA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
	b=ccRWDvkD/YLQoQcTK5lpgUDiIHGXMzz1V/6rQ1ctv2FBKp8yz2k9Jv/pmzKHYh5oYNc6
	 qen1Ip14tjpMFwJOBxphQSK+pPOGzkcGb0QC2IivuF+DJOxV55i1Y2EiKF0UNlZkzKbAY
	 1bXDfvuxE0Qx9t3d57zVAtbMrQMLRzRWv2Sin/BsMEgGs9hzBMhhvFfigEAUKTcAmTCqM
	 eyTXOtTDi/Xd8E60Y+vblGXszqNIuD5FMpcE7a6Bus5bNO73ueCr1NqwCbrebeCK0sEWf
	 dVJ9msZ8D+f1SjJjM5ABtWXrke1XQs+Kf5uLkBJpWorFhJ77exjbSZ8HRo7gCNY2Sow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUnSQihw;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46F7606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 04:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUnSQihw
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0d23553b1so5718105ad.2
        for <regressions@lists.linux.dev>; Mon, 07 Dec 2026 20:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703989; x=1797308789; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=QUnSQihwG2fH5aBmCm21+xiUE8HoJJcAt9h/FX+4TR1tJoVjcsZUEMoPthOB78A+o9
         cKi0BuEvAOryY2KNvHVe61ORJFeTsuraKFNMTULMAnrRvRavOUMfgkWUzcoYXqglv5fs
         kaNXlvcGK9RL+ndPLQR2oSYrMHA8Tat8n1NNKhvDyjWAjqRrLK+ZHIlHXzbgragAzjPU
         OQFxTl1UAv6rKo8l7PUBxpoOAPJhaLpmnEvZVzFuhjfXpNQM1Z06wT5cqravlJapIg+N
         gylbHP7+hN1IDtuhos3QZJUtvplUI0p07IRf7HeKl1wjzB9vDw2RK9QhafCGUKBVX2Iy
         ++NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703989; x=1797308789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=DwAhnHKsNJ20TRSwKih0PaRFEpTnHqzrm0mt9j28gOLmZH36wzzNU9H8+nvezbPGQK
         zm66q3CfY8QfYW7OOD4esv2kL3H//rpdkcRBAK46f05SM4gOrPs8pgGJ5csfb+GqQiVA
         LwVDtbyDUNXktSVck0i70LufgRM37zQeU0kTeOXk2S9UTyy42OB11877V3FhIXmYXcHp
         HDt0OTftYOQfrTAi+/cpqDKxlrq3q2HRK9Wiiazqh4ytFaP83OpL4Raeot7QsDODWTJk
         diLr4p2q9mpnug7Za7tkpHt36aPo18NxhC4QILaSyL2hTIK/zkvzkXG64p/QeWneaM2w
         oaIQ==
X-Forwarded-Encrypted: i=1; AL+hErH8nPFnGKKeJbQGl2Pt7ltATFwxeQ6gwk0PnVDcN6cigBIRIGj5oZ6A0ylSC73EfF+XkvMZ/m7Rqq6gwQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCyM6v6iNTF1RyZMvzDAUgT9A2zsuE/GRPMEai/R/JR2nZ61fS
	ACZUr/T9JA0QKXwMEBrW5MUcUkVgzHujl8MVEkJ0qu82fW18BUMbUqg/
X-Gm-Gg: AZFdTZfjIwI8AUQbqXdb/TjsBKkU3YXD6wOtaybV5oumLCnVtyNn95pxd+QNSQOzrR0
	vqJjAKHDw1TDM8MCuI835vuRD3NcJ6oXJ4x8k9+hW0zL3+mZwPFC7E4Pze2ATsWhIZmA1V4FlD7
	TwpYyfqpj0qN9Ebxe++zBZOuCwI8hIQrP0Xl/uEO4Td/gpCIUbn1uCa/FoRIlj9eNwLsKrmc/tX
	+U4rnkZteZ04zDSmU04dEQlsAzakzHBvGciHk8BOXvaHB3KwXcbvMyliFYf/NV/Xj9K/4pBMyZF
	KmLxFSgU8xg2R8d2gMv4wE0IwyiuZ3enxnEIwegpe6fgQePg8UukIBLLbj4kkF8dtYDIkpP4j8q
	Q2BxzCBEkdyISNjy3W/J5ALowU11copDvzD9DMzqbpdJSG3ueFuwYxv0BsAVQyfYcS6LWnssDoH
	6B73Fc7vXM2gTsBlv3KhyC4nmg8FvnKeyKeiXp+9yFtZkBZsTVWGK6MxvK/ZvDSTB3l6nxFg6sy
	75lOHOk0Xzs7K8c7kRP2CcTRvHFv8nh9r5YIdcAYMDfIy6KYbKO/0f3m8j/+IlZ+60QXBfVLp75
	xuXx//KkKpQvZv7VuMlQYKmhLGNtDjbjTO120kFGX1G1WRb4Hg==
X-Received: by 2002:a17:903:1b06:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f1e8457076mr157082775ad.4.1796703988994;
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm59883535ad.11.2026.12.07.20.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Tue,  8 Dec 2026 04:26:24 +0000
Message-ID: <20261208042624.439-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
References: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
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

Hello Thorsten,

This is not a regression introduced during 6.6.y, so a bisect inside
that branch would not find an introducing commit. The same reproducer
also crashes 6.1.193, 5.15.226, and 5.10.275. I agree the 5.x branches
are EOL.

The faulting source is already in the v6.6 tag. block/blk-mq.c calls
req->q->integrity.profile->complete_fn() for a successful REQ_INTEGRITY
read and does not test the profile pointer. drivers/md/dm-crypt.c
sets on_disk_tag_size from integrity:<bytes>:none and
dm_crypt_integrity_io_alloc() calls bio_integrity_alloc() whenever that
field is non-zero. crypt_integrity_ctr(), which requires an underlying
integrity profile, runs only for AEAD or an integrity IV, so "none" on
a loop device never takes it. Loop does not register a profile.

What makes 6.12 and later not crash is mainline, not a 6.6 stable
commit:

6a6c56130aaa ("dm-crypt: support for per-sector NVMe metadata", v6.11)
attaches the integrity payload only when tuple_size is non-zero.
integrity:N:none stores the size in used_tag_size and leaves tuple_size
at 0 unless crypt_integrity_ctr() copies it from an underlying profile.
A loop queue has none, so the read is no longer tagged REQ_INTEGRITY.

e9f5f44ad372 ("block: remove the blk_integrity_profile structure",
v6.11) removes the complete_fn pointer this oops dereferences.

6.6 and 6.1 still have the original NULL dereference. I did not bisect
6.6.y because that call and the integrity:none path are present at v6.6.

Thanks,
Yu Junzhe
