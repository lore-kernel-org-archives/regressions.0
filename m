Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237946;
	b=t/L+PR/wOpFseLKlRPSw+ub0RENUELzEu94pZBqv6p2qPdBRQk6swuLprqtenjysQdEF
	 TEm9IXzkw0imc9Q+63mb7c11BTyB+QK92DjKJ+Njqt+Vt0HB3Ug+2QBMfqI+vun+yiZ2q
	 OzbYj3nWf6KnEXmcYqxEbEPtfwIYLqdgLbmeICeHeDBF3DODm3O1E2x8CSG1HfHClzg3w
	 8GQaK8p/cObR8Xqfgezlj7sCIqEic2B7seixAp7GMfmBkiXj9ncGWd8Xy/Lh0sduTPdd/
	 0SSX5MR9UGeev8hW9g1XtbswO2P5GAwr/njKS5CCJOVVfSm5Da1w6yx/dV30W+Qp3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=FJtofdLAW0H59q3UDTyjPUNczs3IV7yNRbnRhAm/m0c=;
	b=39JQFpw2itFGMD/kggjcjZmZLhUC1ast2/WlzXBax+udw63Tbqdw1AWLJoWBgX+hU2Mt
	 0sPBdQPZFGozCzZBIRY9eY9v60kN1x8pXOkSpCIjUgkBJHA09uyUW4uKwcqy6+p6OOaYr
	 RV2RPPIjvSVcJhRzc2dAHvnSe8gJzgqAsjflnIA7cOd0i6AVCuiSJ62x27d+x3LbnRYph
	 XwAs3FySjWtnimdN394jJyRpZZXZ3IMHYtV5qvJtio/Hay88/LOKH4cHkseC7ZfHKykIO
	 BO/vL3g63PEjR85XZZlytrASDiRmRljeOfJ6+o/rFcY+fzukuqDwLveA53GdtbOmo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=D7NsCpHq;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F50E606A322
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 18:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F50E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=D7NsCpHq
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3004105c88.1
        for <regressions@lists.linux.dev>; Wed, 02 Dec 2026 10:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796237945; x=1796842745; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FJtofdLAW0H59q3UDTyjPUNczs3IV7yNRbnRhAm/m0c=;
        b=D7NsCpHqh+OChr6ic8LCp+/1cFVyiWR2nW8TSXcnNBvNr8fsrgXZCflrgGkWoUETGZ
         po/B1oLSYZjdmId+W+kD0EvWX083jXo8lttD/QmX49Q5Go5z3UxnOTw7pvQMpRcGcvkw
         Ml1yXwC/rddGCxrqM9f/TF9p7vIGDS9oKD7OhNGLpFoE4hswCN8QYH9hzMTVKH11cvea
         /G9T9V/YA+j1U+vw6xufedwe1Q6bnu2pn1rullloRwQC/b6RBZjc0cM14hdWn50FJtRt
         DiHwYagZgMm1Bf6+8XXJg+LBAbQ+imccwI3QtodHD6NfA6R+ND+dLQDivObGTBu+PeVF
         Xc3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237945; x=1796842745;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJtofdLAW0H59q3UDTyjPUNczs3IV7yNRbnRhAm/m0c=;
        b=NnaB1Gm//Bozzvy61i4rL6wlb+7iXxciUo0ZY6a9uoSYl2XtuiCfDnoa3noDjIcdYF
         hIBo5Msn0a56ehMu92nECD5qZde4NoSgIa/5AKGzfSg0SMy8l3MsRFUo7l83UNDhm+G5
         KOb36ZbzooeG8VLLVdBSKm005PNfwznrsMgjcTyL3wBNJmiZ2gHQHZ0zdnHqN0r0t9IH
         CUgBr2Gc7huyHIrlkPeNNBpfERfi8qwarsxk52p/Y9RMEmyd26XxPxNfjgZftRVcF3VX
         +SdTjrRoso9afVcjwpq8MIMaOgNjndd0VBRhLKQyC1eb5rL023bhbtMID9fbJPQPbVYe
         uqLw==
X-Gm-Message-State: APuU4Z8V9WiayqIV1h+RNnKOo1FtjeQfSvCFu6vSKADGQ3W1maB5f45q
	PDpPd/To3WsIxyyYukI9RQXyArKli3XQ+lq4JqrT23ACotLwbv3/AaLmqxazLW5GMVY=
X-Gm-Gg: AZFdTZdyf87xLi+mZMVEoQwWFfCuhsKeWBROyHq+Z2QPaSEDARdm44aQX2V9czKQvpN
	QA3WLh8+hk98dFviIEmj2ASZwG5o2Ea4t7MTHCd+CYEhHf2tFNQxP4iIb885/blA70SBN+FUoO4
	vyHWSzL0MIo3Pl8LXVtcgApRYYFlIcv3U2LjZvugQIX2KynStu4M9W54xR+8qbqJxvi/0qqILrJ
	ZIiQIV8pmXGGRxqljjYQxmyjk/JXfLxEmxeEkePTrguyKsu1XBWqEEjeiAOHvLcDmjP1C4lhi1t
	rEMWRGF0r3g1oMWt9vArcp64NhVYquBtdOtxU23b4Q2n7vga1M+aUjm+Sm4cjsNyUBUEF1Tnwfz
	ypcgGiCfwCxVwVazGvk5dLS344hvsLgD8VcyntYVcSkHXMAAS4ABBYPlW1a8BQ9InGIUzb4zQ7N
	ypiQpbiVVeuuHD7g9y91v6ZhBUc9CPL5qn5lX4tmRBuNhLWdaPsC07TY4u8O3rODfmzUu4+X36j
	geU/Ntz0W77yxJ85PybFCc21JRtKffMHHUaF4/qCbh3a1wTV+UgTD6cA3yaRoUrvrzfIPRxJIGj
	7hle1S+lArnETRVRz2GgIg==
X-Received: by 2002:a05:701b:4555:20b0:1a2:2da2:b278 with SMTP id a92af1059eb24-1b556894b6emr44335799c88.14.1796237944986;
        Wed, 02 Dec 2026 10:59:04 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm105714939c88.13.2026.12.02.10.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:59:04 -0800 (PST)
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
Subject: [REGRESSION] mainline/master: (build)Error in
 /tmp/kci/kernel_build/pmu-events/arm64_metrics.py.mypy_log...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 02 Dec 2026 18:59:04 -0000
Message-ID: <179623794408.488375.11376087660546252777@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/pmu-events/arm64_metrics.py.mypy_log (pmu-events/Build:229) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [pmu-events/Build:229: /tmp/kci/kernel_build/pmu-events/arm64_metrics.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179623794408.488375.11376087660546252777@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:78b030cfbdbc7c1d7afc1dccfd6b8a546fcfe894
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  3f963696da4447986959d4a25c2ed69433ca3665

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b10598537f1074a9a255c67

#regzbot introduced: a30be8b2de97d6430a91246d7d72e36a3696c2fd..3f963696da4447986959d4a25c2ed69433ca3665
#regzbot link: https://d.kernelci.org/i/maestro:78b030cfbdbc7c1d7afc1dccfd6b8a546fcfe894

#kernelci issue maestro:78b030cfbdbc7c1d7afc1dccfd6b8a546fcfe894

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
