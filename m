Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063260;
	b=5qC9sYuBMitk8TNYvVJiVhBF9JliDYG4cKjzNF7Xrrn7QyUfzHEpCG4qxBS6YCUHuW8G
	 Nl4+6NYcunv36LVvfI4Y2aSUDZmquZI4UHAolIEVekBQmM30l9VZtlraqELha9fZKkzA+
	 37YzSO0pd7KaydYoBOmuhKKg0WGscUzk6wxwf3lR8kXrF1RvCjxrIcm/0Vees0SIhcQJ9
	 IUT/nHMCv6j8LkQRGw6GFXoUTdsgua+RDDyq5X+ZkghpjLFoKBl5ZCaXs5zMPvvozrJKW
	 lSWs/VcgllHjP3JwiWf9PViwzwb8+Zv09Uk+bJzyrJOLNdRDXFVa+zlz1mBV0m9wWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
	b=QnuW3ck7Rqm2yzhcJxIIEzDbPCnGSF8q18Zcb9YxMR6tg9AhcwxCH76TWLate5I9L9cB
	 PQvtL1AYENeVE6f62K+enkLCp13bxbeCV8TRJ1WYPBLyqQWB5yvq2Y5eBSUURfK2SqRkt
	 NizeDprR9Die1eKYcUcYFAjkdpHpXRoLS9PODf1HT6BGH7w4dTC/aYcwC9jyNMwiamEUU
	 J8O5rlR2I/IT3bRMsabicv0/PS2xZA+STpNP3Qko++RijLnzhoszWLBjd7tgZXJ8WCUTX
	 qbhXlryXsslpZil4YqPqH46SWkIWpc+YCVqwNLHOohbCKgHXf+vMl51orSqFQSy7fww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awmVggZC;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D580606A334
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 22:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D580606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awmVggZC
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93a40a9a01aso317616485a.0
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 14:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063259; x=1798668059; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
        b=awmVggZCnYfBupYjTD9WWj8IXeUqS1CPRki6PFSTA6+Cv16e10uiJ4M/b3+mVZRzpF
         5inOeZPfeKZAnJXdDlt+P4+BNBd42gYog9osurU2RgswQDdyC5q3e0UbN3JEubMvj3xq
         CJbQbgxmIu5T5PsPYFebkMCVprtY5+saeNnopDAoYpBahocfhJbRZOvqfEYerRVHq+uw
         H+lJQmg0gsVM7kl3+ZbMvt7ROvjSnEulSmLsb4Xh0tMqBf82s7FEn1H14nvz23VbnY/M
         kccC4MHvFIHYnG9WiaTprq0WaOLnhAfyGySt5oNQkuaQrMV3TAZnj1fQtQMzULC8oK6j
         GwrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063259; x=1798668059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
        b=0NuRtptihxcwxUcQ6QStNa3D2cNALPwYMAs5S02XuCsucEbPHdMMS2raOvYYiql4l9
         ADPTqigH1Aa7ELcHFCyrAUSXKA7CFOqZlDPgJgqyLk2bMrOgtrdSeIRC9XF1k7CSrjW2
         XGyM4Oqxp1japA2twENiFB2qHVp+ch7kzW/E7XXUx4rT7j+Xo2TGXyS6BM0bQmkbwVjn
         AEN5yDUCmjqKjK93Dr2aGAtHmvD9VNPs1eY56gQqUFVHp3yjexy35Ztg49gKG7UTjPHA
         LsFcQHRV9Ve4+Za4R1TBtccq0fMuWEpcxk0Y1qvzZVqWNiR92GN641DMnXOBZ0Sum0hl
         WEoQ==
X-Forwarded-Encrypted: i=1; AL+hErHXANiqjZhrMGr0piiXTVyDnU/nilTscqqkW2MLoDICgJTM1Ja3n1FvcYFoMsgFvrOh1Y6Q+V08a4/TZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFt7nmh2+ksXSxprXfCXv64/MLvBdaJYUkB3c8WInTRTuJRQx6z
	bcxIei842TWTjJYZweURovkIy87/dQYGdip/fZVqV/WWLb0unj6/8U2C
X-Gm-Gg: AZFdTZc36pV39yyV3QkThkrJR+mQbvGS8zyjC36B4tyRLtbbBEh8FGGB8Ps7cMyntGf
	eVdU06ndP6C2jQktVcs8cxZB50H7uMZvXkgACPbL8Opq58DJTqE9y2I0anC0Qpc2yp8oJMJRcUX
	9I6vQcZpcpIdjm6i6vQGVUXz5VRF0R7eJIVwqQaPIjFTNTYHR+ABH3ZtG8FNwotn4YW5/670O2v
	GASf8KigXqouNkQyswokuJIbIxqzRvHszf/Yl5GxQNxND5i+tlRo2tniD3+weigDsTmk2HGExBG
	zmXG6ootcc0goleZ7Z93bsZXZyePhPSjGZ49iOhWVabdt/BGxYcxuHrepViK0XQCik1acY1O7nF
	eMA7brkHYBdeu95Br+QltSWDJI77W30G0+IXBgry8qWJcYqXF56WCkHUP2jvN/e+WmDa40zvuz+
	Ue/Uk58i2M8jn7xzddG1fdWLeg/OZWKZtC6Dbl5/Pd6Dp6+8gtd/UM9wMcGB6o7GdCQUHBaVk84
	S7jNaPbBODvC4RSWnZxKolPd3y2WShA+Ez3AVI7Rep7jIU+pUDYIA9FSAsdlcQq7U1Ij+1biEcM
	Xkg1bqpu73dNY9YdvdqxJEURB4PxWhcMNVmBUz+M+GMkCo9EQW/eXunhLWOmb2nO4GgYTulUW8F
	cyFUhcLO6M2MU8v2Rxo4VGQapeA==
