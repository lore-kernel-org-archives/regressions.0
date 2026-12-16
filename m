Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416539;
	b=E4Ekm98dr0I7ivihXAHdRbRvNSOOK6jX5px9QWd5WbrnR97mHTAUUD8/6cOqegwSWYGN
	 mqul9zHUkRynTijthxa2Za+TSkfuF7ud4RLsZDlIfNTNLQ8Y+I/KuhfRrnMGHFsq2tHc1
	 K5MHSjeldQl7ti4fdTao7sYKFmfmzXZW+reADcV+L0ohNPpSr8ggP/bDI7M31QEOeeNjX
	 qKg2IkvJroLhazhzOqSt+SiQxRxJvkzL5Kqt3nhKeerQhsaHWP4TdfXujCchXtKnPZFS+
	 Zb/mOq3b421Ot1utgQrramHNRVvPTMDJjPFtzhxTsXUv9KW2kxZJ2ZVQvpzHqUijDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
	b=gEaeA56vc8riP/OMm5Sbs4iJTixKgXSCUPtJrs0d5mk+ViUJ5BYXcgy7RNUELQgGEbP2
	 d3UuGS5jbG2wWhBT4mM+6itEdM1Rz0wiguD8B80ZdCJl9J18SJM7lDQnpYgOckb2OHXqi
	 n6dLi+mbSuL+QnxtP+Du6/Nbien3ntUBfZGMsYb+WKgt2fWLCY3vTx30ioRggdgNkoaG1
	 4JU/39GrEB134VgXHjOtKirJ8dqqSaiXl7cSPJ29unlo+HDodiz2KR28QirdzKuIf0BUG
	 9Ci21eK2skweXgTiriEm4LUpQ0/0zLqvYeSzHQX4BRkwxipQSkWn9+x9suiKVBcgdzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKsk3wYn;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9797606A324
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 10:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9797606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKsk3wYn
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a4e434818so1067552eec.0
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 02:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416538; x=1798021338; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
        b=CKsk3wYnLOHAbUnAN+ESOKdX9fB1nsvFPWPxZQSPA6xyL3AAxW+qkk01Gk4UK8a3Wd
         /RbC0eicvnPh3fcXGcd/c1B9wGBGYFJz6TX9VgptQeogEvtxydrwNlryl7CDJrA2qJ9L
         ZmVjVJLK2qF1VBlLIUX6lXCYe+lcsr7W7v6sLSfUBv3Gs5TVbdUaDv2Ga+8DcbJBq4Ap
         gv9RKCMridP/vVexGtJHuGy7cC1owlwBZMlT5svleLmqTwKleEd23YFXw3PH28RAtGBY
         diFCs6OAow0zKqxR+L2KarPv0dHkwOcAf0wu5KTnZwpU0u+OixMFcJNdqy5fLqpzKjol
         pv4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416538; x=1798021338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
        b=Sgovfd8oBs0TPVdfF4thyKNLlysoxVbUl9SBzG8N1q7WpaOCvKE6Dg7QWu640/XP23
         EoqFMQhKH2DJkeVLVchO2J6DRU8zRVTPlzN1ixrIlN0zJoHv3C+NlL1VFd3oKcsCvKu/
         BcElTsd/lIOLO/9WNEZMKTpuIkyuALQ7Wegp/nqE8iTXZDYssqDBU3+uStcaPmubv7nJ
         c0SHVbXGIWxVv9zIZ3APS+dz0Ule82yb/PFeeeKI6kPUuJu3ayrMp4N3XrG+U+Qjo1Gq
         Dxm5eMSSrhOTSXVYJJ0JG90h9OsmT6bNb2hbiJPyBfYi4ppBm25XlsOAnAMJbuIMAWZA
         Ff+w==
X-Forwarded-Encrypted: i=1; AL+hErGZ4kg5oXp/0imwZj4AjEOGHg3r7YhAbXNWwu76NEBpgqi0PyMZaQdtyFQNy7gi/7tVO+HlSg4MLnuv2g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEr1cpvV5qwxtw0A8K6E4cxxKXfTTRpa/IT9+2LYtPRk3wE7IGv
	kfBBXrPUtKdv7yN++9ToJdRpbg9mLt+VG+Gqai3tkRPcu7yHpQQZHzvv
