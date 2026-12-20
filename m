Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786759;
	b=SjNRUTnZNKgzErQ2b3KvEb61WWoOAMVLMQmG+2mvKHzQuAbOzDvO6/eNOphHKdUaXNiM
	 lNoZscD2pXd7LSvuM+EpRc7J5GujnKShpBzdI96Z3Wqe2/6lMaSiJmJTiYfxSrStmgrvE
	 DcBUhuQanwv8JGj5hCCpSHkcaorlvJZ5GI2JFLkCONMAoCZik+XifrqEziAPajV/h1sf0
	 1saEAsPiWCE8lwBgcZDqw8kMhVIut3WAG0dwbPz67EmgcpduwlwV7IQGlBSo8VnqRu3KD
	 PmCDDfyZ2Lz9EV7MQlBjxuFkonvg6pt1736tmakp3orHj1YaxED3pVQstGEBgKRCjUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
	b=X8OrAnEiHkDRbz+Ndcqdch9kL6c5ZoVr6d5p0EDgMTshlCEE80beFtyCp85ezAMvyuqV
	 FiV6uBSxi1MA1uWu1ffKCeF0DtEGNZeclvMo5j6VvfuZ/8K+aXdxcB8qGU/a4w/mVrgpG
	 GCte0GxaC8i9xrfyLuWf/v4+T4arhuF0gLcIeWLCM631yVei/cTetFuOFscCK2kXLc3xd
	 9gDAyklIgtlk+Z2vSobATIRGcpWFhuqJX5PspT2UiTR/m2bvfgsa4IuEw4fvmfEnHDbIs
	 IUhWWuRuC8gpTB1HcTPJZG8s47FZjX84pqnpph6QFaWuWF1Q849jDjr6Ud1C/+1T5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmG3t374;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015B6606A6A6
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015B6606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmG3t374
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d2f3d65dso35808726d6.2
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786757; x=1798391557; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=LmG3t3747C62E9S8FLpEztL+aGcNiucSaTga1uLlHheR8pfMBAewkwFnyEz2Td6/Kb
         wBS/TmlsFJ/9uyMQGRx/6yIQwalyCo4/sd1N0n3Ax4JxPgCe6FEP8Y3ZNuRhsbaH03bv
         5OTM/u6Ynioh8RsJltwnWNYltzHfxM+tpTnx7Y9YstX7e1SNugqeUCExn5Tbt2uwPSlM
         TMPZA6Vj+AqAtVPnUWoq4L6zybO7O9nnCjMSHzz08zamlWMTHBDYqkXQNPvM4wXsnnM9
         TX6vjiloRDwrXDVot6LmDAUkspJypmyje/IxUOlYFA+V6GWpn5G65KiNqeJYpXySlpT8
         1qyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786757; x=1798391557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=UFzvIYgKwHxDpjm8bj4XSAtS00+4jJN1ph5xrvfL/GbrXwQw565tKh206JhCx4VxzN
         cQ1NxPSQu+WX4VjusqHWo+DV8tMmEcH4QxMB4VpfxKjbtxeCo5YD5nLfFxuRJz3pkFFZ
         S446sPJY9lS2xfmlHjBXiPmKP63A248EdB5n+JckdgF5rwOuFjQ/tjn7pOiOASqpgCBH
         n0Mbgz+BN0MHYpsRjWvplBCRks0xhCzRJufEIa3x74sxT4R9GEfjr0KqUtTKpreOw61S
         q8Eyq8EzRjTptyh1WgjvuaZ3QXu2ZBLxHsrtkM9sophFi8sdUA5ZvBIqpClitdcGORUQ
         ogdg==
X-Forwarded-Encrypted: i=1; AL+hErEMLPFf6GPmQSImLHHN11tXeTDR87k8eJl1VxUZtKe6FQFuvUvmETwvq79KugolsiK/fGPSWqbun0FdZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHI/IdEwXgenWz3C+xeuhGaSr8RR4I/yTLfsGblej7nd7Vl9DHw
	vIHcHrN/Y5YC6kX+fz9XW2tysn7tpI8Zw/MC8BOXMRiv+gEiwwkZwVf1
X-Gm-Gg: AZFdTZeA+vM6h7O4tyzmxKzflDEdUJJvAvRQrI3yNjK15ZZOy0u8CgJ3InrD09tAZr/
	UuhspSoSDCDbF/kGAOzGywUMRy6Z5J33GaQ/UStQ5SUFW+BlVunYJZAW7xWMFUpK38VzmT9Igt+
	yhipLANQj/5wLDjChVXnnjQJ1CxjdL1XSi1Z8eD9r6QgyVNAn9Zkds0bTccaevUvd/mNiJ+XiBA
	eSWb+sEESZ/O65IjMndJGsVgjW2oVhHhqnMlPu7OCm/I2neVtNUL2fv+4HGSRju0p6Uc/graV5g
	TzDtQjnSSmJ3NNhHQf30BrhMSZ7AyeavozKjVNjoo9xLz8Qw5hhnwakgN63D+EqDQ32AW7SzAPx
	3LSUgMmzs2ZMaukiK1xkcakxabL6evWdQa2s3qcLR39MNTLV/aQbWEXWhW/oOlI6Ph5unpVCf8i
	SlMM6MmycrgWo+zBNyTFliiih+nWc9y2MnXOQcBrGeMgR7ZFjC8DYM7WXsjDi8jMnnGygFSxbw5
	3M4DMx24+5xmmJqc4wOZr+bVAnF0j2MzhJNEt7Z67R8+1dYCT2vIMYbo3JA718bfpENr4yvrkDv
	XvoMazcF1Mtq7MdVZuX4CV400KfONqxEiqA/zoAQfiCvlLyiZ4EYHHya9KNtSkpJxkB//M0ELBH
	90v8MKSv8j3dXfcZuMzX02Urkww==
X-Received: by 2002:a05:6214:20e6:b0:924:89b6:4025 with SMTP id 6a1803df08f44-92489b64187mr25392256d6.48.1797786757033;
        Sun, 20 Dec 2026 09:12:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19464686d6.16.2026.12.20.09.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:36 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 20:12:27 +0300
Message-ID: <20261220171229.35156-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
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

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..65eff5793220 100644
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
-- 
2.43.0