X-Received: by 2002:a05:620a:172a:b0:951:54a0:1915 with SMTP id af79cd13be357-9562b842e88mr1217531485a.19.1798063259142;
        Wed, 23 Dec 2026 14:00:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm1105382785a.31.2026.12.23.14.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:00:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Thu, 24 Dec 2026 01:00:52 +0300
Message-ID: <20261223220056.58-1-ndokutovich@gmail.com>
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

The report at
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
shows that a guest can make KVM_RUN loop forever when an EPT misconfig
occurs while the CPU is delivering an event (e.g., the IDT lives in an
MMIO page).  handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, including
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the
guest with the same event pending and takes the same exit again.

Handle X86EMUL_UNHANDLEABLE_VECTORING directly in handle_ept_misconfig()
and npf_interception(): prepare KVM_INTERNAL_ERROR_DELIVERY_EV with
kvm_prepare_event_vectoring_exit() using the fault GPA and return 0,
matching what x86_emulate_instruction() does when it reaches that check.
Other non-zero results keep returning 1.

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same misuse in npf_interception() after
  commit 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to
  the fast MMIO bus") wired up its fast-MMIO path.  Runtime-tested on AMD
  Ryzen 5 7600 bare-metal host with the patched kernel (b1ac9a6291fd
  #26): the #UD subcase exits with KVM_INTERNAL_ERROR_DELIVERY_EV,
  suberror=3, data[0..3]=0x700000060/0x400/0x10000000d/0x700000060
  (SVM_EXIT_NPF) and passes.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  The selftest's external-interrupt subcase
  (guest xAPIC self-IPI) exercises this path and passes on the same AMD
  host: data[0..3]=0x700000200/0x400/0x10000000d/0x700000200.
- Patch 4 (selftest): exercises the guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks DELIVERY_EV, ndata >= 4 and
  data[3] (other fields are diagnostics).  It covers both a hardware
  exception (#UD) and an external interrupt.
- SEV/SEV-ES/SEV-SNP paths are compile-tested only; no SEV-SNP host
  was available.

Changes in v4:
- Patches 1 and 2: on X86EMUL_UNHANDLEABLE_VECTORING, call
  kvm_prepare_event_vectoring_exit(vcpu, gpa) and return 0 directly
  instead of falling through to kvm_mmu_page_fault().  This restores the
  pre-commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
  check_emulate_instruction()") VMX behavior and keeps vectoring faults
  away from the MMIO/stale-SPTE paths; patch 2 no longer falls through to
  kvm_mmu_page_fault() and drops the v3 SEV-SNP PFERR_PRIVATE_ACCESS
  guard.
- Patches 1-3: drop Cc: stable per review feedback (not stable
  material).  Drop the patch 3 backport note.
- Patch 4: add an external-interrupt subcase using guest xAPIC self-IPI
  and drop vendor-specific data[0..2] assertions (Sashiko low review).

Changes in v3:
- Patch 2: do not set PFERR_PRIVATE_ACCESS for reserved-bit #NPFs on
  SEV-SNP.  An encrypted access (PFERR_GUEST_ENC_MASK) to a GPA with an
  MMIO SPTE installed via a shared access would otherwise reach
  KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault()
  through the fallthrough (Sashiko High review of v2).

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault(); active MMIO SPTEs reach the
  emulator, which prepares the delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

Link: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220171229.35156-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220194038.58967-1-ndokutovich@gmail.com/
Link: https://sashiko.dev/#/patchset/20261220194038.58967-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring
  error in check_emulate_instruction()")
  (added X86EMUL_UNHANDLEABLE_VECTORING to the pre-existing
  handle_ept_misconfig() pre-check).
- Patch 2: Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited
  writes to the fast MMIO bus")
  (v7.0 fast-MMIO caller; before it npf_interception() did not call
  svm_check_emulate_instruction()).
- Patch 3: Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring
  error in check_emulate_instruction()")
  (v6.14 TYPE_MASK predicate).
Patch 3 fixes the SVM predicate used by patch 2's vectoring check; take
patch 2 before patch 3.

Tested on base d36794e01533.  The Intel VMX logs below are from the
earlier commit 8bf5614ff01b ("KVM: selftests: Test EPT misconfig/NPF
during event vectoring") #15 build with the original 1-case selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060,
  ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS, PROBE_RC=0

Runtime-tested on an AMD Ryzen 5 7600 bare-metal host with the patched
commit b1ac9a6291fd ("KVM: selftests: Test EPT misconfig/NPF during
event vectoring") #26 and the 2-case selftest (KVM_AMD built-in):
- #UD: suberror=3 ndata=5 data[0..3]=0x700000060/0x400/0x10000000d/
  0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS
- external interrupt: suberror=3 ndata=5 data[0..3]=0x700000200/0x400/
  0x10000000d/0x700000200, ok 2
  EPT_MISCONFIG_VECTORING_EXT_IRQ_RESULT=PASS, EXIT=0
- SEV/SEV-ES/SEV-SNP remain compile-tested only (no SEV-SNP host).

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |  10 +-
 arch/x86/kvm/vmx/vmx.c                        |  11 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 191 ++++++++++++++++++
 4 files changed, 208 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c


base-commit: d36794e015336c3d3a3778e05a34d58dc3a0ebf6
-- 
2.43.0

