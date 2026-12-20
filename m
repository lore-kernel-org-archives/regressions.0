Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795644;
	b=2t1UBsikC+k6g+T2GC2eCLnLFJj8i6r/kkFx9ilcAmNtwz5GCo8X2WY9ChKn8nVdTsml
	 dHv9xNvdgxKjH1jbucP+cH/hWzwgrx05xx2RV0ikUngN3ug53nDdf6CNNysQSm7TUSim6
	 pPCsorqNt9Y/KncwAvF5QgYBxp5b6745pKMFISqz/Jx6yvEO/r6UF9om8KPzpEzwlhE8X
	 /V9wfM2DOSLe3fmtI7OwN/n6lLaeWCuSkUvJ82Hn4U3ErYXAvPvp1/adGMS/17zA4wjJP
	 b84xy0zpOW4jrGeOV+eLnWlA08Xq+R99ds//66+MzBE67gume6ut/p9DGfERlaTFk+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
	b=ttrY0R9XRhsdsuo97mgR5t03MX0RKWAj+TGyWiYJxHe565xhyc2snFWNLjyoeYlKAaHW
	 YmRjs7rcpzgp/wM/ltLHzxaA2yHA87pGhytf7Hj0fZFmhTs9bXkEhk66XnlG0pK27Jcae
	 wM6nmEaNha3h0sFcsUo8RhKt+Y3SERmkvZ50IZ4q3KYUTP53PDedAgbQ8ahY+NIZYDX9m
	 ERiobazSrhVq9WK6A5pne3AXWHEnuQtB8waOPEDrlE6psPjxbfovzv94/EPdLqaOOCui6
	 bUJ4PDRfwI0GPTP0pZVnEqzHDkZluOSRQ94YC1r/8FRpQB/epqwEe6YOZq9mm2ZP6lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExWad7W5;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E0D606A333
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 19:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E0D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExWad7W5
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56073bddeb9so10316691cf.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 11:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795643; x=1798400443; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
        b=ExWad7W5RjnQ7ERta1syWXyo9vbpZTjf5AO4fcsAJg4Oumn70CYfj1I/P10yfwR1y4
         TvSchAk3BkDkjRQ8ggiFqMnGqYQxng0CZSSYPvnMdGJc5XUjKneccoBzrwGyhCQ9+soE
         sl8BjqmIPs1J7Ym+XjaBkI7+jIUyhLOOO5Wm+f3oGAzgjZxoD/a1DH3tW5MpmKS40Nrl
         Uu38eXAD0MI61dGt4eV5C2cc94Xyejx4aXnAhP0T1TVmJU7k+CP0fd/aUlzl6T+uwTXf
         kIEk346su0i10ng22wL3HSRbXvrSUAjK/bz8eoBvEtCZGSfIyKB6/oNnBPlRDgTfcleh
         EwEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795643; x=1798400443;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
        b=m4Jdkhc+aXVs15skZGkQm/jA17PJIdICQnlqVK/FSDlCVAreqjzQj6F1/u/AIF+/88
         1Rgm7BVFnLWGWNFu3u+ff8vqikht4gNOO73oA3BPv/sls7fDNRVHRSFXuWaYbbyG7nCq
         jhe5NVong0k1clyaiFyFKLs8VDgjicIexKshZctcPzQlLpjfn56IQJvxXg2UskY2LpC2
         CykxmAwBHQDh0g4XMiNu5TFczVFXqZ529Slh3Yh/Ptv2sLTeAr0v9BGS4IMY/V8hT5do
         lnkZIEa76CwpNBnf27C6kKqX7fc/DhxFnZ3SP/x0G7yvGzBahiXCazT2pGAQXuQQF+lf
         w/Ig==
X-Forwarded-Encrypted: i=1; AL+hErH3bib53KzAnqaYNgeVLrPX6cetwJKfOH3opca1ftVNAb3bbFxW1C/FxmQt+0lJIjKUJ7CWLL+N1XYbmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGIaQUr/ZNDXF/tpLZEykJzFx9wzVC7ppCsXcZenyBse7Hv3wTR
	YT8vB+m9SmTl6IEq3HCqzw/tgE8EQ+WVlk2RrrjMWuxSfGUYdyo2R7bR
