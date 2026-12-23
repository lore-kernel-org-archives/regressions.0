Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063272;
	b=iwBU/1dk0GyGPZ+EvheR6KAzzpk+NYEL5Q6++QeTgKQemWD9U37AV7L4QMBfnTNqEpwC
	 KBLMjhBBZSv11EIX4wCKYXGX3tz7lioki+kK6LHjdYPv1JYzSo7ViCnA2bJDide5YXBd+
	 DmUXU3rydR5kNQMTZ74ErXA9gLBWTHA6gGbS2GUWPTa2/WIIhm3GavsUjoEZ+xWgGB0dP
	 w2T9c9UcndXoQYWXmcMtfFqajfbSJPfaz4ztGXLZVsSCV2uDClSluuKOhD5gGDNHb7OyK
	 Ry701q4jvIAhPqGhegRXVs76/Vpx4EItFJ+z+e42oraCZtl3x15oq0vzJe7x/xnRMYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IIU6VdsGw+7h9pfNpCR8vH84i7HLSjhG9a8kN3DV1E0=;
	b=tE9qjqXqfkENTWjEu+CU+whzFr+Cuw1sifVa/tmke32TwOh22WbWNTZyT7h0JTG+/I1c
	 zFwFYqnv5GSTWBJSraATSwFtoij5jYeL3fX64omCV7CUQk0F0up8vDhyUgT1k+2aYKUsI
	 M4F3gUHBvD1ZkVuFKbP9O+WaUUld90GeDLsXRrzoPrFOsDRvmOO4rP01l2mDK6REC1Zm5
	 VJEU5fxtzXrn82FjRNqLoXUu2LHGgLL0NbZAxGM24SNmciXkVLHCrr9Ufl66IQ0UCcivv
	 ovUoCiBxOt5Qf0fauV5GydKWx/VvILJ4Bo+j7XmT2SAVXu4GKvrIV+HyRcS/Aa7flag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8Zy6I7f;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D968B606A33A
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 22:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D968B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8Zy6I7f
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55fc7e8596fso27016141cf.0
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 14:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063271; x=1798668071; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IIU6VdsGw+7h9pfNpCR8vH84i7HLSjhG9a8kN3DV1E0=;
        b=x8Zy6I7fMq0RIOGwwGU3uLeWqPEk8+8GadJ8uyskFVSzQILe5/WxYzgZ1qQ3ee0DRk
         pbFqfxTZF0YESCzSuAgp9h9KjkwxJSxajVHAgwN4SaE0LlDPMiMicSbBXbkOkw2HKF51
         QtXyqR4/P6W+nhSk7uF7SnwR4ljSwOXHDE7LUuXaGv01+urZ7RQAn/oFIEw5eMIOS29g
         sZQFYMV5/1oOBvMkIZmoPPJg/RoNmZTYsRxucfxy94y5RxRM8be3VMzfb7tXnjn0IZE6
         wXyJq0iRwt1oR/i8ZJEq8sIW4fZB+YIQkYIK8oDkUCQI8giUyTINoxJiOMTd4PApXztd
         r6Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063271; x=1798668071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IIU6VdsGw+7h9pfNpCR8vH84i7HLSjhG9a8kN3DV1E0=;
        b=d8mDbMTvBNcfLstezell6y48XootyexG/OX6O2geVf7+pYlyKe9aD3fqiF56oX12se
         wigzKsgAqQLNJ7gGIppcpBsgbUFLunC9zfTU3+tsSOpMC+UzSVZaKcaDfbRLEohnh+Ad
         ZgY82Vy/kDWbFPKHRdrNhWunL+7Qan3ggmrylKjt0Od1kUACriH9nvH+8s4JU7IkNwGn
         dS+JWjVgbj5o9kB3ww6cutBnQX034R8w/EN0j5sVSHB5Lz5rQKdUdlbxkPJPJCjaaEZz
         tAUq0Ut2CEhcbCkcP+ySCHpHrMAixmARoZh+A6qBObc5HbfDHsAnehnk1C5zq3Fnmjd2
         TANg==
