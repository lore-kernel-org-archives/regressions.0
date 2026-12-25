Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235362;
	b=V025u3pxR0mnlGD77ZgozcKLus5buMiLyiewR3dhb/6xT8NSsKR3vT0dAsw5IVCNkk/q
	 NxBLRPp+u73oWNklzAd/RpqYEIq3a9ncQfeO8/bfPfg6qSXUNyTCaY+Dp9pIId5SpoXrF
	 CvQXh6wJibrLvAsixmKWELaO/6Cwkr+cGFlJE5HAEQi2bHNAvJMFtIbvLg9KOJ8TgG/vH
	 AOOkBw0ih2McrJmhUEiOrakKIGTNXH6GD7WDt2m26diEacEzgWyPsVzWe5Djd2h1rqyqz
	 uP9Py36j2Tz0mAKTEO/w6fdOkI4aD8W+3TlC2bTps7C1kVmhealxX3jKZJCw6cCZOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wiXdfZ6XTcyCGnCXdSHFszW/07xzpyfFA3YXibVTYVI=;
	b=4ffT8iK5BPScg1aAxrYZ3ipRoID4Q3zjdNO8Jya51LlvE0i47hW3FIzwfp6AVO9/6C3Y
	 vaVHGF6nlu6SAVWqhe8lStXZmTRnZePeaRr3YDgSW8al2QxJu8FjjYuS323gHOfnz0hyo
	 nFDeKACgurHhkPM+FcrJyzcQI+hhG3dinpuPmQ9Tf/PrV5KS9QLCJEEQpFVvE5ehI2J/c
	 HeCysUZwQA728orFevyDGRRwtokzrM88c6+GTgrMumxaAIcZPktf73jcERDRGZOqdHuEl
	 jq45ONmhSTcepDAHl99CYYOt6pynfe+Xx74ErsglkCf/3NQAW+2peBm9n/9Qanb/Sow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXFbabR3;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB211606A320
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 21:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB211606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXFbabR3
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f2384e6587so1454024b3a.1
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 13:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235361; x=1798840161; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wiXdfZ6XTcyCGnCXdSHFszW/07xzpyfFA3YXibVTYVI=;
        b=TXFbabR3iWfsuHjisBdwAqiYXLhHjH64rXzqJR7qOqo5UodlRWV84cahl2CjarzBDr
         0+d1pFDxDiEYRrJVcvWg8JjnwodYb9QTc4js0sxwfGpNB6Zw5oIwgA3Ji8/fVkl3bNAO
         cIOAwcNbOGjFVq0FK7taajoDcmWE2IJIhX0IXpaNMQllyWAbZtcnhBPeVSyguhkHVoYs
         0qmPU3n5PRBU/3N4s2zwPSbMyRuIHBaCBeR+ZBznV1mBRn778Aqeb85snaZVdypuf8b4
         iaDdicEe9cXeOAGf08+InGAx1HgpQ1R1nLMqW0OZRY2W77N8ZqU6H4I+ECjxhmML/ND/
         G0gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235361; x=1798840161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wiXdfZ6XTcyCGnCXdSHFszW/07xzpyfFA3YXibVTYVI=;
        b=p4bGOXMtsBYuKVcrRf88Tfk+9+2qh0up5ZmQhqH09MKd8I8LVmvpFb7g/rhHydNpug
         QbIJRYy1RZfVsY6KaGHg8EbxfQ6T5ua+dW+hCs0L8goBL81F1f/JlPxvw2tuOcPJHauG
         QoM4Lqb02kcozlT1+Uq+ZvrzlHXwpS/L4mIa7XEjYirCmUmIf36h0jKgLyVTlgQ6vlph
         gUH2XG3Mdf4wLtmS5z7hENZ8qxJi8yPSIrJ/vlVM0E0z5sjy1tYGjr+k+NTU85AkAz/Y
         zYrRmMpESJ0d1ypH1xOQmfHw6tSjabW2w7BIWjA+WQNso1WvAspgiCJWK2d/ZnllPHHt
         gnDw==
X-Forwarded-Encrypted: i=1; AL+hErFYZ57xzw6fVJSO0SSfgPLPpQZXfAkSPgt9gbPOi+QgU1bExi9txs9uyN49uhYPfZpIlHPD0G+up47cpg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHWHUxOHCXmfLKhaTBYlSvkz9V+xLacpkhSbEtAF/H4PmAkmkr3
	h0/VQFM9/aV7VaNt1jtLS7rUwMIMNkCQtGI5cM7Bu3eG9KSmQGFHnq2r
