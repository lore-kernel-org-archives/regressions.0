Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795653;
	b=Ct8/u2qEzjF3R3N3lrxHaWVMEgeOjeTUbIHSF9RR0FZopxah90teuObDxhJaWHzIB4M5
	 5Skaipx/uOvlxJkjZcdSi5pjpaVrN1Y5FDCrmYfL0yxWnoncwO74sUTQpQtllnRM8zrYz
	 jOVgWJkxrXueKapUKcA/ykyPEJDzLAePh6ulxoJJhdEzIW56FHWXxrVLZ3w94vCgy3GZ4
	 Dz0Mh4o4IJRQ2p4MWrwBIM6zfh0+bAcxX9mYeCOuTPckBI+jbpydLMP75nqpmNzyB16xw
	 dtRyyus2P9ufCuTHWl5RSlJjVxtsYulZglJ2qjRrgPz7oXKRBR8cTqeH81lBrN/cMkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
	b=vtys7SYH4jIqsGvCO+qWDCtuUKZgaxLbmZdS4uhMyMRiiw505Ir9MYWulxupEOyk2OwE
	 Jc+dA/f0n3IyNwqt9VDF5M3F9YkOexA0OQ284W8gQV3D3mqYEhhCUiulPRWf8S+vKZtgX
	 1StET/wK2GEEy4nHsuL8S95TZ16BdZJvZL7fO35EDver7axCB5ThpKAI1i5fIOJwoHjYG
	 afEV0iM265UpSSJVObWuvNQpsQdrQT1xxdNkMweV7CiV1L3pW0L6YVKQ1Q6lcPfJDQKrP
	 p5abeJvKgkZtdpPUL5nO2vMJePLNxWiLF3QV52B+8j3AQrGUNxyqxB2pRRqRdorPQgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueJAa6GD;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F54C606A33D
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 19:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F54C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueJAa6GD
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c649bfeb0so351565885a.3
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 11:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795651; x=1798400451; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=ueJAa6GDyfZQwNkwiWYPQoYYd76uW+HEgqsfc7ddSXhkSUHqVKbr6EzsE6MWU7YKUe
         ffUgnyrWqVemOt2QAMtLEOhDELonHUd3TK6e3unKv4ReDXm6THSRu2aLSQLdKjjX2s0O
         ptaDEr36cq0GZVfks+KOiZ+OAnUripgL0qmIZ5GnuerOlF5LF2vApx1xtS9etMbgMyxO
         budLBLsI14iFu1Jv9Vk7YCDCGa9JjJMrdVvRtkpn7YFn+h6fzkSrDe3d5rk8ZtEGEYLv
         m61HlrhLvLYv5oPY/MgCETUGmbltX0ypy1IPXG5iCrPR59pumuv4a/lMn/eUy3DVS6Cp
         88pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795651; x=1798400451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=QdBdOi9Jwq7VKdY+jnInDlDXIF8cSiJ88bTYxgWmRTD2ZA+mcReSxVfGECn4W8tkr5
         zLawSz7Er1UNq+696fN48ETl/hgd4MMR1Xg5ftVdEXh6vP+LNnC+VnMsfTavlK5xrR+w
         Xl4SHRcn7D3FzdzOsx7BmZw+juQf+MCjAv1Gv40hk9IjvSIOhU2tJL6OOQDGh5XAOXra
         PabNv7i+jAoj7C9ZKjZYK2ibLdbmcx2pByWUCZhSC0p/Iu+uZhKQnXTmNlpXTNgcnTC6
         OSQ3mzEHvrRJAof/OhZb3BxRmi26rLZQASK0F+mWt10SbkoZomxPk6BmEGAF43wsw4Ja
         jLQA==
X-Forwarded-Encrypted: i=1; AL+hErEPANzQwWHqFhlQ7iiN8+jQLqb/OZTvVYm3+Zz9rWnKXouQUXRvOetq/C+Q+6eefspSW4mYeCl/XGF56A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaBeVdg2Y6NWofA+uxZaaQ+0Gv6T8mGntTvwq2QJslsVUiME3a
	Hcj74rkL+NPOCtnwOmu0465/+00kJZbbnZMTENVawwJTj8owA/Bk0EUK
X-Gm-Gg: AZFdTZd/SiJeQ5tss5KSYA5e+NTalcPJNPBxOE3hLF0PZ2uevmQW1uMTzDsi6nTHsFL
	xUbbUR+/ciZCHj1Rf/RUKoDq7/bFOBbZq0mn65nVRbyOuPTFhq1Nvb0TcbO5RaF0TlTodsLvUfO
	ZXYYaIA5xhxe6ePW6GiW+o5fHY8d3OxUyV3d52wihz0i+lI7sq6BGKuHp3oOlGfDFygmskHdpD1
	5H3fsOjsuMo+1+U417n8eGCRxirN0kfWWiit3CNWamCQqW5CWr7ifz3QiumNPaWlX9hXkLJOFxS
	Fv4PSR8BqT8kBYYMoe+kwS4YTTjUxQVBW1zk3x8nSSgyUV6z9My0xumtB4hJV23Pza1vQcTDjYz
	NEWYWXQXk7zxG3yYIBx7Xc58iBjh0V6t34UENX60ACHnRb+ey518uZyhyplmCfPxJnrSL0P1rJS
	JmJtRilfOlrzcdQ5WfA2KDXR94yt9ImsTlIzf7sCmD7bwUk7PDh8pQiKHPyca/BCzns2CG5kO6X
	GSUPz3P73aHJD3U1iZccXnMVaj6l7TrLzLcQj6sxjnL/rYMm7OsAVqvQjpc3yu7BLz5RulkVgTX
	O8CdRYe6hcls2QkZeycDT0Vn2tC1wBDKCWVm1S8NyKU++UxExNrGGq1OUkoEpl+FjOmkInNDMvy
	QvSNrtvPCC/5NzHf5UwbNydjvZQ==
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr665546485a.69.1797795651661;
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952e6bdbbe0sm248735085a.7.2026.12.20.11.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 22:40:37 +0300
Message-ID: <20261220194038.58967-4-ndokutovich@gmail.com>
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
index be43c6ece2c8..2f8eb10889a7 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5296,7 +5296,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

