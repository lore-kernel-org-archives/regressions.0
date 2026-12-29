Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556719;
	b=b1pt6ArlCjoXVL1hN/5xnTswqaiAfg/U6vqW1ghrmIB28g+YNmSFVlX0TKlTwayFjfcO
	 MMVsyYEndpv09ozkMEIPUTNBLNlS2/F/NL3dgE/W1XcgiBCDniUv20RyoeU6wM9xzJA4V
	 b3tQ34/QyMt2fATsow71yF9FZkydWdK+N44KFZAW+0Zdjpn82mPPJN6JrXJf5Ig1IHpEb
	 l2bEYblfFp0o3QGVtV2HA5DaN6m8iKIhqsq5vlHZixxOlOOIRNuwjzzZOIUAGrfoCRrtg
	 74fzEYN6TQyUVKD5K+OJpVHYY1Tp56wTmvMDr00b11r4+ZuZMF/eYJaRONLebcM1pwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
	b=tD4c7DnhkSe8Pz7iS432UgJK0FJkD9Onjqc1q/P67XeSTwL3ya2ornOeBJewftCUwqLH
	 0nyyAPx8ZcIFBxIBaD3pehwV5HjpTUwX9N5xYikFdYGPXRMIohEQEW55mDzyVGeOqDVyk
	 ZFjgZDkiS1C2u/c4lsbDML6V10FiziJExJgkdggKZ1GiOsuWjf50WxEDvo4V6ikA5H2XT
	 /KEjHBX8lwoQEqaSMN7ny+6JcmHoxuWW9hhQox44EmfqJEUlHkCooRzk7kdMFpMs3DC5r
	 MDAp73oBD7T46Ij85PdJIMqftyGaYJElsDmIDI5tlFnpYgkxRueAizXxDotVvdw6nTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kb983qaY;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FDC606A682
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 15:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52FDC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kb983qaY
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso14007855e9.3
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 07:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556718; x=1799161518; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=Kb983qaYE89Q+1ZwxjtcS9UJAdVj92PHpJ7DMFi6nd/O9Tjn9rOJlcgNu2M2z5ZeQW
         dV39HgB0PUybHFVShXWyjfAd3Rhjb885eQ7nXdzjdOMtZdevpcBmkk+ZWolg+9t8Fpd4
         DpxVL/9LZJHhWfnqtJOqruNJiXNE20L05YtkXhawgir5OQB2rbu4/Xn6d3iVKPDW9ahU
         Zw9Rz7/NKvzGhUtAk7tjyYeo83BeL6mwHJvBP8NRWeZSv+OfkdVOVfeW/1MrksznrEIH
         WjHqbytx4P78pDS7wRk9pbGSWGqPR9+/sGybPsIRt3dEKBPVdIzCtLGHe6PYET62bdeO
         O6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556718; x=1799161518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=kZfPPPJk4c8h0hdNU5eX9yy2WOnzAoHAnPVNURLDfoAn8CsiTiATaPtQcNxFRegcJq
         fkWuUcNKlVUqjOCUr1c+E4GIuInBPc5Lw5SyAlETzHKy8sw4Ld2DNFJfRq6OsA5Y/twb
         IeeJfKZ08Td0nE6Fgix1KjoHLmFakjOu5uR3uPSdDJYQVW21XG4WealrCkKEfV2INwQv
         bdL98S237v/nDKG/wHBTzlGCSsaXuHdLJUXgYamR8lsOPLNeHfxb7OmvQbGA75DskVfC
         SjJPcUPiHFVWiR54GUZbv8Bkq7nFRjA3Ufz2bF8v17x05Bm/pvPADi8H7F3S/2mJhsSv
         zMxA==
X-Forwarded-Encrypted: i=1; AL+hErF74hzcl+miGjHl692dbIWcaigl/gxpzzt2bGoKkjKNFJLd7Lw1eBFA4qdAz9oDZ0iR6MLKR1eHQlNDaA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEb1joJjN8vqndp5JHiVoSyebM28EtL9P9J+i0DtT3hURnRgFh6
	C8EHG3tAvybYGi7XrIoKrZDN2xVvTmG6sQRPOX7KbA6N3Z0KHOdIXlfO