X-Forwarded-Encrypted: i=1; AL+hErFOjKdy+54Scv4dw0FPSSElZhmvcQEFIcbRFEK6KR/If26vAtiORc97KQVFdB6lgvuNL0gSzFfsY5cVmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGvcRCBh5+NlqqIlp7Z6cHzAnFLeGnYGWThLUrtDRqw0WCVPu+b
	1ZE7cjOQxZZAYd/xEcP1zYX8Exj7/SxAhYHUg9pc4fTVsv6wLYhbTTnw
X-Gm-Gg: AZFdTZc7+w2/+Nn7cmQQ1W2AmYvIdPSe265g0auu16OyBISawzLF3IPJdiYLUUx06a+
	nPF3ghg4ghhDY/AwkDFMKw6CBmu3nVRuFRlQfjMILlP7oBwu1ii9dDfdH7Z22/3HuBT+PSXbtox
	9Ifdfuowggwc7jAqHG/Zz1cuK8ehyzXlMwWxHGGo5orduy+peMugEExq7S8pvvAMGCjAX+XJZ73
	I2BysxGqocdD4msIxjw9eJQyYdrCFN7HiH2mSKv/hdJTKITogFEtSwBPuVbtG6sx+Qvd543b134
	N3CKZsmb/7x+QZBgtZHb4vfFdhHyjJIw4PtItJTqGWRqlu5ThCi7zNpGn7/TI0Yqhw3BsIUyDhF
	Yq5vXodYf2ilMSzU8DxDcVaSrc4ALZyYZ3w9bi+NBySxCO+TUNxW4dqcPgymmJwpsjRxwCSfTyK
	UoY9KThzRbh9v44zrs/K1no2VzONzyD0G0AOhCACb7wk9JX8p5SxyNiic3TXytgfpe3eBpPaeuU
	vSF/kgU+SYALbT7QtnqGayd5zM3tThvt6GPY6VFHXvqsRtJCj8Jqnln/hQC7+jH+jTzeY6rQray
	JEGFzvZ6bpJ2TKpgscEMR/2gnvXAkoyCSqSw54xFS1Vl8yaBhlIruUPwflFnHIGmNklBt/2mmtN
	YT2aRf4z+UlFIrVrZaaJyz+5Bzsj5Kn+bt5O+CrR0KNSLKts=
X-Received: by 2002:a05:622a:446:b0:55d:3721:8732 with SMTP id d75a77b69052e-5608f4d81c5mr132394361cf.35.1798063270640;
        Wed, 23 Dec 2026 14:01:10 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm119410256d6.25.2026.12.23.14.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:10 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Thu, 24 Dec 2026 01:00:56 +0300
Message-ID: <20261223220056.58-5-ndokutovich@gmail.com>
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

Add a selftest that maps the guest IDT in an MMIO page, triggers a
single one-byte MMIO exit to install an MMIO SPTE, then executes UD2 so
the #UD delivery reads the IDT from MMIO and triggers EPT misconfig (VMX)
or NPF (SVM) with valid IDT-vectoring information.  The existing
test_mmio_during_vectoring() test covers an unprimed MMIO IDT access;
this test primes the MMIO SPTE first.

Also add a second subcase for an external interrupt: the guest points the
IDT at the MMIO page, enables the local APIC and sends a self-IPI, then
enables interrupts.  This exercises the SVM EXITINTINFO type-0 predicate
used by patch 3.

Require TDP and MMIO caching and assert that KVM exits with
KVM_INTERNAL_ERROR_DELIVERY_EV, ndata >= 4 and the IDT gate GPA in
data[3] instead of looping in KVM_RUN.  Print the remaining data fields
for diagnostics without asserting non-ABI vendor-specific slots.  Reuse
shared descriptor and exit helpers and report results through the
kselftest TAP wrappers.  The timeout uses immediate_exit with SIGALRM
blocked around userspace phases so no pending signal can time out the
next run.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 191 ++++++++++++++++++
 2 files changed, 192 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..ada26150151a 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -79,6 +79,7 @@ TEST_GEN_PROGS_x86 += x86/cpuid_test
 TEST_GEN_PROGS_x86 += x86/cr4_cpuid_sync_test
 TEST_GEN_PROGS_x86 += x86/dirty_log_page_splitting_test
 TEST_GEN_PROGS_x86 += x86/feature_msrs_test
