Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786760;
	b=WHp31I+jrQ2ir9dv4C/6P7p/1G2jrZtWy5LTOUDgTid/8r5p9Cz/rspQbp9uAo+LsqwG
	 1Csy/RuYg6ekH3jts8ybJY1khVZSfa9yRkx+P+E3OAfMPmi3YFGDkbzFKMhyuMP5sSrWO
	 xn3orp3cyp6dqWWDwg6ix50qYm+WOTUp/AZdRsmBDe/f59/YZiaWe/dOFmvrDfYQTZYNO
	 LwIL3Gceb3xNU+CQLC4ZFPU/uSip0KaEj2N9kDP6c/Iop8loflT5OZFCngp+K+fHhirZh
	 kNxMirT46VjF4CP+8vxq19pL2PedlzscUgznxhz4+k10oncSWHBRCH+/eKG3Ln9eLdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
	b=AWOmrkaOWz85GKYVfMjAVaNt4Aa6Hziad/NH+Pqq2tUtNwDSbQLgbCe43WoAXTF/pXX6
	 p77LUcBLacYTkNbuyigXizEmTy/05XB2jyur7vkAGep4G+s2CWRRR9dma9E4il36oLJWT
	 r6Ir1eedaPzcL43i8iQn3pD0cvpW21aiF2wrkedu6dvD3nLDX9m37WZ+m0JNxRON+a8Ao
	 dL8lN5N0e69fqtiG4Z3gSUTvBJjJo3VASOTIendTtqcbsV7NQw/zxOEvOuahgSdhuAz09
	 4EGeybO53Cb5T2UvI149L99E8S3jhE5zsDPMf1ygMdHgNSp3o+/1MDt2METjHMPW6Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRYPs1vC;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BA9606A6B5
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 17:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BA9606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRYPs1vC
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9524f0aecfdso138306985a.2
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 09:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786759; x=1798391559; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=PRYPs1vCr5NzLfHB1cd1y5road5EAs7p/x06CSvMZpvGOvIOfzmt5kMOrIM2Rqzg1G
         CpuEjVElPendFIzdo8WI0LBXAWO/D9XQKutK5LANVCMQSMfy16tqhD4v7Tbq4ERtMAhD
         L3gmcuPv/DnWKu3OGmyPQIO6fpqZC0acnjx1Dr0DuAh9tk7GsTgc+CJwh7874cmjBeW+
         XjFeBx6s0QXR42LLKsXt6skWOjVL5FSDVxCO2eYHthyRkTEV7AxL1/iwbIHtW1Jcsw4v
         YkLeaOcsGp6AiBP6EjZd0CckEh+ZsPz7ZXyyXQ5HWf57F/Wz1KLc+K8wL+zIiaSkbfVC
         1l7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786759; x=1798391559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=eaX/YcQ6RB6D3ouRPqGC+XzSQ1BazaLayADfvtwbfATnTMJcwkScj3SVPqSjCKhbrC
         CO+Wpa6vC9UvijvLj4/BkFMnPn5LPNpBv0800JHJuujK4Riy5q1ubmA/raRk/2ptKYa9
         VCUtLKlsewpQWsxkq+Jqa7xV/WLd7KHaeb8d328rgcTdMKBGCmbC2I8VU83Wu34Nr8F+
         wa7CNYK6AQyqm6qXuTMxSyGusThn0ZxJWym+oTNyb6PXp8r9vX/+a5BTgNFR/TLuHmDy
         hSTwERp7Jt2nT0k0UpdCfw/pfbVK+VkRQ8QnunU8vZgs+4CGALMh16AfvcjEXSLNvWOa
         D71A==
X-Forwarded-Encrypted: i=1; AL+hErEmhv+91w0LrRPjzevUn4m2y9zThrl0LVTZ+wZ8Qazf7+oR6j7BUXI4mydeG6Bl4cPIBQrARYpD442D3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGz8wxvghDyea+ra4KhGjZgKCTxDHjHETl+cqtGWbGTazAqsoag
	9aJMFp74ApFP6b7aypFsKfDDtDcY64KvxOW43cR0y6XSbiE6O53FxKwC
X-Gm-Gg: AZFdTZe1VLkezLdvoAqJvI4kpmTNK/AbqZ/H/5DB+RCTkxXglpizXALVIDc+GJKkDDV
	Ng87xrdUs8OKtC92y7Ytb4juJwdDd3uvFEt1JvWnJ9NRstGV7UujAPvFCLPKl7JH9KVtPO+3gGm
	jnVIt25zvhGqkoFpqzDCYj6QnqfIS5XTWQt58Nof989xPj6pcrBm2aak0fq76if8Ct2HBqR8Apq
	rtvZ3TOrSDSgjt7gwSD5OH7/5Y9SaqkL2eT9urA75Ef3fnomL967lMIIdXrnIe7OrwP8ppYoFSc
	9fW0WgKbgdi0afpmI0kQGT7s2Ab5m2VW/BvVtLbh+GriTZLPZaT3lSwZ41JeP0fdbmgueLA0VaL
	hCUnF0UcVWQXGoEK9xjEBc6IXGv/g3SzkMbsURLtgtCYQ32+n/6hP1Q1dWCJQaspzmuEqG057oG
	+JsRdZmj/cMSoltVT8nnSR27cv45yvPtmTZud1tmWUpfl+gqq/XN/qL/32V43D9toDDncAYdP1Q
	GfL/KdHPgQ53m+Oa9qGapAAQOCoRT1/OdrIfOtF7PC1rXi9Dp+BmhuYTLl+pRn68RICkIDNzGCJ
	RTkBA9wL2yDNl9on1N2hKs6Bxly2AGyAaZQyjoA89aigGWuvlTUpfZKVDJjdY8vlUMVU1FtubbV
	eYIPklm9q66MhG2o5T1EGMcvlhA==
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr593045985a.35.1797786759458;
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95426a5efc9sm41749285a.11.2026.12.20.09.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 20:12:28 +0300
Message-ID: <20261220171229.35156-4-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Note: on trees that contain
commit 01cde4eaaeca ("KVM: SVM: Add support for expedited writes to the fast MMIO bus"),
apply "KVM: SVM: Report event vectoring error on NPF" first.  Without that
fix, the newly detected vectoring return would hit the old early return 1
in npf_interception().  Trees without that commit (e.g. 6.18.y) can
take this patch alone.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 65eff5793220..db897a7d70d6 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5289,7 +5289,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

