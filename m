Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795650;
	b=e9Z85n/2fotcztUyD8P0CTtnhr0rF2aMtYTNZzD1NZmHRX7RV+hAGBC4ekKloYms0kRw
	 4tKJRfrxJ08l9SKmH0fV2Z1hVEj06lXbzqx96eajp6c83kjI1KEGj9YrMXvECXGmHKUG5
	 cv/yJM2EKbU+jhezDnf1+Lv94D9Y6QmGxMPN0BN1BhOu2D6dQ0K80yzngPOyyd02SFZ5C
	 k2FIaeGeOsdUwXrFMOFOvhamj/VM4iRP2E7ht1aHwlcHOsTnK6F84DOQcF0jbfyy58ODt
	 qwXoS8kThKvBWFDKXuu2OVHsidhYnX76ZViY4CHRFe3T8MSAeg8gLO2NMtRVOSopu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
	b=UcFbhwnWjh94Kr5S4e9ibj9vi4btwKkCGlCpKQ+CNEDYjq8MzG1IUFBwFAyI0fSkljun
	 bSQCwnVUyi5q4RExnxHT+qQLm3Xapy/z74m66D2R7x9QYHoag1opIeUJ/z5SnRoUGr0Gq
	 0Wo936P3NbXA7CGWlz4hYzbYqMmOcjOvLrY89YqHp3yegJJVwncOsWIsWKFxunz+BfNVh
	 1iLM+6HWjDixKigYrcEBwpThQC1NwwuIS45wrBBKw8I+A1ZDxkTGXAOTIqALTNH+VXq49
	 AqXxc6JL5nzmiNip7vQSILrxxsZw7Ff/XVzz4YrjT2vStVw3EAMENb0hIXzURzPNN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9eh0+Qr;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B18606A337
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B18606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9eh0+Qr
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92106d5371dso30197566d6.1
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 11:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795649; x=1798400449; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=b9eh0+Qr1A4Zm+NaNuKygqJC1+BYmGI63zb6kILwq+5MJao+S2maurjWOdB4oWvcUe
         lpPA7lGuOqxTB8atoNdEcIZOHAKvkOVP5iZH16dhKBt/ILKER+d/ZeHJO7j+fVZGi0gM
         iQRhBSZMe8dmy75Cz2eh//57xKDUoy9pAFJix44FWnbkV7D4NKqqSDqyluzAwBrOfH/C
         uRkBV7XG231L6y3v/8T3I5JHGJzsvhvKtJbdLMhdQdezq71bbDZEunJnNCSpwxpGTgYf
         yEovdLzud7TTFzWf+5eXIkZ5xoh+w0GL5c0LQCA6Bhx+mdiBYeNFOo1RRJ7YKxEMNAvd
         3lbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795649; x=1798400449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=zESkPitrTiO78MCbTf3ljIIwjwE5SLkzhtlpja/rzt163+ZKx+c7XvsxjbLxx2lOcP
         OgAXGjU9ojtEzA6gECbTzRMqOdDctbLg9L3+ZoZkQCMQD1n1kHd3Zs22qQrgmlcm9/M2
         Fb6Hwzy1ejdTyw8PK2r6LZgdSiRDSwhIVn5UxeW23H/VLs1R+bZAaDq33uqRxOXE5p2j
         wZ9G94mfUo72/QZFIa5F/zmg/WvJGSovn/AlJcYb1s2oqAidflI1KmfIBXSpyo3pDPZI
         iUmSCflldcza1Sa7mtq0OH5K7M/0SgGivLb3RR4NPoOgHbeRpR5KjLl1jqRV7lAm3ruU
         joFA==
X-Forwarded-Encrypted: i=1; AL+hErGvjVH6Sf+ycZV2nc2zq2Wy8DubLtGhVJgnpHtVG75xCJxvxItOdiv4z6ves+s50L9nDgdkefNvfkPuuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEA/md6V0Drc/MtTDV0CTO9IMpv47dqEcYaLa2ICvA0zRLG+pTP
	x6fUsSH+zX/muzVk7tJfcW7JKNING1ytbDMmoUCvI7WkshAWVEWntets
X-Gm-Gg: AZFdTZdAkihLiC54Wb0xaXG9oiYTMZzQWUD1vvxcI0AewpXZ0Vp19XX/ka/m4Ppfs7L
	H/SCut+2/Bo946PiD+/zvI54ADPYOH+aoRgiTp86MWCVHe3O9n3OqqsLNdkmtNBl9vAP1wihQqr
	qZd5grDhFbjtyY7h1ucON0mcxhm4Nt42sOXVQGDCfKsExFlRZmN5AAo4GSZSccmZrozzBDi1lOk
	xskOW1pX/f9K+fit8yusmioVCnuAOgt+APa3le54YBzv6KlY5GlSPT/zmEkNzku1RIrrgkyHB4H
	xwQKgD2GPmdG8RA/3Vk9Xgdp5A0XguMb3wYU9e3mxUJfRyiURgPYaW+3UmvF/IdiDFXIjPCAY4N
	/wIw6LmSJRpRdy5pKGLJ6ZmS8dbpyUZn+byKPKsNmm3oATEZJ8gCq4fnTShFuFtCJ6XvhOnG/Ht
	3IxK+GLAJHLf3TuOG56g7eMGh4KSacrntghZMVY5ibKInIKWsKGmIm+yVEYV2b1cATOJYeGBQt4
	TljXX0lk/FLIXxJxfumK0eFviKMzesU9dSzm6k3CpMp7kYkBxtDM/kGKziEWIm/W6iQp/1nZEwB
	6VWJ4oW0RbLRIpFx4Kd8qlyaKMcLFywNU5cel9nQqCCp7ntLE9JSQ9r3A1LuzwYL7XP0QYegjCn
	HSGno+CWEztzZ8h/SewWDvdGxAw==
X-Received: by 2002:ad4:5fc7:0:b0:924:877c:19b4 with SMTP id 6a1803df08f44-924877c1d2amr29385826d6.25.1797795648719;
        Sun, 20 Dec 2026 11:40:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm38103816d6.36.2026.12.20.11.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:47 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 22:40:36 +0300
Message-ID: <20261220194038.58967-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

An SEV-SNP guest can take a reserved-bit NPF with PFERR_GUEST_ENC_MASK
set, e.g. for an encrypted access to a GPA whose MMIO SPTE was installed
via a shared access.  Reserved-bit NPFs are MMIO faults and emulated MMIO
is shared-only; translating PFERR_GUEST_ENC_MASK to
PFERR_PRIVATE_ACCESS for such a fault would hit
KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault().
Do not mark reserved-bit NPFs private.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..be43c6ece2c8 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,11 +2039,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 			return 1;
 
-		if (nrips && svm->vmcb->control.next_rip &&
+		if (!r && nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 			trace_kvm_fast_mmio(gpa);
 			return kvm_skip_emulated_instruction(vcpu);
@@ -2062,7 +2064,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 			error_code &= ~PFERR_USER_MASK;
 	}
 
-	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK))
+	/*
+	 * Reserved-bit #NPFs are MMIO faults, and emulated MMIO is
+	 * shared-only.  Do not mark them private even if the guest used an
+	 * encrypted (C-bit=1) access, i.e. even if PFERR_GUEST_ENC_MASK is
+	 * set; doing so would trip KVM_BUG_ON() in kvm_mmu_page_fault().
+	 */
+	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK) &&
+	    !(error_code & PFERR_RSVD_MASK))
 		error_code |= PFERR_PRIVATE_ACCESS;
 
 	trace_kvm_page_fault(vcpu, gpa, error_code);
-- 
2.43.0