+TEST_GEN_PROGS_x86 += x86/ept_misconfig_vectoring_test
 TEST_GEN_PROGS_x86 += x86/evmcs_smm_controls_test
 TEST_GEN_PROGS_x86 += x86/exit_on_emulation_failure_test
 TEST_GEN_PROGS_x86 += x86/fastops_test
diff --git a/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
new file mode 100644
index 000000000000..eca96b63ecef
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
@@ -0,0 +1,191 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that an EPT misconfig/NPF raised while the guest is delivering an
+ * event (with the IDT in an MMIO page) exits to userspace with
+ * KVM_INTERNAL_ERROR_DELIVERY_EV instead of looping in KVM_RUN.
+ *
+ * Two events are covered: a hardware exception (#UD from UD2) and an
+ * external interrupt (raised by a guest xAPIC self-IPI).  The latter
+ * exercises the SVM EXITINTINFO type-0 predicate fix.
+ */
+#include <errno.h>
+#include <signal.h>
+#include <unistd.h>
+
+#include "apic.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "kselftest.h"
+
+#define MMIO_GPA	0x700000000ULL
+#define MMIO_GVA	MMIO_GPA
+#define IDT_LIMIT	(256 * sizeof(struct idt_entry) - 1)
+#define EXT_IRQ_VECTOR	0x20
+#define TIMEOUT_SECS	5
+#define TIMEOUT_MSG	"KVM_RUN timed out during %s (EPT misconfig/NPF vectoring loop)\n"
+
+static volatile sig_atomic_t timed_out;
+static struct kvm_run *run;
+
+static void alarm_handler(int sig)
+{
+	timed_out = 1;
+	run->immediate_exit = 1;
+}
+
+static void prime_mmio(void)
+{
+	u8 dummy;
+
+	/* Trigger a single one-byte MMIO exit so KVM installs an MMIO SPTE. */
+	asm volatile("movb (%1), %0" : "=q"(dummy) : "r"((u64)MMIO_GVA)
+		     : "memory");
+	(void)dummy;
+}
+
+static void guest_code_ud(void)
+{
+	const struct desc_ptr idt_desc = {
+		.address = MMIO_GVA,
+		.size = IDT_LIMIT,
+	};
+
+	prime_mmio();
+	set_idt(&idt_desc);
+	asm volatile("ud2");
+}
+
+static void guest_code_ext_irq(void)
+{
+	const struct desc_ptr idt_desc = {
+		.address = MMIO_GVA,
+		.size = IDT_LIMIT,
+	};
+
+	xapic_enable();
+	prime_mmio();
+	set_idt(&idt_desc);
+	xapic_write_reg(APIC_ICR, APIC_DEST_SELF | APIC_DM_FIXED | EXT_IRQ_VECTOR);
+	asm volatile("sti" ::: "memory");
+	for (;;)
+		asm volatile("pause");
+}
+
+static int vcpu_run_with_timeout(struct kvm_vcpu *vcpu, sigset_t *alarm_set)
+{
+	int rc, saved_errno;
+
+	timed_out = 0;
+	vcpu->run->immediate_exit = 0;
+	alarm(TIMEOUT_SECS);
+	sigprocmask(SIG_UNBLOCK, alarm_set, NULL);
+	rc = __vcpu_run(vcpu);
+	saved_errno = errno;
+	alarm(0);
+	sigprocmask(SIG_BLOCK, alarm_set, NULL);
+	errno = saved_errno;
+
+	if (rc == -1 && errno == EINTR && timed_out)
+		return -ETIMEDOUT;
+	return rc;
+}
+
+static void check_delivery_ev(struct kvm_vcpu *vcpu, gpa_t expected_gpa)
+{
+	struct kvm_run *r = vcpu->run;
+	u32 ndata;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_INTERNAL_ERROR);
+	ndata = r->internal.ndata;
+	TEST_ASSERT(ndata >= 4, "unexpected ndata %u", ndata);
+	TEST_ASSERT_EQ(r->internal.suberror, KVM_INTERNAL_ERROR_DELIVERY_EV);
+	TEST_ASSERT_EQ(r->internal.data[3], expected_gpa);
+	ksft_print_msg("suberror=%u ndata=%u data[0..3]=%llx/%llx/%llx/%llx\n",
+		       r->internal.suberror, ndata,
+		       (unsigned long long)r->internal.data[0],
+		       (unsigned long long)r->internal.data[1],
+		       (unsigned long long)r->internal.data[2],
+		       (unsigned long long)r->internal.data[3]);
+}
+
+static void run_case(bool ext_irq)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	sigset_t alarm_set;
+	gpa_t expected_gpa;
+	unsigned int nr_mmio = 0;
+	const char *phase;
+	int rc;
+
+	expected_gpa = MMIO_GPA +
+		(ext_irq ? EXT_IRQ_VECTOR : UD_VECTOR) * sizeof(struct idt_entry);
+
+	sigemptyset(&alarm_set);
+	sigaddset(&alarm_set, SIGALRM);
+	sigprocmask(SIG_BLOCK, &alarm_set, NULL);
+
+	vm = vm_create_with_one_vcpu(&vcpu,
+		ext_irq ? guest_code_ext_irq : guest_code_ud);
+	virt_map(vm, MMIO_GVA, MMIO_GPA, 1);
+	if (ext_irq)
+		virt_pg_map(vm, APIC_DEFAULT_GPA,
+			    APIC_DEFAULT_GPA);
+	run = vcpu->run;
+
+	phase = ext_irq ? "external interrupt: MMIO priming run" :
+			  "#UD: MMIO priming run";
+	for (;;) {
+		rc = vcpu_run_with_timeout(vcpu, &alarm_set);
+		if (rc == -ETIMEDOUT) {
+			ksft_test_result_fail(TIMEOUT_MSG, phase);
+			kvm_vm_free(vm);
+			return;
+		}
+		if (rc == -1 && errno == EINTR)
+			continue;
+		TEST_ASSERT(!rc, "KVM_RUN failed rc=%d errno=%d", rc, errno);
+
+		if (run->exit_reason == KVM_EXIT_MMIO) {
+			TEST_ASSERT_EQ(nr_mmio, 0);
+			TEST_ASSERT(!run->mmio.is_write, "expected MMIO read");
+			TEST_ASSERT_EQ(run->mmio.len, 1);
+			TEST_ASSERT_EQ(run->mmio.phys_addr, MMIO_GPA);
+			run->mmio.data[0] = 0;
+			nr_mmio++;
+			phase = ext_irq ? "external interrupt: self-IPI/vectoring run" :
+					  "#UD: EPT misconfig/NPF run";
+			continue;
+		}
+
+		TEST_ASSERT_EQ(nr_mmio, 1);
+		check_delivery_ev(vcpu, expected_gpa);
+		ksft_test_result_pass("%s\n",
+			ext_irq ? "EPT_MISCONFIG_VECTORING_EXT_IRQ_RESULT=PASS" :
+				  "EPT_MISCONFIG_VECTORING_RESULT=PASS");
+		kvm_vm_free(vm);
+		return;
+	}
+}
+
+int main(void)
+{
+	struct sigaction sa = {};
+
+	TEST_REQUIRE(host_cpu_is_intel_compatible || host_cpu_is_amd_compatible);
+	TEST_REQUIRE(kvm_is_tdp_enabled());
+	TEST_REQUIRE(get_kvm_param_bool("mmio_caching"));
+
+	sa.sa_handler = alarm_handler;
+	sigemptyset(&sa.sa_mask);
+	TEST_ASSERT(!sigaction(SIGALRM, &sa, NULL), "sigaction failed");
+
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	run_case(false);
+	run_case(true);
+
+	ksft_finished();
+}
-- 
2.43.0

