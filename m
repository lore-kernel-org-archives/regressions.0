Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530348;
	b=jF5YRmQTqrX0w3SNDZQSkOSEsyyYOGgTrO4gQOo2q9N0eacyppEyF4rpZPJkTRXwxvkQ
	 BA7H5LNgmIA+qlkdIyLtQpLosLy0nR8dV82D5xuqtFpop0717oXme9VR+xpiCS98jjfl/
	 t4Qv7v0wyXCI8rFcXPT0R1UhuMDEyG3z+HSRp2JLcD6aft0yO4Zfzov0FCKHayR40nf+e
	 TaVQyz+IQ0ol4fEGJvirPPf5UwX057MIvtT3Xw8RUuJMuFGWxzV/4CbZGuLbudjaYXhZE
	 Zdtx7Kqvzo43zQsPpgPxNaDu7ZJmnIDhg12llh/h98h6ku+PVx+ngk/VuKbFnjnYEpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=/kUYVj4iA8hC1DwugKBo7lEn6pF5K+5vNNDze2/CKoE=;
	b=gHfjk71Djxi5L8Nmw1MjLUBYk4u9WBbLav/HSCxf3Tb19Bu8W2tml06nymR3icntGsAJ
	 v2HauGdIOZvRbBiJUu0SH2J4zAHrJuYzrYFb1EDa7XFLDy+JLLjZ/UgCSzDedNqic5MF8
	 jeOp8bCg41HcDjiMDqZBFLIwEEr2NMlUvegiTbwZH/mof7zifc3uvBP3rQ21390Rv5isb
	 eMqofgBsd8+rxqbpq3YjifwQHHmo/4yFMIq+xVTMYg70+2EutCFdj2T+njhfwfr+/RLf0
	 GSi4hFtA2imP/9SLAIN1au6W9JsCrXA1o62GFhhoY1qY1Y6oaDbbwIG5rLNcEbBpQBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=XSXD8m3V;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5372F606A323
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 17:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5372F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=XSXD8m3V
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso1474203eec.0
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 09:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797530346; x=1798135146; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/kUYVj4iA8hC1DwugKBo7lEn6pF5K+5vNNDze2/CKoE=;
        b=XSXD8m3VpbKWU/3jVdpsHMeG8NdZHCRGz37hfQW4ZB9c/djOGzvCBSgPGyBtww9Uia
         0+P/DwQ+NE7HgS9jmO33/mRVQzsrUk42AUymMi8KFgUv3IT31TxWmbpkBNOrjDWw4sHM
         sB0NM1uKeBDXLb+TPEzjf/hgXgRsGr/8Id10CuwWimAdrn8YxTLbOQOxS6kN1EKF4fsz
         +P0SYmPoIyUg9KpBC3VQbkxl6sU0EjltEVJfKx3lFFq5gnCXSQk9rcTyEnA1JOn5NWcW
         Z7m8U1FVCD5J/SpdasX5FowQCvfCFz/vSAnn4cqNZRzkV9223AYzU6ncUT3AztmoL3YH
         0GKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530346; x=1798135146;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kUYVj4iA8hC1DwugKBo7lEn6pF5K+5vNNDze2/CKoE=;
        b=CYLv5KyW79BRtcgnz6x8ewWAVqjWc5VP7dALmetItVlNrrVuygpkGaP8WTf8E2pawD
         /G2DO0FxFD+I0rgq1eR3u3bsn8KK9AiS4eVdm/+pWEBeMm938phdRgVtdeMk7IoWx3M1
         FW2cwcX7dxUbIv9DQilvWEH9WSyXN3yZQwRIJFCJbDmvPbA4068XJmSXmdS8g16QHvl+
         Qju8M5InsHPSAxAUySwfGs1E+X83FLOHhNiiYN3sBKBcxDw8dUqLdIinP9bo/3fYd3Bx
         xXPprYLEv4nTmfdGbMW7O/ZOFq4uTdUVAcA1f1JaUuN6hO+weSdw22jqlEkUQYLxc9Fc
         H+GA==
X-Gm-Message-State: AB4q+uErzx79t6zaKpdzagljBwxGj6xHQ4d55GfeTN/zcP4AO5jd4nkE
	V4dNO9+kAACCyp9nOCPXrF2PNDqJPTZPjfZMYkRm+fm5Aosq3rZBHWa4GTNfJBrZDH4=
