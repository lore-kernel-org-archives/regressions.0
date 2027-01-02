Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798908376;
	b=GSJgifnGklggHLMsg/QTaHPsnqt8RPgGja8RVX3H+7zSZm1FypeDD6T9jaHAYKD8rl8v
	 pOnM+ZEJrx+AIJ1RskzKS9jZNsGfzcc0jr+772YJpRB0UpryWD5iuBjSH+i7C31c3uBOr
	 rJAjC/q5ludffT6RsODUfg9pDSBZux6lbKUeLullgSkL/V6Ih3gfnt++0x9T3gCMZRRW2
	 xDRI72u+1aSZdLrX7Cj4Xglr2oGb3yOlYeO1m8TY/Dh3VXL+jxSHv0lgRJR/hRTJhsNf6
	 MX3gTZY1jEBfidsGyc02vap8DlOKc62s+r+Mp/xnefO17wl56i2r/hKce8aWTeYYurQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798908376;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-CO-INDEX;
	bh=cw0NjqP9uMl6D6UbLfD1QUvWYtRpiSSUVWj1/gEsuhc=;
	b=xaZ+Z5crKJtQwxPkPMaZj0DXX5VaZxA4dpAXpXAuG5QEOAp6QqG5ksXvccO9UbkBzm9o
	 2zgq1ytwtd46DXl8Vtaim1A1daBefqb4IgE70F46S9FACKn6eFc2CgK41sjkyIohgAJXl
	 Z9g7XbeX1KrSv708OgaziSselT75DmT1QsNXQiAoXCKYukuNvR+zZl8XyLRJ6BFzv+/M0
	 KhIh3rY1CtussDS6L7aMXoAozPcEjzGpXdXYYCe4E92cWMw3OU2cJp8S41aH184rvRuuM
	 TVYEeT715MkmdXkHNqv1qM0Ub+N81rJMd+TQWdWdVOOG/fDrrlrjzPzCvpyBnpnEFOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krc.cc;
	spf=pass smtp.mailfrom=krc.cc;
	dkim=pass header.d=krc.cc header.i=christoph@krc.cc header.a=rsa-sha256 header.s=20250425-j9c1 header.b=R2OFgThA;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77676606A31F
	for <regressions@lists.linux.dev>; Sat,  2 Jan 2027 16:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77676606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krc.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krc.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=krc.cc header.i=christoph@krc.cc header.a=rsa-sha256 header.s=20250425-j9c1 header.b=R2OFgThA
Received: from smtpauth1.co-bxl (smtpauth1.co-bxl [10.2.0.15])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 2071B11C2;
	Sat,  2 Jan 2027 17:46:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1798908363;
	s=20250425-j9c1; d=krc.cc; i=christoph@krc.cc;
	h=Content-Transfer-Encoding:Content-Type:Subject:From:Cc:To:MIME-Version:Date:Message-ID;
	bh=cw0NjqP9uMl6D6UbLfD1QUvWYtRpiSSUVWj1/gEsuhc=;
	b=R2OFgThAz8WGRAXQMFPUVhCQabAh0eBw7Gf3Oj6H5vRNLnndLuBegMOSu1Wdv+/O
	FIwGKAEBq+HziFFN0Oh5MUycJdl5Jgv0SKE/cztk1sR3KxAbvRFJj6NqiXD+MXN1Z0p
	K6G2hBHNz/Hgs2E7S+C1+cSqn3KvziDrPYrZ3o+7ApZtfW+QS9ENX6LVqGGXMUZYIyl
	bdle/0W//7QGoj4d8UsIGmdcUWiLAINoG/aKRAVCj0zwGIiaSfw0d3QCZuLs7BT8cuS
	YpNWt8Uvf9aBW5t8c9FltHehSvWdwK/M1LYRBMcTNvRpczNbaNv9QvZzZrrA8ODZ/Rl
	ngq8VBhLjw==
Received: by smtp.mailfence.com with ESMTPSA ; Sat, 2 Jan 2027 17:46:02 +0100 (CET)
Message-ID: <ba48d89e-52fb-4f48-ad37-ee484f7a8de5@krc.cc>
Date: Sat, 2 Jan 2027 17:46:03 +0100 (CET)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: regressions@lists.linux.dev, amd-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org, Mario Limonciello <superm1@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>
From: Christoph Krc <christoph@krc.cc>
Subject: [REGRESSION] 7.3.9+: amdgpu NULL deref in dml21_program_dc_pipe after
 "Failed to allocate phantom plane" (RX 9070)
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CO-INDEX: gEoWU8a1W96xT6wMgI9WSbunXS6DiGwzmFwDHbDbz3M=

Hi,

On stable 7.3.x my RX 9070 system panics, or the display freezes, after
amdgpu logs "Failed to allocate phantom plane". The trace matches the one
in Cooper Morgan's patch "drm/amd/display: Remove phantom streams that
have no plane" (amd-gfx, 2026-12-23, Reviewed-by Mario Limonciello on
2026-12-29). That patch does not seem to be applied or queued for stable
yet, so I am reporting the regression so it can be tracked.

