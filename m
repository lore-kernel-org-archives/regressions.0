Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063263;
	b=S7TOtBkqCwi9cQqzbiHYAFypyfBnxJYCrQJkfUjsU2q5VNKGcSK/3seXKqvy/ilk8O4P
	 PRVkvx5uAUZAqakRGB2mrmAVFBmgmR48uGpYYrCIDGSnkWemrGfXXQhU4BZf2/UyK5UmV
	 aU5RJMpFLzDvWAqCYKoMWrNcm0/UEy/GL2Xx84yX0lHjaidMmQMUEucC/4FH1FK8frK6f
	 nNWXikS3N1IMLXxnMlVuEDDPkkDnNlhDYOcaRJUrc0pm4ayJNtm0knigVA/8/ODy14kVq
	 W9l0Vc51mfJjJEiAZI1Ig2Avn8Ep8vB82SbvrYByt6dL7DQVvJV1pLWTCr8+cSry9Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
	b=L18yJ0azLlJZhw95BkFH4tDSVAgRRVQhbg4f+HtY7A8GSGEEK4sOihf9zgQXJAITeZlm
	 7cqyilQ4vxIUZgQlL2jyAwq64O89anN1A7wkpugqtoKvQhDKJ926bBc6l6C6D3KXCHNdm
	 rXh8xOaIXAvGmGJaq8AiEk+6ekWzKNRYoKku/doBrhIVq8Nyg2KMgr5i+9D/GVMx1jd3F
	 gNCbf40eRakqvU4HK/8v8aZUPcweYjNPI8DtyP/kMVaXni8Aezuc9mJVYXrroz2gTvZvt
	 XXgMtF85hym64VtI/wc6x0zx+hgZK3SW9pFniZrFm//I3el1bhtFygD1H6a/Y8lNWwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj2eBhrB;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95793606A68C
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 22:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95793606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj2eBhrB
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560910df2e6so21204511cf.2
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 14:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063262; x=1798668062; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
        b=nj2eBhrBHF8PWuA1U/jrFPo78dYJ8N6Li9MS4OwwFAEdNCPGddqAHzSthFa8nQy+gd
         o3v2knqCbwRbLgoTAW27+KQmPaYwMYXxDh9ZakLzgqWFx+ugjkAzXxCX/K0KNLxiuhQE
         OBUDx2JTG3O+H2yd+877AQmJKHKPT1dEwHhe6IdGygOkmjwxk9e2i61EDDuGntZjYlwX
         b4pVsMJ7I8DKCQvo8Yagku0cBbJyLIrLKAR/jhtk4RqvfdKTuf/IQ0dN/u7t4vPee02O
         d3nHpg3GDCheH6nDzqR30ODLTjeq41QAHP2Bx8Z570B/mV7s0hgEJ2B9dTOzHiLmL8S4
         zp4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063262; x=1798668062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
        b=umnsGSFnc8C7poLlDwpWSC9DGDJM4atG8TQOISpoq6gkjkY0Q2lK6y2d8OrEpBsv+0
         qPeuF8iUR9JtS62sjltt2fz5o4ehMeine6r+Qax2AcIzSuXqE785vfvYGtmitmUYhaX/
         qlrhX5ydM282kLXjkPEw4nHo8UwWMqpnqj19KiOB5ZMbh+/wLyt4WShIaSG+3ijVuDko
         W5/k5HsYZBOHrrAmEh8YXlqzfc8j8n8zdS7G+j+gjYTh39ZMW/w/1/cDJsJmZz0z6Os/
         xiAShcypHXAKG3eUqIcKOHJGjMbRXioJV/6OPRj9fkZsUTEGpXHWtiKEUpGfcJRy7mSI
         2unw==
X-Forwarded-Encrypted: i=1; AL+hErFa7Tlr0bhnXKbYN0P2/MOJm1ctBi9VyMW9FGAtNXFkpu1q3OEuQ55v5jCtvb5+r42ZWhfm/e2ZE/Stqw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGgki93Wy9rYvlPS0ngydVDj2gl/aD2eDqMhQ98oM4H9tSuJpXc
	CVepD+cLUnLpiX3gAW7BIuCcUL6nvpp83+biQbBgOn8irO3hAMj2w9ny
X-Gm-Gg: AZFdTZcN+mNwJoxZvReKbI3fWetvivS5m/IELTCgYubmRbgVVaqpuAjbPs6Qh9Xw1FT
	oZAMdutV03emGxl/HxkkyhH7YziXN89GWfywyIg3Cavti041PMgsls764KxG0k57d1VjqLhJiga
	n2DX+E2wODZZC+WIxPVjr/Q7QL/AjDjAST1uX5Yah0zDmzok6UQWLPPhvDwEL7KvtDEWCqilKq3
	eSl8+daVX8BwRYEJ4q8gI+JaKrsoBlRqhfnvhdkXbeWh4gtbi31jUKlgbY4QT80KKX4D5Fbtcia
	gROlyu7kc66UKBY/H6jQYHEz9S5x2fhHVrLAgdsVLWC8AELBUQ1QAn9nXyzjCz6UFhnIJFbcVi8
	6WNfivbPBP3j5DsJVTYGCEiFWvThXxrld880K6qizqBwAE5QI/GkVNQ3TPDJgXVpVPsEJfGr/iz
	OOJeRedtSWygfXuIwmkIcflpguD7vP/n6xh3SAdbVTZ63uy6zkHQnTgGSY0tr9nLLTInulptBwQ
	8MewUl58IIBwv06fxb5meWwGAQC891FVI/2dw4FiR+IyPm9GQ6g7BclCdyip9ZYlUAdl/Nw9p49
	alHqeM2NmyUeZdtlJbLSm0M10KlCe71xvjk2PW6S9mQjsFCnsiBjKIkZrf9mkriMLLIzYTZyZUv
	uY39h/1930oEPN22+KbLWlmeQ0w==
X-Received: by 2002:a05:622a:1ba7:b0:55e:8a0f:8fbe with SMTP id d75a77b69052e-5608f472fcbmr127256431cf.41.1798063262505;
        Wed, 23 Dec 2026 14:01:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63ccb4sm128665921cf.6.2026.12.23.14.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Thu, 24 Dec 2026 01:00:53 +0300
Message-ID: <20261223220056.58-2-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
check_emulate_instruction()"), which made vmx_check_emulate_instruction()
return X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while
the CPU is delivering an event and the emulation type includes
EMULTYPE_PF, and removed the EPT misconfig special case from
__vmx_handle_exit().  If an EPT misconfig occurs on an IDT access while
vectoring an exception, KVM re-enters the guest with the event still
pending, immediately takes the same EPT misconfig exit, and loops in
KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig(): report
the event vectoring error with kvm_prepare_event_vectoring_exit() using
the fault GPA and return 0.  Keep returning 1 for other non-zero results.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..edf3239d2dc7 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6008,16 +6008,21 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
-	gpa_t gpa;
+	gpa_t gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
+	int r;
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	} else if (r) {
 		return 1;
+	}
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
-- 
2.43.0

