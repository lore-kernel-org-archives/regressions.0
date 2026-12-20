Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795646;
	b=CWGtZASS4/AoBycdI7MHXDYNNYab1wf0Scgs57xU5ICtOc86zyp5k4fZD/qyPH732Hpu
	 ilrjgZal3OpT8MavaX4JNroazajaqpwskck2uG8zURasCbP+Yujtf2k2ATzff2+WLjGV4
	 Zj9JcybqwdRoTZp4t8EVEYGRQE4db0I3vzi90Btg6q2djcU6onVew/l6JquG72LxIBPUn
	 9ywIAQK3mF3p6O66VE5HhM0/EKxo5WX2E0Pi/dFdGGq7pdk+6aT8OiJSsaDEp+GLNDP+B
	 g2tigungQmsjDClNvwDAYY8cSRsRMNbdCpWHk36gPyMZkXqpPVESfzj9AEtJkVom9cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=PSeWgbHmWWZgCrGUh5ckQ0R2qezZYGNmOc+uhVCohPYQ8aT6SnOqI/XNwPcxsa5DxJj6
	 5eFQbbQgNpWpHOh/R8JrelxC4PMbhAMvwA7o2I3NkyOyfxz9wp2iTxji2FEAyzXzCR5O2
	 sFnhKEj+kuJ891/DMrSrT0syosgGvpjTkrMKgjypSD+pSVhxvJiBIKdiTICLRQflCCbmC
	 6B/MBgbZxjVcMH5jsQVh5gt16hRX6WtX3cjDypJgELHBO/r4knV15RGJpL9ahSr2pnuCZ
	 h//OTb3XmHJSMC3YFkih/+dct2j6HBVq0F4UeOHo7c8jxDX3D5z6BXMnmp5/PpN/9qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bOpyU8w;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF41606A33C
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 19:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF41606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bOpyU8w
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c91e29ebaso499924385a.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 11:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795645; x=1798400445; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=0bOpyU8wjwTN9AaCSff5ngzFuy+O1AKGHrX8JmRU+GvprIceAr4Zvqn8K6VwaVuGOc
         SKNezLuyw2W2IyL8fiYLC+SMq+JXD54WrIJDLGBmuqRw35fTCcxBKLa3nveNxO58x9zN
         SiftNwvb6y3Zo0XYyGdkLvMcn+PTCQpy+oawCUwa2Bt2fKVVtZefSijxiG7v0RXcniTK
         sm3rkM+llkXMhsmnAkVENTL+Doqkqmw/NmcGB/odoqVU2cdcd4chVOFiNKwpLPR5ZwhZ
         aQXem6xoJUlCOQqlrIzO66LRbvdTlmCZSd491THsfDUhpfd4y6TxekzlewUWPa9iCbXc
         W9Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795645; x=1798400445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=kKR/0WXqFsiq/KS7zLu35kiLZZwPbGZB8jmH0K4WIdbNIoHwMxBO1Bq1Pp872EbxFB
         yeEU9lHmo6nzMhmiDP47vRAwHmnIm5YJd/SyrD9AKtOnkfeSYrTFJAgQgOELo/Qr1sxR
         7u5Kw/Vsl95tL0zslEn6rFdQwo73JL6t3C2ZcHskX3+NbVoCXXKrOHgL8N+l0VZ524fr
         QDmiDcosQqTfnNldeXrsVXhzgIUt8hpR7GEOiemxpvjTnr6f+NoFRH/y/TJvwquidPQU
         uQuS71ONMaJcQlxbldMKrD3hVn1u0JSv/8HwZBwi/ZJdqqbCByB6IThT7sojmakFUCjO
         LNyw==
X-Forwarded-Encrypted: i=1; AL+hErGu4FF+967BgmQew2sLg6nNpb6LlN58dGGCFsc4sbzDeqijpnxde7CMHSRQf2JFtidavvAs42LChSG7cw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHpFwyUWTOzMAZTzC3rnu2o0YDNjD1/D/vcn7ZzMX+HXkuCh9qg
	om0U6WTY01+HCc8B1BkLObZGkr/W3uf8vICLJAKlJTnW9Y5FzZ/8QiLE
X-Gm-Gg: AZFdTZfas1XNdfOONQGy2tIXAkEQN0yC8Yt+xegAbCMws71ecbbRXmKL7bxpJImt8Mp
	il9VrwlbXHp8i0RqQhNDzGzsupxxEXBowcbAibz+tn0TADVS5xT0bm+dGGYIWqzRao82sjO9rF9
	GObKNhC752osl5nOIaky6aR4e2ZO9zNi+cj57VKv6IuDvMEe8cK1bjmX1OjTb2EK70yQ7Uhxk7U
	ODGpSBYx7JlS+IFb1J5dnK7JT7Xv7qTsKLYpmab9KVULP2uySx5PksJRcUHVOnd0E7Kkt7806hW
	r3ejEASdyiTJJpUQo/XABttcJ/aQFwoU/zMzBzDG9RfNcflwCnj4QvmdYtAddMnUL76MKpjBf3R
	ziYut0tH0NM1mn7RistyRqr9QFAVQXwDiZD1bTK9EyT4oEL4OU1c/qe3Pwax7lmjNzrIFaQWUKk
	eqqKSW8K/wHH1z7nR3YsYk33AdYS1INgt7kRgRp5Fy5UYEHmjCXdugp7I6VA1bQjf2gC2Txjvzu
	8COFxjuMfYmUgRzO75hfKQvK+PFElOYwFnjzbyIekauY0bs1GBlEv2lfwvC9smBvLD4lYQK7VnY
	/ZBi9sbagrOqKG6zW6NFHXzvQePnaMengFyLPe0ujOv5qhPyNPqrFJFGCTUoK7ulVfPr432QKvX
	s9c2IoBJI6nhp3Bz7VeJMEWc8CA==
X-Received: by 2002:a05:620a:538a:20b0:94d:ae2d:8a49 with SMTP id af79cd13be357-9520b3fccdbmr603919285a.39.1797795645312;
        Sun, 20 Dec 2026 11:40:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm397556285a.13.2026.12.20.11.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:44 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 22:40:35 +0300
Message-ID: <20261220194038.58967-2-ndokutovich@gmail.com>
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