X-Gm-Gg: AZFdTZd6cy1xvhA8KjqiBrxuLXAiNTlktMVnn8AH2AMiLCoPth6MGXGBZc+k6uSoStg
	UUquB6m5op3Wdbe4qgsfhlmZ3XyMGUgW7ZLxkLbh08yaTdV/7B2luVBfvUrRQdW7MqgNZnVncGN
	wpzw3KB0cez7L3uBQMTAWSCIkMQtMqNVhynAa/LwAuAcYaOomQeNqMTeY/J84I6jvEw9C8y2+0y
	Ije5DO8Viumi9rkCMgDPrCl/QEz9N44+cxjBFeacvSUpkoXSYFMKarAr2H4btazqR65995Mg1D3
	SF+lx0DGfrhPhxCg2KvmHTHcc+OQUeVY1KlBWH4DsS26NV3BdP3RyLWMIysHJsHTGBZL5XlcehT
	oOcLYLZ6553iNo2y+9HxBYpqK8EdWEDkUd+wzSRwgNOtWb2ytjQlittcyV6VWY0LJ3Qp8PPiCLQ
	Ub2TMDOrYE6QmgUhTmKqtx9IRY8hyN1QItnrKqmb9sf2Qh6qI310kqevsAZakntl5+DiXWw6s6k
	/HuEMClGAVkWSkcQCEcCrYFbLHxsmSmcE6ilV5E7Sx00MqqMpQ/bU6M70YpOAzSGgGoy68ni4ZB
	ly9b0ZmNSKmMPE3DD+J2Qxx+RWp8Mg6eaSh9beLr3swMgaBkGaTeGyl/A6BAGfa4QTKzQA1WcuR
	N2SKAO8SQgz0lhVOuivYtFf6HjMDf8mlIgLZDFS76IkxVx1Dazan0Y2grpebkvhjTSOKiFVt3Ki
	5Fwt5tofVmiE24YG5x3Gw=
X-Received: by 2002:a05:7300:c011:10b0:386:ea18:7868 with SMTP id 5a478bee46e88-38a5745e9a5mr1863043eec.2.1797416537551;
        Wed, 16 Dec 2026 02:22:17 -0800 (PST)
Received: from Developer ([102.70.116.82])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm10212603c88.11.2026.12.16.02.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:22:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Wed, 16 Dec 2026 12:21:59 +0200
Message-ID: <20261216102159.1434-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
renamed the /chosen property that carries the KHO boot memory range,
from "linux,kho-scratch" to "linux,kho-bootmem". The writer
(drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
together, so a kernel only finds the range when the previous kernel
uses the same name.

The property is part of the handover between two different kernels.
A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
"linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
returns without calling kho_populate(). The new kernel then boots as
if from a cold boot, and the preserved state is lost without a
message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
The KHO and LUO compatible strings are equal in both kernels, so
nothing refuses the pair. x86 is not affected, since it passes the
range in setup_data.

The /chosen binding in dt-schema documents "linux,kho-scratch", and
no released kernel writes "linux,kho-bootmem". Restore the old name in
both places, with a comment so that the name is not changed again. The
rest of the rename stays.

Tested on QEMU arm64 (virt) with the liveupdate selftest
luo_kexec_simple: with this patch the preserved session is retrieved
after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
direction retrieves it.

The fault was found with a cross-version live update test harness
written for an ongoing study. The harness, this patch and its
changelog were prepared with an AI coding assistant (Claude Code,
Anthropic) and reviewed by the submitter.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>

---
Found by a cross-version live update test (v7.3.8 and v7.4-rc6/rc7 on
QEMU arm64, liveupdate selftest luo_kexec_simple): no KHO or LUO line
in the receiving kernel and the preserved session missing, while
same-version runs and x86_64 across the same versions pass.

The sashiko review of v2 3/4 flagged a mismatch between the writer
and the reader of this property inside one kernel. 8ebd2eb87f50
renames both, which moves the mismatch to the handover between a
v7.3 and a v7.4 kernel.

The riscv KHO series in review uses the same code in drivers/of, so
this patch covers it as well:
https://lore.kernel.org/all/20261106071459.2003-1-cp0613@linux.alibaba.com

Not done: real arm64 hardware, and kernels other than v7.3.8 and
v7.4-rc7.

The same series renamed kho_scratch= to kho_bootmem= with no alias,
as the sashiko review of v2 4/4 noted, so an old kho_scratch=
setting is now passed to init. Happy to send an alias if wanted.

#regzbot introduced: 8ebd2eb87f50

 drivers/of/fdt.c   | 3 ++-
 drivers/of/kexec.c | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..46d9375d5 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -938,7 +938,8 @@ static void __init early_init_dt_check_kho(void)
 				      &fdt_start, &fdt_size))
 		return;
 
-	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
+	/* Set by the previous kernel, which may be older: keep the name. */
+	if (!of_flat_dt_get_addr_size(node, "linux,kho-scratch",
 				      &bootmem_start, &bootmem_size))
 		return;
 
diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bf..2f5b904aa 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -267,7 +267,8 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_delprop(fdt, chosen_node, "linux,kho-fdt");
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
-	ret = fdt_delprop(fdt, chosen_node, "linux,kho-bootmem");
+	/* Read by the next kernel, which may be older: keep the name. */
+	ret = fdt_delprop(fdt, chosen_node, "linux,kho-scratch");
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
@@ -285,7 +286,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 				       fdt_mem, fdt_len);
 	if (ret)
 		return ret;
-	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
+	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-scratch",
 				       bootmem_arr, bootmem_len);
 
 #endif /* CONFIG_KEXEC_HANDOVER */

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0