X-Gm-Gg: AZFdTZdDFxjTp+C4sKSFU4wH0CJfGzwlXRmsJAK3om9wlyeCzIU8H+iDZ4fyo+scOaj
	of9HWSiv1dkrizmekD5fMJobw31h78duj+ZiP2v9eHbWPgTmCINFqX8zGx1druVZQc3VcQ6TnhS
	qU4/X7SG1uboQ2oH71Gt++ORoyGMsMGNsvxWLT7EM+afzp1MJKMNoffOiwfhOVgG5AV10AT76E2
	SY6xvREMBmOIhShylz1TFXq5O0RQ88aMJCuR/+4KEUb7IzSmy9Fp5avmTPhYMSHDCyqsaDZbb+e
	wbUhNKiwUJcSVWgVosPdifpWyD0ETpQihBHzmQ3jccbH8uXIex9yGQah1HrdlBMrcaRucb8bVtT
	RHVeDhjPsT6czpCbEqLTGditlYyjr0AspqOVoIgKTsljnTY0i2Ja7F4kDEX+RlEnJx+nwmxyKUZ
	nsSYtOEv/ba8cE12nNBUz5AP4yIXOavkoPOTYMDaaFREsWQOeOefIfn/BRCJgQVuBsZQeDHn3tP
	yeCwTRRiZ98/gRYlARtOHehkMivpSJLcIBDgzz0C9+zGMOguGYri7Zan6BZju+BU1se5hXqbXNC
	R0vcJ+HNmjjfJqhwpgOIb9XIX9lnWIP/A2CSRVyAiN9KorKWjIcHKTQvaCDcuIyJH7z39x6RsQP
	VLAVMCQdJqnItPOhCnHC6ZAyYvhZxJj4e7RXpTP4VTuLYyUtOKRy2eOAM9txFYkbVZQXsLoJ0xA
	==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr403181775e9.8.1798556717541;
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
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
Subject: [PATCH v2 0/2] kho: compatible string and warning for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:03 +0200
Message-ID: <20261229150506.1644-1-kazuruuni@gmail.com>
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

v1 restored the old property name. Mike pointed out that the rename
should have changed the compatible string, so v2 does that and keeps
the new name.

Patch 1 changes KHO_FDT_COMPATIBLE to "kho-v5".
Patch 2 prints a warning when linux,kho-fdt is present without
linux,kho-bootmem. On arm64 that case returns before the compatible
string is checked.

v7.4 was released with "kho-v4". With patch 1, a live update between
v7.4 and a patched kernel is refused in both directions, although the
two use the same property name. The same is true on x86 between v7.3
and a patched kernel, which works today.

Tested on v7.4 with the liveupdate selftest luo_kexec_simple, on QEMU
arm64 (virt, TCG) and x86_64 (KVM), three runs each:

  arm64   v7.4 + v2 -> v7.4 + v2   state retrieved
  arm64   v7.3.8    -> v7.4 + v2   not retrieved, new warning
  arm64   v7.4 + v2 -> v7.3.8      not retrieved, no message
  arm64   v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  arm64   v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"
  x86_64  v7.4 + v2 -> v7.4 + v2   state retrieved
  x86_64  v7.3.9    -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.3.9      refused, "incompatible with 'kho-v4'"
  x86_64  v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"

Both patches also apply to mainline ec4bfec84a86 and build there without
warnings. Patched mainline to itself, and v7.4 to patched mainline, give
the same results on both architectures, as does v7.3.8 to patched
mainline on arm64. Not tested on real hardware or riscv.

v7.3 itself is unchanged, so an update from a patched kernel back to
v7.3 on arm64 still loses the state without a message.

v1: https://lore.kernel.org/all/20261216102159.1434-1-kazuruuni@gmail.com/

Seke Kazuru (2):
  kho: bump the compatible string for the bootmem rename
  of/fdt: warn when KHO data comes without its boot memory range

 include/linux/kho/abi/kexec_handover.h | 6 +++---
 drivers/of/fdt.c                       | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)
