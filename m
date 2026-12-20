Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778106;
	b=Eu0ObyUrRV9NlrR0JW0rGIv53bWhXbkrGmvtrPO26D2yoinDheXysZep1Yxqxd38CfLh
	 uZCspPt42+DanZDfxumgKC6NUWUWn0OqO2zq+KI280iU2PAi2dwdGU1DGIdK7QXRpBLEK
	 wvcCHZwh5CNync33+8ehsPFdEnuP5pOgMKNbUiD2uyUdRkGK7s5rnZnRkMJPHZi2Zu+Q6
	 kCkOdileXG9BRoojhfesRX/IsB6iRfDcpma3wC+l+tB7QM0ySVv/seXzgr2i29KbpYSDK
	 L/SatZunwvreEA5dhb8jRq3of53uKkwNZo60QBopoJy/L3ign8R/QR4X4GRGKO3dm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
	b=qAQ/ixqsxx/hVdb6ptnuDX8ZWSPHE+J5eKLTrmdur4ljwopLNhRUzDS1SXOWFhaFOIlE
	 SPxNwsqqMRzibDIZM0bdJdj3yZ+HVNtyp3MPUeWfdQEUzffnRjeBb/YAbn8acPiPuuFod
	 zp/Ok90mRSdd+x9hOvkNRjagC2FdUlba/TWMFrzpGxAmqbfY4Fawn02WB8k3Wtcv4U3GE
	 6gtJC4etEmMTH3HLYRSpAicFslJ3EYd/l6ylVeYeYDr8rTi4Nxs6oGT4SGMkc6wC9/Ysq
	 7cIPc/cZeKi7zMmclrfpfxYlvW53b7emkI51Gst0ejSmcbv4qgmu0yikzJ1tsFGS+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0k2ORka;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD16606A31A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 14:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i0k2ORka
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5607159eb85so10605141cf.3
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 06:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778105; x=1798382905; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=i0k2ORka8L3SSzBi3oAM1EFU6K644+bNpaStcRovtuj7Aho2srWlDqRwCfIQSj12GQ
         9E5h9rYFVeUKMs2sM6JlDiD7dXJvbrG05O7DWQsbbJun/fbAIGOvEcy3TwtIs/XGbyND
         bt5iYW6H8NeRmObclYt3OGw4CC5yNmfA5hp3Cu3yywtHfmIiBuD5EPjmjC+opk3pezM4
         Whf8mWjJjwkphrXwFawOtlRDni84wHgO0n5xXNPBdQ3dRn5BVZMFZGCGM7CCwOFad74h
         0vvxFFZiAuLGZn+1C1rvkzjwD5xUHg0vjpFTEwJ/LwaOW5rfTvVEbho7xF8SqaIT+ywC
         FCAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778105; x=1798382905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=qYbVqBqDadBdUxELUuZW9dGDItx2z4Hr14cUdx2Yymm9ZUYfqZlkomcvJ/CrhEjZ4l
         lYhYO7GgxktPdm5G6zQtpkAaccrm+VUUPjYnP9pzI2IYYeq1xiO7F/J7DuvgBp2roIT+
         8TiXmUa53+TxUZCzr1EATRvp2YldqnvZR08x09GRrQ02ZpuwwY+4Ijy1egIyqAdUeYUS
         5u5+1Rljnprgf18KqxMDjpcgKY9EemNgK8cCwXciBptoCZtUcUI4pkW1ZwDeXEd6OOb+
         3ahYHLZjZxn9j0Xsaw2L4bKxzlfKHNXkGRwW8XLB6l+bfiVtbFCWyHxze0xQiOXYoiGf
         YhNw==
X-Forwarded-Encrypted: i=1; AL+hErF8tcqfee45LYUXwWPDIKrVdN+k7Gjl++jD/LUmsJYogVAA4jXiFDqtHhRDPUsKNH9Fw3mguZSyvxjmfw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEQNf6RYlVSQvfl0dh7813l7te6WgdPvek1S8siuWz+StcwRsYu
	wUBtqnszEf7e86tjFiE1AcBP20E4jsSm4/u4sM7S8NiIMc6+VEE5sRJM
X-Gm-Gg: AZFdTZchdpYd6AAYKAV49vuGPDpOvjHsG7K9muvwCtyn2td0dQbUAHrqdUJx3E+HI/4
	Eq3MhgQ1dv4LcdTlgjJPl2tF+nOz6oVKt93dMwy6DlkwdprKlt/RwYFiHPqCXuzV74/CKmpz4xs
	VjX/rh3hFtYZUtM4gv1e2AVuZXzS4csGE1+cOEPUJ4/g+Al2LLRGjYaeN3zPx4InMCqQB7S+PDa
	yoQZf5ZkcpMalGT/LhG0SQOsdYfbsieVIJfX+ZRFYTFA4ytZ1MSC3opy0jnV0wQCTXHIrbJ6HV6
	HyvUgxoCVElOilye560GXKGS1p3PWQMqZpuJCcH4zOhu+P6+tGiw2/Jn8nlXONyOXvtfn3+qPaQ
	M/sf0GFbsyipFbp4zAzM86LELPYrTKELLpH6NEfCJEm6mx1linkiOiScDwgeAnsVKZj2OireLrE
	Gl+kZQwFW4tsQ5Pm/UrRG9c6aK8BqUcCcn1it9c2DAs7ZMOcEg1LojuuI2Fy5Hvl2E6XsBP0jtl
	fMgDPOheoZD+j4mvlayAEmjoYKPf9IAwhiDzvKwZSBUtPhip6PG7o9aSy8hS79ceGoJd8SRNtrX
	azJ9rbvxeeauHaZjjuMGi3cu+yNuO1fcL4xwArCEn042VREzZmAOGLV5yewJ39AYpP7I9BvTBUv
	HF76AaFSgIFvWSIiRLvex75erBdNL7e0+5GuYIuhUOkKOdEw=
X-Received: by 2002:a05:622a:34f:b0:55d:6cfa:3e85 with SMTP id d75a77b69052e-5606a511463mr75994811cf.16.1797778105378;
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be10facsm11046491cf.26.2026.12.20.06.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 17:48:15 +0300
Message-ID: <20261220144818.1169-3-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in npf_interception() by preparing
the same KVM_INTERNAL_ERROR_DELIVERY_EV exit used by the VMX EPT
misconfig path and returning 0 to exit to userspace.  Keep returning 1
for other non-zero results, including X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..80857efecc07 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,8 +2039,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		}
+		if (r)
 			return 1;
 
 		if (nrips && svm->vmcb->control.next_rip &&
-- 
2.43.0

