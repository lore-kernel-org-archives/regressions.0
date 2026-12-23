Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063266;
	b=AqzQSguObKUuJ3Gdit980MTiOdsL34LbCB6EsvR0ynW3RwQA3iplQ0oX1FHyeuWCrk27
	 nQWUVK0hf5fnEnEtafmCPg0A91rBiuKpCPWYU35EVbJGx9scddSNp1EhmTuRDOFzXwk4e
	 4WutimMKgTyUpVLeJ+rtG0ws0GgdsG+Ucz5CuZZw5GBlZ8BtZrN/CvM31n4r+wmpmHwnd
	 YFSCEwQM+4SCoGosuDXmWlmajQe9B1KZ6zSTNjwbabKqYbVn2k73/IXub1uS1vR0xGI00
	 /nWU/FrWl1w3gxTeNkjqwPAUZRf1P0+z7qVTgfNhGQadPD3ToiPe+IH605/U8b23qwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
	b=mI3aHIKzVzYq+2TARPdpc7WB+u3ilSjh7pLPAHHBAPA6d68ucSHE7yfCiZUATZSHbKfo
	 yzAWWUHm834nfTobIqWBx61BgbLeA/dwrybiv9traj3ia/hgOR6airEtVLpWemytukvv4
	 449j8eWtySSNNDbtLGzaSXRq0xf1LRWZt7tuqVwaPlyvenzwsFWC2LVU8FZvpUbQolE25
	 dj94aDqM3JUnI8r+gPWzUaflDNaLaexX4qEMq4ICNyI1xw4Rf8/sZ/QiFdvqdqFdSNAxf
	 fHz+UujbklJQ/c5WOiauteb/hYRe+Wlm8DO7PGJihJhIKm3BM3WlP+/hF2Y+0PsuS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLmVrnCv;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B53606A33D
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 22:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B53606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLmVrnCv
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9524f0aecfdso262511085a.2
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 14:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063265; x=1798668065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
        b=FLmVrnCvgmSr92VkewabaA/AVrnmT08xVSG7On9/4redHf6pYFtfGpOcdJo9iy3MLl
         SbAKuypBoP1wHMqhg13TG5p6gPc+b4urXF/obH5CyNaDTGnBGG7MZPcfhFE9FQOflqav
         YC4DbRdd7MsFWIf2NWTd/Fiq8A/tttBCtKEgbDpYhwtsJQb2SKj9b77Y6QVSxVByempW
         vGDviZ5n3UMCfpXDhhSQTh2jecs2sOKI0lEiW9pb33jIQdu4ugNUuB6oRT0vLBXneleu
         Bcsx9ISA0eMdPBrsH93l3KPmK5gJsZTItETdgSqW+d73kwRC6PdvE2oB/kYKSedPUMgv
         fbwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063265; x=1798668065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
        b=IgOXnUyCa8yrIIFnrt4kxCQ6hcvxi3HHFfFRcc+L39JtqFitPLLWc52KWXoFZFgQvl
         nY6gZlmJK6N2RX6A0kOXKp2p55aLzea6HomanYJnUBxebd9palRfB4RnVOAn4Ti67NUI
         qGC77eanIcuMu9jHXQNqgkULCGH+53m+NeD48vhGFol+JiaP8Zy+TL6L/oPKIhYI1CLc
         sJPX9y7hDDXHVodtuw6m1fgT1ujBY238Gq/395MGBcbmtcg/W5DmZBInF4ZKzCrOQsDw
         L0flGWp5ZNINto07A8YSuvvGiG9DK4U7enjgNUVQ8iu+Ra0uV16cYPrKB2dhm4rpp+ps
         KdWg==
X-Forwarded-Encrypted: i=1; AL+hErGQmH5vuFwUBI0Im3Hiojm3wjaH0jcUT1ygAA2o3ETyQQxXV1YEHjAWdnKgZj27kSYE2wC49zRFvGY4Nw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyfMqbkXDx4DuWK/xC8dW8R0rR/bIOwh9BGNZEde2xs5eAPuWQ
	ZPZxgAOSjymWlbmi+ceJkjobRhqQxN4pCVf+d4027zMwRYnRVI3JvtlH
X-Gm-Gg: AZFdTZfnO8KmlbFL3y4N8bz2801O0gn+4qz+Bor+cat9oamIG0BZFBnfYF57QbzeKsB
	i5mM4RoY07wqXJNcTGBcH21dKfOnw3+4lSdQ1k9CIrWndxjdQIxHt6bak6BSuRwAmKP+72afEEs
	YSqxnVHoUPbUIZVXeRUJMDzrJCGzD/IRPkI/DtmM9iqG3hjYnfMDv6+guaf4xt4zIbO9UQGSya4
	doHP4FbrR450f2g178J/6u4H29Sgq5NaVq36I4vxi/ecAHgKKDiwZvsQE6j8yP7pM2+lnfNiETt
	N6+tuYXgBHKfsiX4VJyrD1oOO90gEsCSFWdjQVVsk7SW1FNjxiy4pIJlcxfS7K4CNXWFYeDzll+
	L9i/za8w394o5nWjVYXlpHUMx34NSWozwChi64zkWVxdMICkPqBy8PdVeRMffK1KQPAIT5SI58S
	4vkEoAMmqZDv1IzqfPkf++2jUBg+bYfqs2m0iKH6EhPF/J7CgcIRdnorAAFJmT2ejSw71g+3r1x
	dRvMKyGmlhLhOywPaPHImswpcBVLl4s95N60tj5RVEMN9CbqdK/L20ASCaZ4FMj7wzzAN+L29Bj
	Nd9plZIkK9/H3aQViiU2qF62jPb6xdFqzJZjDdVWbFvzNXTwCfcclY8nLKahvbApBwGv4SRM7qu
	TN73y3BDX0BXyZUkJDrIavIzIvQ==
X-Received: by 2002:a05:620a:448f:b0:955:58a1:57f5 with SMTP id af79cd13be357-9562c2eca55mr1315704085a.22.1798063264995;
        Wed, 23 Dec 2026 14:01:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm1149620485a.24.2026.12.23.14.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:04 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Thu, 24 Dec 2026 01:00:54 +0300
Message-ID: <20261223220056.58-3-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in the reserved-bit fault path the
same way x86_emulate_instruction() does: report the event vectoring error
with kvm_prepare_event_vectoring_exit() using the fault GPA and return 0.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..4155930ed8ff 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,9 +2039,15 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		} else if (r) {
 			return 1;
+		}
 
 		if (nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
-- 
2.43.0