X-Gm-Gg: AZFdTZdo9mOYsVe9QY/KjmgnDJRw7W//aPeJ8ich0gtACOwnc/DT376miNwxPNwuWog
	+jmjbJCQq61ncgrUbjcHYWJD8ciaVM4OX+86J64K8jT+31cdzLoPzflIW0Md6NtAb8MSTuXEt1E
	bz8Oa131N4JwAn/fLUOOmqXkp7PgPaq/4kmlKxQQAehd4NWMJKgFZst43VwD2A4+lgFgwqNEi9U
	dpYhNw/mPYT1YV+hA1S89WHQNH2BQ6BUTJ6cb13rG+mmBZbMczhjkTPKEYhRQxsNcn+0aaDx3Va
	oB1PSDpBnJoiRWUlNvDLhMDZgHtm/AGUNcgez77YZnodbCJoBX6+F3MasfWDpb9WG3SOrHE5h+H
	5NpOjyLQnfAk7mMG9fDo19nN08pw/6/ixZn5vL4iqrDnhcZ5/hM1ZGn/9IZ8pDlmicAS/luoNUv
	5LLidaW5KSSA4H0jYtFhMdS20ePtG7UfCNw2pTpOqIeBX70emiye6FLDcQOCNZWf/IN7YY40PUH
	mh1rqwJGIdz4WtpK1lP7FP+WE2BWMNRzkqQNh4QY0bCL7LVxLfLPtnl3xLqnEMuGONa50tBvs+6
	JeBlFyfCE0Bvbu5C70MfGFySn6yORL+I+pODg988JR4=
X-Received: by 2002:a05:7300:1887:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38a725d1848mr3100407eec.17.1797530346239;
        Thu, 17 Dec 2026 09:59:06 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm11490618eec.16.2026.12.17.09.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:59:05 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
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
Subject: 
 =?utf-8?b?W1JFR1JFU1NJT05dIG5leHQvbWFzdGVyOiAoYnVpbGQp4oCYc3RydWN0IGJwZl9w?=
 =?utf-8?b?cm9nX2F1eOKAmSBoYXMgbm8gbWVtYmVyIG5hbWVkIOKAmGV4Y2VwdGlvbl9ib3Vu?=
 =?utf-8?b?ZGFyeeKAmSBpbiBhLi4u?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 17 Dec 2026 17:59:05 -0000
Message-ID: <179753034377.372741.3311689763717706038@kernelci.org>

Cc from: regression/next.yaml

New build issue found on next/master:

---
‘struct bpf_prog_aux’ has no member named ‘exception_boundary’ in arch/loongarch/net/bpf_jit.o (arch/loongarch/net/bpf_jit.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:153:49: error: ‘struct bpf_prog_aux’ has no member named ‘exception_boundary’
  153 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                 ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:153:82: error: ‘struct bpf_prog_aux’ has no member named ‘exception_cb’
  153 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                                                  ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c: In function ‘build_prologue’:
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:170:49: error: ‘struct bpf_prog_aux’ has no member named ‘exception_boundary’
  170 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                 ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:170:82: error: ‘struct bpf_prog_aux’ has no member named ‘exception_cb’
  170 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                                                  ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:193:22: error: ‘struct bpf_prog_aux’ has no member named ‘exception_cb’
  193 |         if (prog->aux->exception_cb) {
      |                      ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c: In function ‘__build_epilogue’:
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:292:49: error: ‘struct bpf_prog_aux’ has no member named ‘exception_boundary’
  292 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                 ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:292:82: error: ‘struct bpf_prog_aux’ has no member named ‘exception_cb’
  292 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
      |                                                                                  ^~
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c: At top level:
/tmp/kci/linux/arch/loongarch/net/bpf_jit.c:2821:6: warning: no previous prototype for ‘bpf_jit_supports_exceptions’ [-Wmissing-prototypes]
 2821 | bool bpf_jit_supports_exceptions(void)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179753034377.372741.3311689763717706038@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:bff77b646ce9c24fd3d57ac390d07432718c926e
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
- commit HEAD:  4ec6bc80cce1534fe02ad10f031a47952b7affa7
- tags: next-20261217

# Builds where the incident occurred:

## defconfig on (loongarch):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b241607503285801335535d

#regzbot introduced: 7689e5ba871e9f586cf016f475187f3a31f645bd..4ec6bc80cce1534fe02ad10f031a47952b7affa7
#regzbot link: https://d.kernelci.org/i/maestro:bff77b646ce9c24fd3d57ac390d07432718c926e

#kernelci issue maestro:bff77b646ce9c24fd3d57ac390d07432718c926e

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
