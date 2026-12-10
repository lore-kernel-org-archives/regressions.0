Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899621;
	b=G5Bskam0AY76Rdeocy9f2w2c+YzpBAOJYwxI4GiporjpKX0X7989iAqIiPGMEP8TKii0
	 V3VLiMARJGYsUIiNgeAUpLoZwAE7NBpdUfuuyAC3Dkn/IaO6EEjWAj67spadakqMjPYEu
	 U2NgLRfsVCVG8W+xF1Wk8st0aBilNI3mVc941DmBVBbr8JTSbtwycXMqnXtxwnbaAl74K
	 x/laGYgUhQLWXzpvGJUbL/wRgmgKkDeC2e7cypGCoucTKBZ2omun20sffnYg2JlMcLvIJ
	 PBmR+GkBHRZxKCheJzjNHcbEN4cM+wpTIWdKIBmpR2VmlUCE+tQb1G2OQNJC5ScjUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
	b=h+aoAi1/s9Etgn+G39ucnZ4YG4nyFWiO7jnJtMT+NqUX76D/pDFrBrmlL3H0DaqkPZzV
	 gkWoIZe4Lt9xuFH/feT01ciAAuaYn+7O2JSfn88KeHIh2NIuqFtUs6czuKwxMhKUXKvT7
	 09CszLDK7dUTdYSESaM4fT/72v6pfr3DuJErG4wIR3WDaYnQEudJ2jg06lxmmIj3i4MFi
	 tf57wPJJw/59XayXskS2nkyDQYpRqJsCZGfwMkVqb3J9QEpKtwVKtUNp4Vm4TrhOQF8WY
	 ALpFg4jCtaz0d2q1RHbvsL1I5UmfZtxKB1yR3ErLAdeAhIfLzCnZiBfLJRN3vu/h0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxuTSkQw;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9AB606A31D
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 10:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxuTSkQw
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1184678a91.3
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 02:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899620; x=1797504420; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=LxuTSkQwsNL3p0LF4nMFpLrrMCO+b36YycLwLNx5WNFx8KZg7LFeNPh/ICKDnQ2TnO
         iczoAauKoZu6MhaxBxEImOJBEI3NVWN/gg0j/KOpx/5H51M7tGQa0rgusRSiR/Ziw5xy
         GywooBtATPwE6UBpUQtD8adi//pOig62ChcfBSNZQcvHazO9maXJmQb/SCF/FJ5E4+yu
         BTN9Id0vf/5qbV5BDiMYFjsJ3Ahy17nMUxdHEfSMpyZLlzDevSvvPUeZtIVCpIIH73f1
         KLfDjuyBcatq5hlD3phxzT+3VMrBw4Tig87DdKVkrZ7WFBVPjmUl34XtkrfihWvEd7kv
         mBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899620; x=1797504420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=CudqK/POm4JwlF+ra/yvTJjXOYXbJPtAE5md6IjswxNUZAwFErqtLwaad10G6jJ3a4
         JZq6p7wCRyf4mvD7fsFoCqHBIKG77BQZ7bOOCvayDeiFt/jJKDCS1ORlwevyLobsTMuo
         IjSCLgsQgrj6q8KvvDrKzupyF127J5FXUYabrgppGgVQjdV2akX/RW905cRE8KU7KDvf
         4k4GdIvF1XEF5QksgWlN9vs2v9OWE/EWH1T1gCUIsnmfXKreX0pnXHseFasMFBqULX9A
         Tu9bESx7n6tlpE1r7jRUZQr/PpnDMfP+HDoXaHTvrWKJNyn5TdzPPAniXVxBWdvAK4bi
         x4Yw==
X-Forwarded-Encrypted: i=1; AL+hErF71KXO45EGmuT0ntBxFdS6JGEJeYAJvgJRgxWzIDiKAfoJ+YSwgOGTbmxmrsPFm63LExNAdnwCNWfr5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFFoe40CzPnDHXHnv+WYLih+9t/TYRYehpGDn4S+5NpGud4IhW3
	ZgJCIWmvas/hnuPAcP64+PU7TutBvvUQEP9N3aS2Yn7zxC3bgu/1MuME
X-Gm-Gg: AZFdTZfrVNP3VvANxXRV/fGUJNb3il3zzoIcZokhniETGs2TCQ3//z0W495kcuDtqFm
	Jum0xgwXMv/8mwuaYVpBuDL4npdXXe69DBw4w/ZCniqhsIZT1dts5IFysaV+wT5p+xdi6uXZesM
	bTpaQVPbDG5Xfdap0rcQ35L0mWsV3JbrZis5RVuuWZ9w1Cjp8JErlrAzQi5nQJvEMcnNBdNnTpS
	sjXHJuRB3xVaYFSqbRnVIn2WxJvMxe15Bz1IeQ/1okvYZcGJxy38ThlAgw2xtlzpZ5j2NpD+wj+
	RACkX33FZJtksvh0sOqBpaSlkFJ1bE3v7Ortbfc5gyycr5ZkGt4mv/LkWua25kwiWJacFCBT850
	cuGY6ca+5Rj9Nk6ItJ0UzHQlBN6jF1sOAhY+/G6+8kF9t1spMjSbsnWIToMazTgfHs3Vdms/C2n
	uxDPNW1xj44HWAWMvoeX+zj3mWghXPpVfkLerAGKa5TLkzeAcWOgRGKd3gkO9gRYRIEEgpQwRWC
	joJb1IlbGDuN299MOgmEcdXlv8GhgG0V/UnekSvg7xESbml+BCNShueCW7vLWgVDYpPjAI4IV1l
	NeiCzDhSlwDg85LFWn28BAOZinkHNBVHnBIrSD+Va9W5JYyvdzABuJCHD0KxfVduRETE/FeMO2h
	M2n/B7YNgQ2g9KOod
X-Received: by 2002:a17:90b:562f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b86f596ff6mr5094674a91.19.1796899620027;
        Thu, 10 Dec 2026 02:47:00 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a055f9casm2932479a91.14.2026.12.10.02.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:46:59 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: David Crawshaw <david@exe.dev>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 18:46:20 +0800
Message-ID: <20261210104620.2316004-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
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

I ran v2 on v7.4-rc6 in QEMU (TCG, 2 CPUs) on x86_64 (q35) and ARM32
(ast2600-evb, Cortex-A7), with the same kernel config as for v1.

Passes out of 50 runs of write_extend_eof_test (v2 version) per kernel,
"base" being v7.4-rc6 without the series:

                                       x86_64          ARM32
                                       base   v2       base   v2
  extend_beside_writeback              0      50       0      50
  extend_beside_writeback_multipage    50     50       50     50
  each of the five older cases         50     50       50     50

None of these 200 runs hung. On the v1 kernel (not in the table),
extend_beside_writeback_multipage is terminated by the harness
timeout on both architectures (one run each) while the other cases
pass, so the new case does catch the v1 deadlock.

The big_writes reproducer from my v1 reply (two dirty pages, EOF in
page 1, sync_file_range() against pwrite() past EOF) now runs 5 of 5
runs of 15 s to the end on v2 on both architectures (about 10,400
writes per run on x86_64, 4,600 on ARM32); v1 hung there.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU

--
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
