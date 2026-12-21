Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883146;
	b=ylumqf9p4F+/w8/gpkZBeZgTGlTDftKQmvvHVQSR3NPF0vtqJYuMDbEUtds0i2eGM18t
	 8e+ZhicNnxTSbW9Z6doJFCZWFm9IkrcHDe76KBeDnljWOaExOV6HJn3WvfEnhnUYqAawb
	 82S1yF7GZ8wXg0bnZXObOsF9+1IiH14157UVwGw9JtW6h579vsKTJ1db9BsgI5ce8xLJQ
	 AD2iMQmxw5/VRhHXjKnweWErwgJNV52Q21Ba7B5p+ZmE9iSDkvKUtCasTOOad3Rs6yrNt
	 vb5z79pS3RUTnOSddgteqLYNqj2b5mK06Y8TjpI6wt/tJJi1UsUODKmUfyJgmccGZVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=EPhMF78tubUbq0m8UfZsGORVW4+m+YGnRC1AGe5rK0Y=;
	b=EUyKUAQBvIwHs0rfJCDKepJ71SMbzae0kQnB+E/fg/N+HFdO39ajdWnnW8Q0ZbWGSx1z
	 W5NvwwDq77f8GI1m3ftnN0qr3QXx1VIiwsrBKEt3nB09O06/ST4q2xnNwkf+6uIXEDHxG
	 zbkvhzVTqqFxpiTQkS7Zwi6j364C5s8NOctt52CDL0IYuPV2YJSw4Wcq2VN7K3kw2WkEs
	 /9GOFIUsmiDFzbZc0bPmbXdQjiHZt6GXAGEDoRNpSzf0vEoBrL2OfnrJMtw4Qz83OW1Uo
	 yC8nkC2ccQRTgQpzwA3tlK1PLQg5OWFzv0zmHd5OsD9m2wx+Yzk7uxN8qBgN0fdAceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=DMxXluXE;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB72B606A337
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 19:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB72B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=DMxXluXE
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso102899c88.0
        for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 11:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797883145; x=1798487945; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPhMF78tubUbq0m8UfZsGORVW4+m+YGnRC1AGe5rK0Y=;
        b=DMxXluXE+90XawMqlyrYmlVieICaleSYPh5BM7/9AaPA5kUoK/n4qGtnVjWUvDvcuc
         kbNDJEGgVJfPFzv9xAZoPBabz5lpiSbJRX3GYsdDjrlac7mvSMgAC4RZm+8Mb8fZ/EWs
         G0WEBwD71GO5B2ohHOeo1veji9dlb1e9Dsmf9CtjIFfbaxUQ/dbq1F5qI07gqwEj9jBU
         iA9tUosUwKsEKjasTjT/BiCTmYIVmHzvYx/ygzw5luEIuMuUzdsuO3otqArsOTpZ8e8V
         RLjBDYfucmbatUQhthp+V40+Zebd+GrDe/yKIJqH/AmfTvMoAy2AzrlZXy9IFo2hJ+tl
         cgbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883145; x=1798487945;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPhMF78tubUbq0m8UfZsGORVW4+m+YGnRC1AGe5rK0Y=;
        b=JIwFr5l4acpu7zsvwDGvTdbKgqTfl/Xb8vKKAvqMHHEBWxlecBFyrDCXRDwi5lDorj
         1tZyVh83Y4rIQM9umBMY6E2FxI+Z9/NXhddQuKN/MQ7cro1CTL7K32lKlf0ofTIcu6zd
         tAMqLP02UMAHiBqTpd6aXnF3J0qng3K2vI/GoKi+7ilRsd6UG+lVx9BvJoVgefnnqRdR
         OgvHavoKYvlsAjXR2a2AgnY4CP2rdPAZB0ir3OlBDw7TdI7tPxO9qXB5utpayncAMONA
         ukUVxN6DASmA/JmSAQbPorHzqBc+fpEcoN0aOejnvpEBjaeDklQTOR5FEBeP4Tn3/DBc
         0x4Q==