X-Gm-Gg: AZFdTZcPnfSFFyM2UT8xK7TuRCVnpcoSCnXgPByrcbxUxWPLMO8DxywfHc1sLlxC+9X
	Ye0gy0BENDYZaVWCCyq0udpRKcFooPjBEcz4deWay1di9tpRSMQ0w2rOVsofDqJvaKSohHURaSv
	AOOPfm0CRRQkI/lc5AwlhnhiEZnj5mIjeUtKn6+FdLe8999cb9VE1q4bmeBlSgvEwAT4PEZsBDt
	LSsF5NeKveVQxWDmZYUUFfEIyerwWkCdncjd5ciQOTU5URQmSJhqcykCA+DSDo1ixtzDazuSb36
	k77iUj31XnhG8DTRQToyBsJd3MjFSjNdyeCyckSdPdztTw8MPkIyb0gv9JmLaS19xfGKdlWuINe
	crnt6uMbukBJLcnS9IZGz6uQieclDP7WuoOcuzVRy9lbOFVqwAjMPb8VHyJljHS85TnakcBi6lT
	yoQmphNSI2BMG9HR/zkga4epOW7bQT3g+Oqpsl0LOlCMadsIMxbkAc60yV+W6O4IPWDXBKr36Tt
	2X5nZiw+Yhv2kjB+GebIJsZU+w+ND37YTRQzGpg4z9DKe7FMfJPGkcPYZJJ5UnBF0qyb38zzQqa
	PLess7iP+qOUIlBFtv4Ck+DZeNR3JB925Ka77bpE5dD4Yed19/05NwpI4FJ9fX0IxTxsnTtrM34
	rWyAPK9bE1lZi7mVjwJgJYuPKhcmx2g/SOR1Fwv9gC4+VRwqwLiQsu3CvPA==
X-Received: by 2002:a05:6a00:999:b0:8e1:2adb:635e with SMTP id d2e1a72fcca58-8f274e281dbmr10921984b3a.47.1798235361105;
        Fri, 25 Dec 2026 13:49:21 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm15680415b3a.45.2026.12.25.13.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:20 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: eddyz87@gmail.com,
	ast@kernel.org,
	andrii@kernel.org,
	daniel@iogearbox.net,
	regressions@lists.linux.dev
Subject: [REGRESSION] bpf: map value access with negative constant offset rejected since 7.1
Date: Fri, 25 Dec 2026 13:48:50 -0800
Message-ID: <20261225214850.419544-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

I found a BPF verifier regression introduced by commit 022ac0750883
("bpf: use reg->var_off instead of reg->off for pointers"), which first
appeared in Linux 7.1.

The verifier rejects the following memory access, where r7 initially
points to the beginning of a map value:

  r7 += -8;
  *(u64 *)(r7 + 8) = r1;

The actual memory access is at offset 0 and is therefore within the
bounds of the map value.
The verifier reports: "R7 unbounded memory access, make sure to bounds
check any such access".

Reproducer (XDP; map "scratch": array, 1 entry, value u64[100]):

   0: r1 = 0
   1: *(u32 *)(r10 - 4) = r1
   2: r2 = r10
   3: r2 += -4
   4: r1 = scratch ll
   6: call bpf_map_lookup_elem
   7: if r0 == 0x0 goto pc+4
   8: r7 = r0
   9: r7 += -8
  10: r1 = 1
  11: *(u64 *)(r7 + 8) = r1
  12: r0 = 2
  13: exit

Verifier log on bpf-next 204d9a62039b:

   9: (07) r7 += -8              ; R7=map_value(map=scratch,ks=4,vs=800,imm=-8)
  10: (b7) r1 = 1                ; R1=1
  11: (7b) *(u64 *)(r7 +8) = r1
  R7 unbounded memory access, make sure to bounds check any such access

It looks like the problem is that the negative offset (-8) is now
included in the register's unsigned bounds, resulting in a very large
unsigned value. Before the commit, the constant offset was combined with
the instruction offset before checking the memory access.

I tested the same programs on the following kernels:

(1) Linux v7.0: accepted
(2) ed20a14309e0 (parent of the above commit): accepted
(3) 022ac0750883: rejected
(4) Latest tested bpf-next (204d9a62039b): rejected

This pattern is also generated by Clang when compiling ordinary array
loops.

During my testing, I found 21 affected Elastic BPF programs per target
configuration (63 compiled programs across three configurations).
Elastic has already run into this on real kernels: they changed their
code to avoid it in https://github.com/elastic/quark/pull/360 ("fixes
kernel 7.1.2+"), without reporting it upstream.

I would be happy to send the constant and variable offset cases as BPF
selftests.

Claude (Anthropic) assisted with the analysis; I verified the results
myself.

#regzbot introduced: 022ac0750883

Thanks,
Swarn Priya
