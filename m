Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778109;
	b=kxU4MIZJa/PcMz85SnOYiwBrz6sKvbLMAQm5Zr2QL+mAzyNYoqa2QyfIf3dzl4cXNOhM
	 oVMRZ9qiEER4RLM8M0vRjYFs71viBMBaKjJfpNslVhlakZMR4ZqROaHye0vwiHv/VtCT/
	 lTw+7U0gVWygYfW2YbNw4Y0isrL4iCjKjGD4p79jgWhaVaJ4wKS2j5CmErS+DTA9VmH0B
	 hKUh2iSO5QrEngUV2BJuTWiP+fpplPFHXkybhdyxFr90aK4ix0nxwmd83K1zZorw1ypu8
	 OQ70oLQIzBqp4Da0PZu/wdWKTzGveITbVKHXrQUGbKvAx7kIejVySOPP7KRdwGbMJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
	b=uPs4Nc3ZSpTHtmm7mSLiMJIHSzClXRAENnkAQG5pvSZQVnnuYEvjLf/IPDXyAINyyoZQ
	 Q7gGQPUUU8egIf4mOXA7i6WOZw9vgXdus64odkwnSztdy1POe/B8YaWcFsH3zVv/2qvkx
	 Ml1QchCIA3WZsboAajPEcjAYaH11ots56SVFkxytpNBfzXFFGVawYCKdhTiUKVYKRG4hs
	 rsWdJYmFvVSdAz80PRoFVdXD7diGjAj8HqZyLp+Y8IUKh+/9YppPLHqFya/azaPtAV1M+
	 cA9YMpJjla0NZJYZvN/Uu+ynDLv2F7m9omoo/+VZ++qM6dicscPSO8MtECtvsiWArdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdPthIXP;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A81606A69F
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 14:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A81606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdPthIXP
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5606ff21b94so11693261cf.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 06:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778108; x=1798382908; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=kdPthIXP+I49tnR/o359v66OQwksk3x1Csfwjko1IrJ4vsUE/wcbV/F33B4wzSYpYY
         Gjbszv9439AUP/gkzwg8q3QESmD0zaP1b5bqMaXPDGhlWHIT4J4sG9cJy4EAqihNWPvs
         qseB4bxPY4E+XWYEWv1421irOVzotqTX+cQKVo+5VheK1CxaiDdYcoAGtbzwNzpGOHIq
         3L11T/E1Gz/zDgmGtnbItmE8k62JWlIwXXsWguXrSrICC3vObI+77c5iW5c89MHNcQdv
         t9OExHSCwkP7w9QFWinm88PTJkOgo6g1aSH8YZv5KZXqXKr4Bn3oiRxFrMn3ilIekPMZ
         ctJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778108; x=1798382908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=teQ1rvr2zQ0LWeYUUn/rHc6iTlHLQOgMeakKC7Svbz44OsFyV7j1c0tI/UpyWjCpd2
         ruuubWObrrXl2Q5I19889gL1h/j8HTGAU+lkw92cs5fd6IueKO3EK3QJ67BrXkf0rVrO
         5DG/CAdp1DmPIchFNngHrxctQft8H727ReYmvP79F1q1VGFrP9pAkXco0eppucJitm7H
         6uzkReZKuczIlJZ3qHwkZ/aP2XxJFuJD1Z34S4+MoTJe1iJ1GtulSYXGU0FH+cVftO/c
         5h9H37OpKSzE/n2K+bfIRQM2opKfTSSNTZqSfnq4GmXOa5zp5NGo5cayr9kZpE8t5OX0
         MUnQ==
X-Forwarded-Encrypted: i=1; AL+hErEgze/RlqZHka3ddUuYIElHYoL7/TgqRZUWIvTGW6KUTiDs74F/9sapfrAPfrRK+12ZvctPPaFSXDzwoQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9DvgcUv++LVt+bUGuOIL5/C7Mm4IMJG2dVNIyvB6al6h/tQC8
	ZoLpDM1EtEU4BLYCEDpWTE4UUosh/kh4QRVmcbIu4bLq9GlvXmhept1mCjmbZk4nb+A=
X-Gm-Gg: AZFdTZcyfjs50w8PiPVQAn72ah4cKiC8su/iYNZS1fZ3DMYefwK7VbmVmI5Cm7Vt4G3
	o5zSFhA/iCmtNdySaegWEw/mAfclwyPlFJlqSb22xz4AP6ZoOdTsGVjJLqpoPqNznzPGwV2eUIR
	GLlSBp3LMhxZYq97ENWDejIJCP8Vuq6kGEOiE/18MGS3WE70HO7lWWRsi3zDqIcgSOa6UMMm4qD
	qCmV7NtCvfg6z7SR2YeEyvOpt9o7nI78aaTrNxD+tJGMC4VSlvqpGcy0aYUXTbKLKbxkItm84ve
	7DFsDfj45lFv3n0d7EIeX61F02JFBrICr57AdV9opnBL7kvRb+eu78vnAlIA5kEzWl86aimF7Aa
	bNYArc1emcDoUkB93ixCtcs229GmZqRxUHLkISHR/iuSMjzhNVPKKJRecRRvX97uhgtfY5HuHL1
	ITnj8pjsNwQAfL+zXYSCpl6cjhA8By1iMINDrVaMqKsIzn91IRF05vmfK1G3ZFc7sNrsnaS2xVU
	em/Z+S/rLOKQmn08GMlxMWZptGv9S/aBkTHNJMaWiae6yat42b5g3u3//WDzYfyy646V5j5pRjK
	DUN/r824y87lUTG4AUeWBBn0mqRKWEbRmE5xfpX8qFeVtYtX8ILwGukViXMqUuSDLcthuC/fQZA
	QKNVjwijDZmls4AB0MBsNtoaHbw==
X-Received: by 2002:a05:622a:548:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5606c4883f0mr70763941cf.57.1797778107920;
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm26378041cf.22.2026.12.20.06.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 17:48:16 +0300
Message-ID: <20261220144818.1169-4-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 80857efecc07..e6affddbdabf 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5293,7 +5293,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

