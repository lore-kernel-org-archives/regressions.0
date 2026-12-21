Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867603;
	b=ZlOLfH4mt6V9+6+4XA8zINdM9ez9vMV6EWZ2kkpx/xS5A4ec7viD965f8aqxmJ8SKI5V
	 ynzRJbzrV3VRbusoIyjgEOZft7iVOpJWu2XOGGxmTUd2gBFFJ/xmM1gIG2RTRsVfy5WR7
	 iiRfsZ7wO2lUpPwPDwmv66lwCCHbPvsLf8yRC/kPZ2fko/Ogz0LQ7+0uB1K2BL+tRNIhH
	 +smriO+4cxpTOdkzmtZgRqzS8nGIiKii5sNrD/A2h5eqcTEqQn+Y9+DvnDFh2ghSBklWi
	 GfwPPXRewrRaH1OJQ4o30jMq4hxYuaJ0/uCJaxEJ8/IcIlQ0FFIlnbjUgVY07hZfpag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=v9+g8CmRE2FJnyLHHTOYTs7IPLCuRnbR7CZV++9yJMk=;
	b=4moum8OE9+W/v69LYsuWJj13Tli0MEvHYPqmdptY4yNwP5m5ftBE8TL/bqSWcd16Xbq9
	 jQSbYzw05a0GRAlfRjAWq1MvzS3X67ApuF5cnlTb+RmNn8sSetF58bZeckLKViDdn6ae7
	 ypKBQSUfWBHxj8u4WHX8Ivdr4WNC2Kp6anSaHha2NA7DvCA7WYT4pCWwz10gYksQpoxSQ
	 voBJhfR1KsnzwRBojgWuj2eGw0vW+qN1wCDFNBby6MB4mDNsejQY69c8YQPJ3JdPf5xZC
	 CN4PVZFPn5MlO24mKKtybGYHg8ys5N8b3xVAk2gMVmps0U2So7rIFhcp99XaV9lMSSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JoB2e+LA;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C9A606A689
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 15:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C9A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JoB2e+LA
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso3450417a91.0
        for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 07:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797867601; x=1798472401; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9+g8CmRE2FJnyLHHTOYTs7IPLCuRnbR7CZV++9yJMk=;
        b=JoB2e+LA53lY+3afpydri2dt/Pk7yuwNEWpA9Vgm3dhi9XWQMXlQycWPxg9fLWMlDl
         +qOZwHTxOfh1ZOwUDRurhFClyFNLxb+R6lIYMCfhIoIslb+7bFfFKrhhhtpgTr2MaFcF
         VF5pN+MNriUE8qxBeAHoCP2zswixUDM98x4PKLMYCbKOEzThpx4T0ED9HApW/ov+Sbe1
         fsBJtUQUo0uX1hO95DimysneU5jETxScS/2x+0PWXQ6sYslleSjGEC3JUJGN7DsyTBgf
         6k0Md609IudyJxqYsDazCNZYfVPD3l7nam9tEC+14wbtNLBQhKk3y/WwmVYEeA/j4Mr/
         Avcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867601; x=1798472401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9+g8CmRE2FJnyLHHTOYTs7IPLCuRnbR7CZV++9yJMk=;
        b=Vxhaw4dXksK4k5ixvyZfJl0Wda4rzyz6lw3V+8dK5tuYmYqt28sgfouijEJyVltCZy
         lN+/gNw2QqDiBLIFzheEb/M5abGStiZ8FJzfcALpH29yp3J32nM6eZYSPcm1tJgiN8M5
         gGwfP0YaL69jy+SH/STObHfPbd5AX7hs+97JMfA/V1uEhSMHckF9AQdgsj0e8ga4alEG
         9HsUacZTKCUO/2D46JVkRNu7ZeRXguYUnHFZeeCjmvgcHSHdHvgkFd0cn5Vwy9JWtA62
         J1wQms1lp4/uavjEoVtjQSSwrxo/svs5qdLdCr4bFlLzPwXYD47QsFsfHEdvQyGM7W/i
         Larg==
X-Forwarded-Encrypted: i=1; AL+hErGGH+2IayDgvEYc11GxZUfQ2ey61YOtzbEdEVtkvg0rSjIBjhXemCODMS6/U8hmo+NWTgFi8J4Nvp5hhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFNCpndhGU6cD1ANunkxh6JlvZ19jHhLevOEG7HG2Ehr6/kNhz8
	V2NZe0dygEpYm1G2LIEqUwsZaCV2CYTvZTxSiqjGSoIJvn2ZumFsZ1C4s+Nf6HWhQ4Oq42lBDW1
	5pUOpqA==
X-Received: from pjpe19.prod.google.com ([2002:a17:90a:9a93:b0:3b9:8687:ae8b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c8e:b0:3b9:ba40:2815
 with SMTP id 98e67ed59e1d1-3b9ba402881mr5867851a91.53.1797867600475; Mon, 21
 Dec 2026 07:40:00 -0800 (PST)
Date: Mon, 21 Dec 2026 07:39:59 -0800
In-Reply-To: <20261220194038.58967-2-ndokutovich@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261220194038.58967-1-ndokutovich@gmail.com> <20261220194038.58967-2-ndokutovich@gmail.com>
Message-ID: <aylITxYzkh1WgA5C@seanjc-mac.roam.internal>
Subject: Re: [PATCH v3 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
From: Sean Christopherson <seanjc@google.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, weibeu <deepakrajko14@gmail.com>, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

Please don't spam patches.  Feedback from Sashiko doesn't change the rules on
posting frequency.

On Sun, Dec 20, 2026, Nikolai Dokutovich wrote:
> handle_ept_misconfig() treats any non-zero return from
> vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
> re-enter the guest without clearing the pending event.  This regressed in
> commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
> which made vmx_check_emulate_instruction() return
> X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
> is delivering an event and the emulation type includes EMULTYPE_PF.  If an
> EPT misconfig occurs on an IDT access while vectoring an exception, KVM
> re-enters the guest with the event still pending, immediately takes the
> same EPT misconfig exit, and loops in KVM_RUN without returning to
> userspace.
> 
> Do not shortcut through KVM_FAST_MMIO_BUS when
> vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
> instead fall through to kvm_mmu_page_fault().  This lets
> handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
> an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
> KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
> 
> Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
> Reported-by: weibeu <deepakrajko14@gmail.com>
> Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
> Cc: stable@vger.kernel.org

This is not stable material.

> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  arch/x86/kvm/vmx/vmx.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index af52568b551b..a6724fcbb6ee 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c
> @@ -6009,16 +6009,23 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
>  static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
>  {
>  	gpa_t gpa;
> +	int r;
> +
> +	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
>  
> -	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
> +	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
> +	if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
>  		return 1;

Isn't the fix just this?

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 057ff24b8aa5..25f6d74f7170 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2036,8 +2036,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;

-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		rc = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (rc == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		} else if (rc) {
 			return 1;
+		}

 		if (nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index 47608d6f015a..a9084303635f 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6007,16 +6007,21 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)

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