X-Gm-Gg: AZFdTZd0B6ctVrbQJvtqanSqrkje1jkkLXgTNabGCec+J9PvhEO6j4LQbDo3pAX+H/N
	j2GEH7AJjNXeHxYVbjc97GeUrM92iAK4Jz0vJA7z8AAhia+AeLuJ9MPYPArqQ3VLObemvlWwQ8N
	rw23GZO4Rjqd7DgaW3hrLcS3eK8K+HIlp6NLLLrXeB7ETvo6CWcXTrJWB6lZ/orRbdu4TrYryPB
	qBTDNN+7LQGHOEeM37EOXG95319EGa9wxXHZzejVan7DsBwAUf96s1kpeLPLB/fZVa63u6jplcd
	dbEix7miSBRFZyPT3xixaPVzHU7ucIETeTPpfp58O9h7cu716R7VBI1DKo9HCLpT+dyCWk8vVvn
	t4pnlJEm2qN6wHrdOlBQ1vEjir6R5FXjNNkUor4rn3UMfDsy9YzKMCUnbO5MSWsryEykH7LquZJ
	NDMtU3Z0gTP9BoUFvnu7eL8QQCen4tXB/g+BPPoJrhWAwZLI5kTX8EJSGea/AdypgWqoxNDD/NI
	TdT4KHhbVPWTcVnW5/mR2TldbOV5JvUsLwzSm7SizYR0JwoZQA9H841nwfKJbzyThW8R8Ssuwf+
	NU7uXSjzA1VZ1JtpPeqKPS7tC+3dZLYq8x4CZF540LEi6AyGPuCgmV5Aea7eHkCLk8Ovr8hp77/
	MD68cniurO+GUANlfcnjkfTwZrsM=
X-Received: by 2002:a05:622a:120a:b0:55d:360c:a4ba with SMTP id d75a77b69052e-5606a4bf46amr75876351cf.2.1797795642357;
        Sun, 20 Dec 2026 11:40:42 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm46295571cf.2.2026.12.20.11.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:41 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v3 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 22:40:34 +0300
Message-ID: <20261220194038.58967-1-ndokutovich@gmail.com>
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

Sending v3 shortly after v2 to address a potential regression introduced
by v2's patch 2/4 (SEV-SNP), identified during Sashiko review.

The report at
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
shows that a guest can make KVM_RUN loop forever when an EPT misconfig
occurs while the CPU is delivering an event (e.g., the IDT lives in an
MMIO page).  handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, including
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the
guest with the same event pending and takes the same exit again.

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same enum-as-boolean misuse in npf_interception()
  after 01cde4eaaecaf wired up its fast-MMIO path.  Code inspection and
  compile-tested with CONFIG_KVM_AMD=y; not runtime-tested.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  Compile-tested only; not separately exercised by
  this #UD selftest.
- Patch 4 (selftest): exercises the same guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks the hardware exit info.

I don't have access to an AMD host, so independent SVM runtime testing
would be appreciated.

Changes in v3:
- Patch 2: do not set PFERR_PRIVATE_ACCESS for reserved-bit #NPFs on
  SEV-SNP.  An encrypted access (PFERR_GUEST_ENC_MASK) to a GPA with an
  MMIO SPTE installed via a shared access would otherwise reach
  KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault()
  through the new fallthrough (Sashiko High review of v2).  Reserved-bit
  #NPFs are MMIO faults and emulated MMIO is shared-only; the SEV-SNP
  path remains compile-tested only (no AMD/SNP host).

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault().  This lets
  handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first;
  active MMIO SPTEs reach x86_emulate_instruction(), which prepares the
  delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

v1: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
v2: https://lore.kernel.org/all/20261220171229.35156-1-ndokutovich@gmail.com/
Sashiko review (v2): https://sashiko.dev/#/patchset/20261220171229.35156-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes 47ef3ef843c0 (added X86EMUL_UNHANDLEABLE_VECTORING to the
  pre-existing handle_ept_misconfig() pre-check).
- Patch 2: Fixes 01cde4eaaecaf (v7.0 fast-MMIO caller; before it
  npf_interception() did not call svm_check_emulate_instruction()).
- Patch 3: Fixes 7bd7ff99110a (v6.14 TYPE_MASK predicate).
Patches 2 and 3 both touch the SVM fast-MMIO path.  On trees carrying
01cde4eaaecaf, take patch 2 before patch 3; trees without that fast-MMIO
caller (e.g. 6.18.y) can take patch 3 independently.

Tested on base d36794e01533 with KVM and KVM_INTEL built-in, booted under
QEMU/KVM on an Intel i7-8700K host; the fixed build (d4adb5ad9b45) also
compiled with CONFIG_KVM_AMD=y.  For the VMX selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS,
  PROBE_RC=0

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |  17 +-
 arch/x86/kvm/vmx/vmx.c                        |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 4 files changed, 194 insertions(+), 8 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c


base-commit: d36794e015336c3d3a3778e05a34d58dc3a0ebf6
-- 
2.43.0

