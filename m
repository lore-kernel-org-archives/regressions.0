Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556724;
	b=onVoiZJrXGmGf/DBdtXVt3H+0FVjItlwJeAsLMliWqN6Nt3BplhzJTR+FyzwCzU5dePw
	 wfKC7Kt82JX/kg4dr0g2z69Q1AXwNoxuvabVgY0eEBunrJX1Jcffip/OocT3Zcie9w/9I
	 QtDk9bhFpwdcxk0VvzrBoY9Ba8edQ1ZZi/jS3n4yyN+C22COYtKLwvyyxi1HN6vM6yqoN
	 Ersay1/XhhNQs89fTYEhlqf90m+ndeqvOqeFGtcdWrNxCrtC2BazCE9sKw4BuMhe/heNc
	 BeIIm0x4eKOVtRr9wIPzLMF8VC1j7+Oo+HTqR8LddoPJIhP++djwmmDliS9OFBqqTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
	b=brWC9SAhWDYdej+utQke4tque/aAyvZTuqE4JqN784eyqAK/PsYvt+uCd21JGQiwTUEW
	 yYg1UsU6jluPX0cbEJfpzGec+inV37R1s23Rj02JiR82ipIQss2WDNZ2FTXZIyvPEy/TR
	 w/3AxY7J2AsVMbqPDXH+EW9RYIwlXkvIUfOWaDK4PVXChE4/dbS5uXuNiRWYvrVVnZa++
	 mit6LoLA04DLvVzhJZH3OqzB/YZND+xBEYPHG6GoQmXu0gaVBrT4Vc001sb0BwnnAJZXg
	 t6U+dAiIly6+SS/yvG6sJ/Q9Dz8a8Zkf5i8uJdAklbE/GLq128xowvzjmyP7B6gJgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KWk7bWa/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A711606A689
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 15:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A711606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWk7bWa/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso45265485e9.3
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 07:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556722; x=1799161522; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=KWk7bWa/pC4MlBJwV45hvl2F6LzkVb98bQhvactxelWSGWfkd5PKZ2JBsvgBHLunUN
         Cj2zvxEEHVNiI8ikCZgQBFRASgEF6sB/YFSFg5GwOi/w2Gho82kotsUAsGgiQtPSyPNs
         sasYcl2UX8yGscL4AMN6Qc7wYTUlNMmMCd/sITsqd4ET5NIA6z70LD1LeePBGE5g4qiw
         81zTsBxvXqeuFFHtjBHXOysVdJhBsjDbgTVaorXlQixY/m3tjRJ4o7so+JcOuWhORKmJ
         ZST9n/cu2UdoTtoV51ScLKpf3Um4eXkd62DG3GAVIFnwA8Eis9++qrFlkfoDk13D4ps/
         3csQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556722; x=1799161522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=qDf7Pnuk14cwJy7i+xxfI5yL2v88xw7LDSCNcp9d9bcDA8AqJcJUj2xeKOE07t85bX
         hGFaKaqcQr7I4IU/WKIaI7XNm9hCOhK72Ce6iZweYnXZiMCmRDjj6oUzEJm1CFzSA+0j
         WP4OGypBO0AA9YyLWViSHoHYJzUCrZUcclhqNskB+C05Hk1QRtkK23Zzkfv+KJJXMGt0
         z2JfgsOm9CYfZi7eeWfmOE5asFtlugQkV+n6nvR4FZ3Pa3PKBVtGUg1X00B/merDSf8D
         NMTxPgE39AbzmLhQ15pPN3iM0lWVZINWA0ATl2MZFuPuZGvQFAhNn8/qPJGlt/ukYnMz
         rq1A==
X-Forwarded-Encrypted: i=1; AL+hErGu3HyHK+Z+VB60uxMovGi5xAQWoEFiC9/df7rwnG4g1I7rjU9qaqgwU2oxp/h98Bb/ErR6qMZE+tP/ow==@lists.linux.dev
X-Gm-Message-State: AB4q+uH75g4+KLI2OAZc/1rY26Yd/VD9kHkoGJFCXdPxFSebmhnTSmmT
	GDCwZKxUYlkDFVCG0bierktdKrLx32JgBh2wcpM19p9Boe7us+TZITRFi4Fl4/E8gvw=
X-Gm-Gg: AZFdTZe9JiyfRQcv49QgYoqVd1+eMW5rr2wvZvv0J8ky4zro8ANXRQcmoMSCy2CW0ps
	mHOM0MNrhog+6xXdCaOJ88K3AI+cFKgVkbfR1omL6PzEtPJ2W3zKXK8dVF+krS3cPMXzpSjxd/T
	Ia0Pl3wgINoFoXZCOmvpAhv+9se/tCDf0/ihTi+abO2sj9zjtTJBXZ6hvj1Vv8PwExRJticeBBV
	LnfVJVz9vf6Gl4HE+w7aUsOu/Bdt/7b+w4qRrXY1yKEs0Fgo3UFz5j0Rvy4ChnC/74q0+t0gIBD
	AWJNe9/ixskKYy+TYGZE2tQbHH2RmxQMQaBddUq6OUXUL4QWnZseDNhOp0ejM7qfC9fy/MZcZ6K
	DuarTS+B19k3ulYx4U0CjW274mR025T9ezcMpiYtbOMp8BEhcKiCiC00A/yT3RjQEmvcXM0Uplw
	usPF1OHTEGJDdkSZcHRTsZf0zjrfh4cy3zQayLAr8s6n1EEg3k6QRzq8KsJtehgJKbugwl1b3hb
	afF/3ZiHj/XoWfxjT6kEOmaeCas6dm7c/v40jGHnIvfXhIxvbt39lAYCpJCiqL/ZJrtuCcycE6X
	3s+7/5bzHbEH8/xhz27W59owG/hqVtRkGSOfce5AWbEYG/B5AUlZU1KA1OWZMFMZc/tZ2WnvLnX
	u6vbgRcu7xAe6IrG7LbO/f+4jMKK07mYKUnchR+WP95kKaycj/XcGe6jmcqntO5MkDKHDE6IxRg
	==
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr368175965e9.11.1798556722462;
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:04 +0200
Message-ID: <20261229150506.1644-2-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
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

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") renamed
the /chosen property that carries the KHO boot memory range from
"linux,kho-scratch" to "linux,kho-bootmem", but left the compatible
string at "kho-v4". A v7.3 and a v7.4 kernel therefore claim the same
ABI version, while on device tree platforms neither finds the range the
other one passes.

Change the string to "kho-v5". The comment above it still said
"kho-v3"; update it as well.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 include/linux/kho/abi/kexec_handover.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
index 2f4fb9c63..6f12f5037 100644
--- a/include/linux/kho/abi/kexec_handover.h
+++ b/include/linux/kho/abi/kexec_handover.h
@@ -41,7 +41,7 @@
  *   restore the preserved data.::
  *
  *     / {
- *         compatible = "kho-v3";
+ *         compatible = "kho-v5";
  *
  *         preserved-memory-map = <0x...>;
  *
@@ -62,7 +62,7 @@
  *     };
  *
  *   Root KHO Node (/):
- *     - compatible: "kho-v3"
+ *     - compatible: "kho-v5"
  *
  *       Identifies the overall KHO ABI version.
  *
@@ -90,7 +90,7 @@
  */
 
 /* The compatible string for the KHO FDT root node. */
-#define KHO_FDT_COMPATIBLE "kho-v4"
+#define KHO_FDT_COMPATIBLE "kho-v5"
 
 /* The FDT property for the preserved memory map. */
 #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
-- 
2.43.0

