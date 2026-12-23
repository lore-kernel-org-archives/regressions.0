Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063270;
	b=JAAQ1JASMiI4YGuatzcwYBjmnuTkoBb/zRt4MscnwJ7YxwDBi06BBzwi1MvLOUxf4/dA
	 ZFru3sJDJXnNabHaILA4D2cVKn0K+MaUgbzO7EIvZk24AK1UNbHKdcJByuPmxcwzlq39L
	 nNi/BUR3KuOD0Vs2lJibNMb0QO7pfh0dj/3K0FlGa6WUIO3JhhgS83IEKoVJ1SbVmsTbg
	 kuOJ2iTQcSXGVWRmOtLzXFb5KNLYM4H63h8n1/NzS+C29sZhYLajBoitX8t4OQvL6r9qD
	 BU7sMRQQ0KANawgfSEhWF+CFw/qW96Qz5X1pay/+xYQgXRauP/s59ORR70pl/mapJHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
	b=MYVniwfOWt9CJ9qg04E3+XdIfrE/j+dZVlItKt1xMgEZ94paRUlPCmXSAHxvQN/23MRn
	 3D15Arz+H8k46uZt2lzYzZkUlRmSDQXsmITpSkHSpZPeL3yQxpv0pLL49O6Uuq79jCUnX
	 6KJO0XnQl2SLVBpvOa/CXEsUYwiYfsm9Gy44IoV+DFzCUNsrxTJZ6z7tjj5jRZiNiljJh
	 XR61eTQOGv1ioZ+8sFu7WhWvha3egj/NvYB+aomZSkj/bdrpAXnisqmugP6ZpQ5TCizZA
	 7u3gXRch7FAFeV9dvBu7Jeqa2DeLWmSN0I7F+o/5S+8OTnmNqz5fVyA5oIw5CuNxN5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qeD/OIN5";
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4045606A695
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 22:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4045606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeD/OIN5
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5608cc01925so25210661cf.0
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 14:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063269; x=1798668069; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
        b=qeD/OIN5QUmRP10lE9Zy99yRALP4JcaBd5IaoASQjQPLXOdHZE3EE9t5XquZy8Rjtm
         /kiegpoNCL9r55VD28kANYUgovVuZOcxi/NES6AAtkHdfzB0PCsIPktgsoA6/vVhQ5Qu
         OzDg4FAIfdVXNKDO3Qrq59jhc5ijsTGbVpukzOaa2XrNcmNcPc14Iu6kXwESlm+UXxij
         5wRvO6HKIuSQoGzu3MJx2hUVA/HvDkzCwtlPB1/eMrOXE5JafH2N5j/eUhxy5qTPmYmv
         9fc2JhxaVTyW0l1UjJAYh3fUjVurAfOwRK9/zwI/U2jwiKTfeypaTcKJkTfaSompEvC5
         wWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063269; x=1798668069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
        b=SENbKUA3zWUtIqVEsUnDOGcLQlfrWoedVevY1YWFox9Ly2RW+GJjm/eX/KcnlatLqR
         Ab+fvo5zjBdsqnagQTpfBLsdIXIm+T4w+RIv5ZsrArJ/rH1q9fyJrc+EVzd+czsm9BXX
         Gv9AupAD8GoUNfBIOShCtZ+CeVMJ+Gilgwb2IAGVbhHY1vgdAHAbfaunTH0crxUjx7qa
         dIe9grIXx6DwZ3ZnG5cfqdTJ/DxNpDiqHhz3HVjLhnkkrsOA1g1yAi9wVAi81SG3VFWx
         Q2wRpTabDznkrhSEzkzZM273bHtnUtSmpdcM7cOF5yZVx/WjapROK00nEKrGIyvdZLQM
         UC4g==
X-Forwarded-Encrypted: i=1; AL+hErHiKxcnuybFEzvRAhJP2rSWT7FvP0o313uPNJZbRe7pMYlJllGtx+HljYMcl+CZDNGM5oM1+shpXM0KMw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1oNSkSE/u7koekaFuFFBOulJTFR5ed9siG26x+gm3iGDRuOtV
	l7uojHJGxqVUZvADiXP9u/tvFvU9XVzVGvqOE6+VxWiD6EbEsnREP9Ur
X-Gm-Gg: AZFdTZdiFiLwi/Il80F+g8IEQrwroEGwsBPDHHYBpTU2oMr3wCgNOp8IhRF0xwH0msW
	JGls/ob5m1BaaHN3Esa+1pHPUnpMhmOOozaAhz3BD9bNh/8Hq0ZGP/jHXDD/Q5lvUUwAubafc+C
	KA2Ho6FppwC2erbasPY83eYS2uTYLuVnsBUXqj4HCv+j4SYfMbKKh4Qj9jhsOmnguOqUtvAQm9r
	1/+43jm/mWrGzqtrFAnzUxk0q4qu4md+eGJ6cdK/IZkKjmc74EhatWk/12iZ8ug69caM7PIrbH0
	M5QH9FTJqnnWL/HXPxIjvBw8F/bkN7FObfC8KfN8yfK0EVx3de2vohs1xFfWxKk6/syYbZJ3gll
	JwzIxmwfGpSjDP8KsZjaxG5azgYNm+qc90FEe/qLT+NyHaeXGeebiQUEw5rHDQbS9mWOWkhiV0Y
	QYb9ccPJWzKIrPyQbe5ukoQULHIjJM93itljLlFbGBkoDSqNkF09gkk+1NrBDbOgClFox/NMeQp
	DriVolvhymnD/xIpos3Q28K07w7MENIcaUKwTPGGB3nxolP+mwFFtkWOrWmNi1+9ppudYB6wGQ2
	PjmVHZ1DZUoR0Ad53d1u99aX+rfjK0B3mvsqNJLSv3HTP6TvN9niug1w3jaEDixDuE37pMDnsNc
	rnYKABiIA3H6p+bR6DT+atKTXnQ==
X-Received: by 2002:a05:622a:647:b0:560:50e7:34be with SMTP id d75a77b69052e-5608f46fd63mr129636711cf.54.1798063267937;
        Wed, 23 Dec 2026 14:01:07 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653e22sm128646961cf.14.2026.12.23.14.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:07 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Thu, 24 Dec 2026 01:00:55 +0300
Message-ID: <20261223220056.58-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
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
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 4155930ed8ff..2a368654e99a 100644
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

