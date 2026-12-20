Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786755;
	b=bTe+H3BkGWFGOvcA+0LMeAFTUqsdjAYAa70aGfM1GIoIVagQt2vKgymnclZYyKkdF8l8
	 YnWfXQ0DCwzBpsZz5RDjd5GvCKyxZrMtx9lqkjONhwAcImdMrzmssEeci+JVOknSLZrt5
	 Nm7HftiqdwxK7nKp1e+QloU4WTOavJeLbOkuVC8gkS2+phXGXxuQ5A4uZGjnXog9FucbW
	 XN/yoGMnFoBT+js6X8OSsrdXYjeLNVOdb8GJr8JwY9Mkz+UMZGvwjV8O51R4yFWq0JD+Y
	 jr7jQAf0x1yO5NyrZk+A4TmcSdw5iwZOVjDyTjFxcqSDexArEcTXZeRX/Gqo5URTiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=nKuvFDUyA/UpcV2cU/mGZmEM1hyV6Z2LXadidIl1xSK4Ntvyr8tR8mxyNi+3AE+A/7mh
	 FUjLbp3LGLFul4dKTLDkq5vUATFq3Ggp+vM81tziiMgVoRpg15RFshrIUvdvBhK2JI3gV
	 5wBbZx54pYQ2+Np3tSfnOBDFbmkKqtcG0h+NVjAntiGyB1530JSSREGf7kCZFIIqQUSC6
	 hPwZkDnmdZIyRm75gMStjlKruQqkMJeBjp1DRusUOghqzkUcI6+4bfzCdbrukQec0V2AC
	 QD+52zEKQUBtdY15q07+CzYKF3oE6dkNVQjf8NAgwup+Spd40Y/EJgCDWSFtEOOvvKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O98119WU;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1012D606A68A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 17:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1012D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O98119WU
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-954564905e3so6180185a.3
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 09:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786754; x=1798391554; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=O98119WUm6K7Moh82kHQVVRSrmaT69LiES4cVYRN0F/SohEIl0QY1tBicYvuK+6qG+
         Hy+ox+WicYocgUAcynIlJDv+4c674e6th+6JxM6Kn4glmjO3Afi4K8tteV0hElLTWr0P
         5ZLnu21zjVLRBJe/ql4OLc66NSjBdMEODvRpqyfg64jul3zSrDFlW6hUOA1MOxr+9Wt8
         hoQ/ir2dM54y2bYbIx2UXvR3N0IsZ+zR8CtoGc4HlbKIsffwBdXqtjGSJOcHf+c0LaCm
         8o2hxHuzcE7LgYIe3makjwGu6IUgq/Spip/twDBlFju0tIdqa6vkRgqDTbBFNL7njTWu
         68kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786754; x=1798391554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=Cvi56TK4oRJCZJdqd0aMGql2VgHcvAvmqVS8xv70oooROPz2w5d4mLWCuJnDHmyw5I
         xt1oN4+ktc8Osdcv+Ka8Htpa0mSZ4tgFDJBldAUIIYA8JkJqEM7PLUopcuxkSfvy6Xve
         E0EPw6WpsN0VfLeyuDs7UbRgltJKAv7e7JmRBq0LkDGcU0VpUjzqhU52kj45098H2SQQ
         MGTyf6Dbld7oSQ9v96HsMq02tPqdqtm+4Hva7M/z8uspYo/DYwwB6Ijt4qslKJ+Gq4zH
         VgMks5j6dnCqgn0XBckX3+fYyN3ODLS+koMhGSPWLOk3GWYqJF1VreTzTfS+VIbAnV0M
         r7Tw==
X-Forwarded-Encrypted: i=1; AL+hErGccXpSN+HyJSbMDVmQsU6/byZCSdITntR1gg2YvAmNuL/PirIvBsUkH2BKK/4xDU3Pp/7N1/3h01NSCw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQoESD7D3NvL3wSZzSsUukN7k7pGCwca0YE6b0LqOgpKgA8+tI
	P0TWoexW+TDRZveuQRC2MTmpkoPIr7oM1sOsAjiomLWiVUeVO87rrtrO
X-Gm-Gg: AZFdTZej5vcoat2bFiCVq+UwQ6mnyR0TsfWoUqD4LZt8BegzGLIFJl5P1vl5/66UxZq
	AKG1rYnI/VTJoHYB4QeVZ4fJvSLCso7rbLWD/IlaRQXVkXaJSB0StwYPeYqtb30ZL6MqY93GHYF
	go2EEvPELuLIlQLICaHVoRIB8JlNXtVnqfhEG+PRvx51P7Eqy7EdEGZDNSJXZevt2ttjRC8dvMB
	CuBsHQWfqSy7m4XPEv6kuDTaaMNU9ZCIou4n9iuK+c5LKqG91j9CrLFbx2hQZdNH8fy2kc+p5Ee
	GUSHKpmA4jNsTWq9KffbDf3Wd3Ov2kI0UxCvp7JYjkWgZnyxn3oqlMhEmTNbXrIWdKojZ4o8oaL
	fO+j8pUBiEHvvO7Ty6XWdQwcUmxBquub7ZlxYQwas0IUOfsZQmsMTS1vv69sBDT/29WQmJnKPuT
	iyrWuqU1Ynxof8bX/XMasEWUi8AoOTO6dsW0n0dpvNRiYBXP31SyHZL/yw5D9WaXsRMLsUgkj33
	3y6wci1+8YI8FG3HDl9JR23CJHAiz57W2FF9GfO3UmfYKmSctHzvdMYsgyFS8C/3a2iGSvIRdRW
	ZrokYYvXZzmN6IrPGn5GpBhn54BoeK9RKNDH+rsBEok+J5t4Q3jp2loZ7Ovm04FMdquBsaIRISd
	NS5IQpT+V9Mnq6DDPrONgSt43flRtp8TFHzEw5SK8u7hha8xb
X-Received: by 2002:a05:620a:3185:b0:94c:ed16:1000 with SMTP id af79cd13be357-951de08a322mr856746585a.49.1797786754100;
        Sun, 20 Dec 2026 09:12:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15fadsm36823576d6.12.2026.12.20.09.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:33 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 20:12:26 +0300
Message-ID: <20261220171229.35156-2-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
which made vmx_check_emulate_instruction() return
X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
is delivering an event and the emulation type includes EMULTYPE_PF.  If an
EPT misconfig occurs on an IDT access while vectoring an exception, KVM
re-enters the guest with the event still pending, immediately takes the
same EPT misconfig exit, and loops in KVM_RUN without returning to
userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..a6724fcbb6ee 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,16 +6009,23 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
-	 * nGPA here instead of the required GPA.
+	 * nGPA here instead of the required GPA.  Skip fast MMIO if
+	 * emulation during event vectoring is unsupported and let
+	 * kvm_mmu_page_fault() resolve stale or zapped SPTEs first; active
+	 * MMIO SPTEs reach x86_emulate_instruction() which reports the
+	 * vectoring error.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
-	if (!is_guest_mode(vcpu) &&
+	if (!r && !is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
 		return kvm_skip_emulated_instruction(vcpu);
-- 
2.43.0