X-Gm-Message-State: AB4q+uHurggLM8KCyE8AqBPE/zAhu+T6Ry2v/cubGidqaXiPkesv2zO0
	lgdv1vwugLtQGIJ+SkFOaIHorJxyjGzBFPNTI/mXRx3ghVRmJjiJQ+6QNQ+mepZ4Nr/0PFwDyCi
	1Nxgp
X-Gm-Gg: AZFdTZfzX9NmVI6UYOAK8MEisH/iyWxlnmYrbnXz0jp8sLTH1PKrTubYKKsac+/X6wm
	m+ccU+N+byoHL+ImK87pxVTFwWOvmXlCQcAy3P6i6N7jMjcZqY2aJMFZ749u3vz7d1Iit8Q4S1g
	hzX19JONVXd6XTgBIIUobroVDis6Rkb23VhSHSjcdoqKkxBH2g9QQGbDpjil/IJX2tnDM1MEoU/
	kUpWiO18DFA/l/jDEHT8DXJX0OyH30CQ/89hzegeGY70K+iMyIdfyDPwNCkXFgOGv162OeGdo0q
	hKuRxnz48GLkQUTxtGqMCA2rO6MqYJ1xTuigp87fkovKLyEdob9uPEtBbf0qGJ8zhihHeKhzhug
	7jMioWkykcEnelT2y4yZrRZPW35SX5wJahCk7KAYeHari6YBHOIpf8RNr1A/C82vA8ElT9jaFc9
	WQiveWB3w3mjg01BZev2ZiCJcqEmNllqEF6J8wWQg1jBW3BXTxPggxEu4eRVPww2RhXEn8FlRaX
	yxCA3aUJv7hRixkIwBIQC66jI5Erh4+XuLStkZEp0ODI7TrPt9tHM20f+l589aKtSa82s33aNBS
	S86RDEUA4O+aLSfOEsyT1VzHyej2b7JwxqpgVn9Jy30=
X-Received: by 2002:a05:7301:2f8a:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38a9a019824mr12775509eec.5.1797883144811;
        Mon, 21 Dec 2026 11:59:04 -0800 (PST)
Received: from d6824bba8b18 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm26478042eec.28.2026.12.21.11.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:59:04 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] next/master: (build)mutex 'data->mac_access_lock' is not
 held on
 every path through her...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Mon, 21 Dec 2026 19:59:04 -0000
Message-ID: <179788314369.2005.2010655934655676738@kernelci.org>

Cc from: regression/next.yaml

New build issue found on next/master:

---
mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis] in drivers/bluetooth/btintel_pcie.o (drivers/bluetooth/btintel_pcie.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/drivers/bluetooth/btintel_pcie.c:1202:12: error: mutex 'data->mac_access_lock' is not held on every path through here [-Werror,-Wthread-safety-analysis]
 1202 |                 for (i = 0; i < config_set->num_pairs; i++) {
      |                          ^
/tmp/kci/linux/drivers/bluetooth/btintel_pcie.c:1187:4: note: mutex acquired here
 1187 |                         mutex_lock(&data->mac_access_lock);
      |                         ^
/tmp/kci/linux/include/linux/mutex.h:193:26: note: expanded from macro 'mutex_lock'
  193 | #define mutex_lock(lock) mutex_lock_nested(lock, 0)
      |                          ^
/tmp/kci/linux/drivers/bluetooth/btintel_pcie.c:1260:4: error: releasing mutex 'data->mac_access_lock' that was not held [-Werror,-Wthread-safety-analysis]
 1260 |                         mutex_unlock(&data->mac_access_lock);
      |                         ^
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179788314369.2005.2010655934655676738@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:81b1c37a210f0eec7aa34c3dce32b74bbb913e6f
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
- commit HEAD:  742bc5bf1c12d4ca86de3d45fc3347781332dd54
- tags: next-20261221

# Builds where the incident occurred:

## defconfig+allmodconfig on (arm64):
- compiler: clang-23
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b295fe5c296ef0aaa8b4e56

## defconfig+allmodconfig+CONFIG_FRAME_WARN=2048 on (arm):
- compiler: clang-23
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b295fe1c296ef0aaa8b4e40

#kernelci issue maestro:81b1c37a210f0eec7aa34c3dce32b74bbb913e6f

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
