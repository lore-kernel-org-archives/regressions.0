Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778104;
	b=zXBwsSASYcURDXbMVJdtKc8G9yHwvViVMRAiLecyuGU1makNqr+3TBXXUY/WuSzSIh6n
	 +Lx6Yg5+UV6dUV9YVcBoJwazJlkSqZfJ+cqm89lEXVrQD/Nsu9yt39P0O5Bp/j7embnxJ
	 VlOAjBtiGmD4zyIYmT60A3GZG0+45Z22f+jnvEjNIYCsG8ELJHCsvbhXthmdtLAcHu6vQ
	 6KbWfcIxVxusaOy5xO+TO32uSxDqinR4M0cFDX8/ZjF6rmEN4Q6S+vODQdzoLm7YNdURX
	 WlKox+uyVr8CAZfGI+mZ6szg0hiFtahgRIosFwn6UNsTG6t8lSAfGxeu/qE56xsTHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
	b=iS6FjofTD4ZZm8E1Zd0vW2fR0PaD9P4XZWWLRoBJw1QhGeSqd0UffZDYqaAfYqptH5W5
	 X5FyaZphEOoi4IUfMpFyyq+PGcJ7WyJUexNuZlaOjsC71UFwCsdD8IP0j8iRZ0IVmSYCk
	 8x7djNfEcZOtIIPF/jY8VH/Gcz1q1YKmsE7/sdyJ40sJ5RWCsFJZ0qYhM7SA9O8Ri41eW
	 Yf20la5mggpMogPe/cy1XCSq/buqRmsDJBCAk80fokxtrXCrvTt4g+f6idbcfgd4N8eQC
	 Y0T5+mgUcifaQ1sqN91MkpQnvzxyVqGfM7Orut+hMMaA2yTxWQZgWgeX5b7utIRgESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x92R4/Wq";
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D502D606A68F
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 14:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D502D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x92R4/Wq
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9243e459b1aso30423116d6.1
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 06:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778103; x=1798382903; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=x92R4/WqACuVC6/kZNKyAv+w/hSY14wFcanMhccjx/IybUVMF7mJnuIoj1UeTcBxAg
         Mv74FF/fmzAT3UgSOxZV+FrAR88SCuqF9az5yFqKWfSeV54BGLjOQYMwsNFLXJwWdvLD
         EB0JJTcFovJFUE6GwC+rtmKojhmyCPumGgvDbefTa0cr9GMYUZ2XfO3kThgTXJAh2EC9
         088ICxBBkjOyaHnuYmUq9UGfOZOJi1uPgyBApFYMsWOxa1R4hpFWQo6vuDvRQ5zP5RWV
         0AABlfc1oU3es6ajwX5IEpzoW3aDxczXOYzFR1rCOxrG7JPznNgiXOUmstwyUHvwce9v
         M/AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778103; x=1798382903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=zi7ePuhtwYistmsfX6wciaO+xU7/7Wuea10lrcUWYk4t+hXpFRYwZxjak2VPMumCzo
         No4jgRdHt7Ek0qMHQfhDZPt0cabjdt5eL+/dPxCeCE9cOj0x3ijh8m42hgysAAf+ee7y
         THwTs7GvXV0tzPv4aODphsKIQpqoi+T2mbU03Oi1P7CuPkHkVX90anGNOyJnMAbDLv/H
         sChcPGEKwGX0D7zlA98syh53kxgSiz9s3smmURP+cyOxf4kH+M52Bzrv5Hg/HSGzN7le
         lxn3p0/AJOP5e4NF2LyRhMYSfFHDWBfX3yp5BgJ+E8Qyg3iWTxjSSZDp/kgoJMz1aIxq
         gttg==
X-Forwarded-Encrypted: i=1; AL+hErHavFrlPGPBf5gA/es9DHCnkZQ45cLzVepLhOmpROaxMvmLVEddLxtocbEw4kj8AXMXZeFOr6OWr2tbnw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFzzph0Gl6k0WfShUb75vESXliMhdaqlZzCq05AuKoNhLNvbfZL
	zhImV8CWjw+lVmV+OrlaHLXEJHLNd4JUv77wAMZ5ykZtijmVjg6XIXkb
X-Gm-Gg: AZFdTZdst6/+CKLNL9kcpz8CmEWkeuI+uJvwibuWwachi/BRt2Ry8Eh6E5q3mBYO8L4
	5tHTjlpS9lOafk1WrC/AUyR0pKBBNpqgt+GSRiOwYsViIn/9GKHs6M/GLAsd9UNAjVl0nwjXM/p
	bbcL42e6PG9EIa5LoL5FaOOQ3PyHlZoQUSTkGEnMEcjQKiccXqpUqkV99NrrQIj/CmeAZj+5uGs
	i0HqXfWeJMuKR6Sf8SynifLiiqti4D5prJDIykInrpiMSHXOhQTOhUPo0QybTaa3S2e6IPI3UqQ
	R1YC43MwiwZTaBw8Rw4GKY0fHvEfPcLsOuHoIIXQBggaH1PJnAokgNRaEjQtE8Cu+t7yXo5pgMm
	Bkw0Hf8/H1QIjoyO77UkSsABmQzKdfSQzm47zKBedo2bOVUEGqRJHtNTtPKB0tmvskCXlJuDCfP
	Gm/dRB7gHSV0qCFGLknUz1cKnkchqnoTYO81gzNhDKGC2PiOqhVO0V4edSy8AvZau8GI9k3g6P9
	RHAZmpFwGSeeQz660pmM3D7hMh3QPmLRJi/6Wv6UZPzVdWZtJE3OCIq4tNP1Yir3OOHHQrZsyE0
	dHp1+tnlYcVS0grclZRQZRY2dM9RfUGt1DnwFNqr0T5ia/jIkvLPi7AuPmUs4Miiu5xROaqAslY
	G7z1qkx5l+WPhu8d7quLOLYgT6A==
X-Received: by 2002:a05:6214:c6d:b0:924:859a:3b59 with SMTP id 6a1803df08f44-924859a3b9emr27641976d6.20.1797778102857;
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm33855206d6.42.2026.12.20.06.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 17:48:14 +0300
Message-ID: <20261220144818.1169-2-ndokutovich@gmail.com>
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

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig() by
preparing the same KVM_INTERNAL_ERROR_DELIVERY_EV exit that the EPT
violation path reaches through x86_emulate_instruction(), and return 0 to
exit to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..c28892bf10aa 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,15 +6009,22 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	}
+	if (r)
 		return 1;
 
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