System
   GPU:    Sapphire Radeon RX 9070 series, Navi 48 [1002:7550] rev c0,
           subsystem [1da2:e489], VBIOS 113-1E4893U-N8K (DCN 4.0.1)
   Kernel: Fedora 7.3.11-300.fc45.x86_64 (unpatched Fedora build)
   Displays: two 3840x2160 monitors (DP-1, HDMI-A-2)
   Desktop: KDE Plasma 6.8.4 / KWin (Wayland)
   RAM: 128 GB
   Taint: O (vboxdrv, razerkbd/razermouse, btusb/btmtk out-of-tree)

What happened (all on 7.3.11)
   2026-12-25  "Failed to allocate phantom plane" at 05:57. System hung
               hard at ~08:23. No trace survived.
   2026-12-26  "Failed to allocate phantom plane" at 09:00:26. Four seconds
               later amdgpu started logging "Error waiting for INBOX0 HW 
Lock
               Ack", "DMCUB error - collecting diagnostic data" and
               "SMU: No response msg_reg: 12" repeatedly (~1800 lines).
               The display was frozen but the kernel was still alive;
               recovered with SysRq REISUB.
   2027-01-02  Kernel panic while a large C++ build was running. The
               drm_panic QR code was decoded locally; trace below. The first
               lines (the BUG: line) did not fit into the QR code, but
               CR2=0 and RSI=0 show a NULL source in memcpy.

Kernel history on this machine
   7.2.15, 7.3.3 - 7.3.8: ~35 days of uptime, no phantom-plane errors
   7.3.9:                 ~6.5 days of uptime, no phantom-plane errors
   7.3.10:                90 seconds only
   7.3.11:                first errors (see above)
I have not bisected. Because the bug is intermittent, my clean 7.3.9 days
do not rule 7.3.9 out. Per the patch description, the failure became
likely in 7.3.9 with f0844aaa1144 ("mm: kvmalloc: Bail if called with
soft or hard IRQs disabled", upstream 693c2e04e3f1), which stops the
~336 KiB phantom plane allocation from falling back to vmalloc. I have
not verified that analysis myself, and I have not tested the patch yet.

Decoded panic trace (2027-01-02, 7.3.11-300.fc45.x86_64):

  Workqueue: events_unbound commit_work
  RIP: 0010:memcpy+0xc/0x30
  Code: 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 90 90 90 90 90 90 90 
90 90 90 90 90 90 90 90 90 f3 0f 1e fa 66 90 48 89 f8 48 89 d1 <f3> a4 
c3 cc cc cc cc 66 90 66 66 2e 0f 1f 84 00 00 00 00 00 90 90
  RSP: 0018:ffffd1d70c7532e8 EFLAGS: 00010293
  RAX: ffff8a7923604374 RBX: ffffd1d7044c9000 RCX: 0000000000000160
  RDX: 0000000000000160 RSI: 0000000000000000 RDI: ffff8a7923604374
  RBP: 0000000000000000 R08: ffff8a7923604374 R09: ffff8a795bf68000
  R10: ffffd1d700cc1000 R11: 0000000000000001 R12: ffff8a79236034c0
  R13: ffffd1d700cc5a50 R14: ffff8a7923600000 R15: ffffd1d700cc37d0
  CR2: 0000000000000000 CR3: 000000036b297000 CR4: 0000000000f50ef0
  Call Trace:
   <TASK>
   dml21_program_dc_pipe+0x1e6/0x300 [amdgpu]
   dml21_calculate_rq_and_dlg_params.isra.0+0x1f2/0x8e0 [amdgpu]
   dml21_mode_check_and_programming+0x206/0x270 [amdgpu]
   dcn401_validate_bandwidth+0xca/0x230 [amdgpu]
   update_planes_and_stream_state.part.0+0x397/0xa60 [amdgpu]
   update_planes_and_stream_prepare_v3+0x114/0x5d0 [amdgpu]
   dc_update_state_prepare+0x100/0x190 [amdgpu]
   dc_update_state+0x4c/0x80 [amdgpu]
   dc_update_planes_and_stream+0x47/0x70 [amdgpu]
   amdgpu_dm_commit_planes+0x54b/0x1580 [amdgpu]
   amdgpu_dm_atomic_commit_tail+0x756/0xf00 [amdgpu]
   commit_tail+0xb0/0x150
   process_one_work+0x1db/0x3d0
   worker_thread+0x1a6/0x310
   kthread+0xe6/0x120
   ret_from_fork+0x1a3/0x270
   ret_from_fork_asm+0x1a/0x30
   </TASK>
  Kernel panic - not syncing: Fatal exception in interrupt

I can provide the full decoded log, the photo of the panic screen, and the
journal excerpts, and I can test a patched kernel.

#regzbot introduced: 693c2e04e3f1
#regzbot title: amdgpu: NULL deref in dml21_program_dc_pipe after 
phantom plane allocation failure (DCN401)
#regzbot link: https://gitlab.freedesktop.org/drm/amd/-/issues/6307
#regzbot fix: drm/amd/display: Remove phantom streams that have no plane

Thanks,
Christoph
