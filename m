Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786752;
	b=NCBK+H+GEf5WhnDwTsjy8XK3EsUBQI7EOYUfwxyxk+3vHb5zh6Wfirf+70pvypnKvb0k
	 lYxVTrEew4MSXVEyle8uhLh4Q6mGhhhGezm+a6zlamoHKCgPBpB7cG7ZmYWTXUSsDR+zn
	 dBuJeGTAc48efvsQngdVBu1lV/UHM97rqaQyBbBCmE0clL19tHEFjBCpfuxoUiTIQuGlG
	 pisSzPGqXVdX4qxvvG5H3upE1BnZ44YgQtSia942TvuHJ9T0i8JT2PrfOrS1Vc0TEzMoB
	 cX1guTp4+DSeObl+7AcT6RAZm+JScKiQIBYHesSUnqbW4vN+IkMUpK2q0E1MmKz4wwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
	b=XXX2HPZaq5kVDRvCbbdwe63+7die0eb2HFj8teMGryw5Q1BBNFW4aruSp0UQcI9ei7je
	 E/I05ZPsTLpNQVK0aWFnk65RfDNIizC8+UNE5JIh4AjqrppLDb36B5gF0vMXDs3YlzxYl
	 RDb+3CR4OFuVz0xsv3DCXNV67KnYXldcIAAkKFmEikjtfOuQoDPq7vaDqm88I3mUSgaja
	 N7FQtAZsEUTpgW6ZzQldwHSfORd1o1WCoC/hVKdXLvHA7Pzm6PzWL7oL3oEvUCrQg3pMG
	 naVIPSdvXeTUI4NA/ZXXmYUxdrrDwl1W1Fvo+7uJ/f3ZlLx8ZFCRNZ2/vJioPvO49FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfmmEqOT;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81335606A31A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 17:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81335606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfmmEqOT
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55f5dd35dd8so36082091cf.2
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 09:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786751; x=1798391551; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
        b=JfmmEqOT0q8/93ZrmdKmGQ+K5goTShpbhb1/qGI0ZzxQhuBTZnhMsx0Zfm3Z6tC1PL
         FyhJNz/XudhLdidJ+sKJXjf8uPBEBj8qofAgPZAbeDVKAGpUShU0ipwzeQqqqKBZO4SV
         mg8ipOUw/+kK99MERSoIH3WwnsmXIVHA8eSasPwCr2To9AGPf+F9VEFyaUmy086Z2IIK
         Um/1dpUQOo5v3ItD54gaqtN2ra0P73r2CEqER+ISYbXS4WpcGBkJ9h4ErIKKSjKDQkdh
         Esk61i+waWkADdfD/A5TbIXypu0mRxFC9jNLCbMcSnoJ1+KFtb+4QYW1X68oRCpkZjRS
         Zdmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786751; x=1798391551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
        b=pbk9kjcU2CMLyp8HSgKmfn6ewOphDZw8ud6/T9Ue6hypWUeWpYMuALsZ33hUToPrE5
         etjFgHKMgPCTfBCckk1/ldFiCA945zE5h1oATWetSGpwn7YiwYaoHTTMX1T/JT2x1HpE
         Nn7Dj6qKv9BKla2sCVxiaTTygK166hgLhVazamrnxie2JnkIbmLJHEi+mJFWGCzYJimQ
         B2e87L26IPGCvQ5MUjrZa8pNc5DK+KikDOnqBHCW+hTtMAuJwQu1Gm1/9dQbF3cIZ4Ql
         z0eeyCMoe9eloRXZYA8DmjT/AQumjuWislHAPSah9hHmBVg6zeXI3eX+K+zVRnotb22+
         6+Rg==
X-Forwarded-Encrypted: i=1; AL+hErEe0zaOFfgbsooX56FVbFPslTEZsDcHf7KojHYkb9waj+GwStW71+USsQZNEw4RuISn2FS9EDnpY6KMmQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaD3qI3b2OJEQmry6UE2kfl5QVzRoJC2zJv7aIm2jm76qQkpEr
	/3r+DCq0C3bJcu22xsyR4aLeVNqmGA0/0U1QGJdGHHxS8G6R9WFxWLL6
X-Gm-Gg: AZFdTZdytVHrMIUMImf8DyYecLF3Mui4I4tqMz2OJJ/xfPUcLSM8/5Jhl1TIALFJyGE
	+rLtOWlVza94krWXw6gqQSeh0qHfqu5oHzvOHBYPfM9AdnQ23452SuNPcEOcUmAmtRW7YCa4Pul
	+9aoi2eD01B8hT2l9AN6kO5sVZZRGR2rKK6J1sRsuoaOw/fFQovJKtGq5NJVK4G/UMkG1TwiwuR
	Lv4jHO1NrTEQGa8mujhftV1HPTX/4MJBeXwvWvQ8yfDtn8xBhgUWz4iffoOgtbHp9HzMMv7mR30
	GM4PEhh+YL7x7JkQ7pMNs14fWQYsxy+c8oTlT5EnhXmDfCiInTMgsMUd81i2cLR6Qg9W+EhkyJ3
	5glKdAMVprdlA46kmUhsumx1xYfreb8gUTCx+JsbFpzNttOi5yXla/mMzytdOCtILCQJZaIU6MR
	xmfmkaE1zu6ieZHoq199rDqqhUHdyk++8cro7j10iAiVEhnjNJRqeX/ZmyTW8f4HK4njj4i5Gc1
	y3IfGRDZ0gzrW7tpmQ45+3mkJ/HtxSGc2VfntcfrFcd5+h3tqDG2HRoGuc6Zc5dAdB1cZapMAmi
	8dblYAOfuUcyTi/bgP7wRwyNqFESo7hBSAA3nqJENuT0e/I5KSzlbvc8ibWM6uQixGby3eHoxlv
	Xf5X/idckOWu1jH3+9j05HDlItfk=
X-Received: by 2002:ac8:5981:0:b0:560:7dc1:c2ba with SMTP id d75a77b69052e-5607dc1c35bmr19687951cf.70.1797786751597;
        Sun, 20 Dec 2026 09:12:31 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19463566d6.16.2026.12.20.09.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:31 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v2 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 20:12:25 +0300
Message-ID: <20261220171229.35156-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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
Sashiko review: https://sashiko.dev/#/patchset/20261220144818.1169-1-ndokutovich@gmail.com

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
QEMU/KVM on an Intel i7-8700K host; the fixed build (3d9150f70dd5) also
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

 arch/x86/kvm/svm/svm.c                        |   8 +-
 arch/x86/kvm/vmx/vmx.c                        |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 4 files changed, 186 insertions(+), 7 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

-- 
2.43.0

