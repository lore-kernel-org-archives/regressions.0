Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786763;
	b=xUarlWD+84NYCQh3GdlQzKS7s162pnm9LuR9NzAP0i8+Pu01Ku/Ih2tJHQIeRdztPHEB
	 4tQ9g9XGS2aE6oW6v9Hrqara0LNhco6s63Yxfj7Jhb5vmcRPZGrFv96DRzQSG7QdgC86E
	 52kZ+GzrdpbzCeZcOXOMErs+2SXkBJpgf4u157u+gwDajAS7J2rP32Cy2V8VxBRXiwFT/
	 8qE5jt+rnt0XweK1QJNGNi9BdiQU9UaEVifxhwLl1R2W55RkYBsTzTozWBYQ7jiFphUH4
	 dm+yvCxktIzo6mGHlCiaNtOwX5Whdcl1J2R8WWM0fqhgYJzhK2/NnnFYYhjHq+xl9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
	b=Gq1Keo3DauOmHMiMBCqlfqTdY0HKXeNmTlxJ9CQUt5v/mXjiE2qfTojQwtwRIcOjRLL5
	 nA8i87Zoh9bdD3Ic1dTHL3Q+df0OcSzRu+i6xwRPQgLcmB0AXOFX69MJDZ2i8y3ngb7Eu
	 KhAu6u7DOrcB/xYnK8uQmXU8VVVhbV1VesJfi2yrjAh1hPykip+ZRcl/PU+mKhxcxt6FH
	 APBmOc+OyitrvaoeObEd+NWczXfkPlAROySFv1MWavk3CUzibmIEfm2x3QHWuF1L8x+eV
	 B16Lc+hNOVOF8N8lvBSNJ5Ckd0uBlPzYqLqhgBDMwWK7Z56QL3+s/HKJLdmh/Cy3dwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7CtgMsH;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09834606A33A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 17:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09834606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7CtgMsH
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56077e737d8so6104391cf.3
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 09:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786762; x=1798391562; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=F7CtgMsHN7UoGaHp3PXwNsxC9mZxr6jE2jGnJmaSdZgdvq0snfLDb001wO5D7Z8qhv
         fnbrJ5jNIQ8smImzplC4u64XI7vOnMS7DLOfnRmPSuJlQlC4N9gXPwBGmKuOdWTL1HFP
         sDdgshpoSUENf25RpWh65iOOO3ToG60ndARGoPiw7bJbxKLEFda9gsXyjhCRJcIcxMOo
         Oth2qGZqw3/bAqDxyG7y1G/ugyoDbocLaEf9tPxbLW55O7gTNNk1MbQZqj/lVwGUG0Di
         Q+uDczO0dYts/rnPcKR6MorvNYQEgnPiELOPVGBXxC/Qa3uHhQAO5JSUiVaa2JMBDAU1
         bRJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786762; x=1798391562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=YN1QqZDk5KRKn7uwz75QEkJp9umO7LMiB3aAHGgf091LfV2ESMCps4YLnJB9Gp4oPy
         YCQtCh4VdXW6qbrmzZAtMizQFK4Vdx9v5GkV1VEmsL7uy5QW5Kx9b7b4GsZct6lgIjKK
         hObj+Z0OP9pohmbKKlTEA189qWnWVrrFSofRSecLOQAtSKkmn++1I5nfyGSKBJ0v1mFh
         8kAOSXF87/MfwazZwGmBoS5MeIQsnCI9k9V5BpIex/+hxf7hmgbP+mYBTGKDKKolBUw7
         10PtlEekq26uUR5beCQG63NrZqDnSeCmZ+LPzQQOQh/kIBRcwlBrqMz3rSts8awwxsU1
         h/iw==
X-Forwarded-Encrypted: i=1; AL+hErFgAYZIOVoc59DPZXQWjPrLvCoZpVUN3nhAIWiehghdrjTtLI2FoP1omJ5tFpucbH4VaKcix5BkxMER4A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHFi1h/MjHfmPkHEXpU5SjmbnM3dUerIKHTJZRqrs0f3hQFzbz9
	6DzygMQv6cT+nEGV4HWS5Fcpmkh8nrTYNRzYQnIz3k9HVXs40f1P8Uvq
X-Gm-Gg: AZFdTZc6bIgvdEXhdUyquW1b84uY8sXvIH9/qC+HZQk/ivpnADUXYc9DzHU8Y647iIw
	pSN8OYUFGkOZl2ZoD8R56bRd3TRKQGBEEdSzF3S3GU9JdenZaiFM247wJO1oYljjLt/SX4bz2+k
	mz4KUiG5Uub2Ri9rmpiTp4OuiKvqtej57FompSVppbocaklj6g+W9v5aHyy7EIxRtTqAChF9HF4
	V2n2TGbFHIu+xvJec5ARVBbO1nhsCUIn2b8aAYVHvlgbn1NvU8J4A5eX3JETnwWsq8I0LKuBr7L
	Kyinp9J7MGYHfcjRYlP/fwR90+oWXaEVn3gqXCORjGJWxcMSnf/+vNmtrsS1AmMP9MJuhEVNhgY
	fqXVxAYJZFF2TEcQ6rP2xl9lJYd+jOdq2wOYnKMEtD9WeGCqoOiLML1Nf4N5NcRC4zrIyDqKWjt
	vED0DiqBYUjP/WQndtpG/w6TYUh3D0xM6dBK7jyqtuZwyQT+0JlAnPpG/eLEzJ7FWbNshJ32pPz
	07vJ3RWOSQkfpqhc/eXSMfXY2RqVhaJ8b7sqP33Nbh6VvcnwC84qoR1TJwNmtbJxfKXA8d4r3Na
	xMSyylxeb1oMHpozM02lGrER8+kMp5kWTnTCzzDDSPAynYV4sV96rhF+g4kRaCJAdft0t9Gb6cY
	B671rbRvFaAM6R/VZYpcO1KDVPg==
X-Received: by 2002:a05:622a:606:b0:55f:cf8d:7d46 with SMTP id d75a77b69052e-5606a6fc2a6mr73706091cf.37.1797786761929;
        Sun, 20 Dec 2026 09:12:41 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248262c88dsm19564236d6.1.2026.12.20.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:41 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v2 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Sun, 20 Dec 2026 20:12:29 +0300
Message-ID: <20261220171229.35156-5-ndokutovich@gmail.com>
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

Add a selftest that maps the guest IDT in an MMIO page, triggers a
single one-byte MMIO exit to install an MMIO SPTE, then executes UD2 so
the #UD delivery reads the IDT from MMIO and triggers EPT misconfig (VMX)
or NPF (SVM) with valid IDT-vectoring information.  The existing
test_mmio_during_vectoring() test covers an unprimed MMIO IDT access;
this test primes the MMIO SPTE first.

Require TDP and MMIO caching, validate the hardware exit reason and, on
VMX, the IDT-vectoring word, and assert that KVM exits with
KVM_INTERNAL_ERROR_DELIVERY_EV and the IDT gate GPA in data[3] instead of
looping in KVM_RUN.  On SVM, verify that EXITINFO1 has PFERR_RSVD_MASK
set.  Reuse shared descriptor and exit helpers, check ndata >= 4, and
report results through the kselftest TAP wrappers.  The timeout uses
immediate_exit with SIGALRM blocked around userspace phases so no pending
signal can time out the next run.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..59f8c571fd22 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -81,6 +81,7 @@ TEST_GEN_PROGS_x86 += x86/dirty_log_page_splitting_test
 TEST_GEN_PROGS_x86 += x86/feature_msrs_test
 TEST_GEN_PROGS_x86 += x86/evmcs_smm_controls_test
 TEST_GEN_PROGS_x86 += x86/exit_on_emulation_failure_test
+TEST_GEN_PROGS_x86 += x86/ept_misconfig_vectoring_test
 TEST_GEN_PROGS_x86 += x86/fastops_test
 TEST_GEN_PROGS_x86 += x86/fix_hypercall_test
 TEST_GEN_PROGS_x86 += x86/hwcr_msr_test
diff --git a/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
new file mode 100644
index 000000000000..9c20b84791e6
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that an EPT misconfig/NPF raised while the guest is delivering an
+ * event (here, #UD from UD2 with the IDT in an MMIO page) exits to userspace
+ * with KVM_INTERNAL_ERROR_DELIVERY_EV instead of looping in KVM_RUN.
+ */
+#include <errno.h>
+#include <signal.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "svm_util.h"
+#include "test_util.h"
+#include "vmx.h"
+#include "kselftest.h"
+
+#define MMIO_GPA	0x700000000ULL
+#define MMIO_GVA	MMIO_GPA
+#define IDT_LIMIT	(256 * sizeof(struct idt_entry) - 1)
+#define TIMEOUT_SECS	5
+#define TIMEOUT_MSG	"KVM_RUN timed out during %s (EPT misconfig/NPF vectoring loop)\n"
+
+/* VMX VM-EXIT INTR INFO / IDT-vectoring info fields (private asm/vmx.h). */
+#define VMX_VECTORING_VALID		(1ULL << 31)
+#define VMX_VECTORING_VECTOR_MASK	0xff
+#define VMX_VECTORING_TYPE_MASK		0x700
+#define VMX_INTR_TYPE_HARD_EXCEPTION	(3ULL << 8)
+
+static volatile sig_atomic_t timed_out;
+static struct kvm_run *run;
+static bool is_vmx;
+
+static void alarm_handler(int sig)
+{
+	timed_out = 1;
+	run->immediate_exit = 1;
+}
+
+static void guest_code(void)
+{
+	const struct desc_ptr idt_desc = {
+		.address = MMIO_GVA,
+		.size = IDT_LIMIT,
+	};
+	u8 dummy;
+
+	/* Trigger a single one-byte MMIO exit so KVM installs an MMIO SPTE. */
+	asm volatile("movb (%1), %0" : "=q"(dummy) : "r"((u64)MMIO_GVA)
+		     : "memory");
+	(void)dummy;
+
+	set_idt(&idt_desc);
+	asm volatile("ud2");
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
+	struct kvm_run *run = vcpu->run;
+	u32 ndata;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_INTERNAL_ERROR);
+	ndata = run->internal.ndata;
+	TEST_ASSERT(ndata >= 4, "unexpected ndata %u", ndata);
+	TEST_ASSERT_EQ(run->internal.suberror, KVM_INTERNAL_ERROR_DELIVERY_EV);
+	TEST_ASSERT_EQ(run->internal.data[3], expected_gpa);
+	if (is_vmx) {
+		TEST_ASSERT_EQ(run->internal.data[1] & 0xffff,
+			       EXIT_REASON_EPT_MISCONFIG);
+		TEST_ASSERT(run->internal.data[0] & VMX_VECTORING_VALID,
+			    "missing VMX vectoring info: 0x%llx",
+			    run->internal.data[0]);
+		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_VECTOR_MASK,
+			       UD_VECTOR);
+		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_TYPE_MASK,
+			       VMX_INTR_TYPE_HARD_EXCEPTION);
+	} else {
+		TEST_ASSERT_EQ(run->internal.data[1], SVM_EXIT_NPF);
+		TEST_ASSERT(run->internal.data[2] & PFERR_RSVD_MASK,
+			    "NPF error code 0x%llx lacks RSVD",
+			    (unsigned long long)run->internal.data[2]);
+		TEST_ASSERT_EQ(run->internal.data[0], expected_gpa);
+	}
+	ksft_print_msg("KVM_EXIT_INTERNAL_ERROR suberror=%u ndata=%u data[1]=0x%llx data[3]=0x%llx\n",
+		       run->internal.suberror, ndata,
+		       (unsigned long long)run->internal.data[1],
+		       (unsigned long long)run->internal.data[3]);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct sigaction sa = {};
+	sigset_t alarm_set;
+	gpa_t expected_gpa = MMIO_GPA + UD_VECTOR * sizeof(struct idt_entry);
+	unsigned int nr_mmio = 0;
+	const char *phase;
+	int rc;
+
+	TEST_REQUIRE(host_cpu_is_intel_compatible || host_cpu_is_amd_compatible);
+	TEST_REQUIRE(kvm_is_tdp_enabled());
+	TEST_REQUIRE(get_kvm_param_bool("mmio_caching"));
+	is_vmx = host_cpu_is_intel_compatible;
+
+	sigemptyset(&alarm_set);
+	sigaddset(&alarm_set, SIGALRM);
+	sigprocmask(SIG_BLOCK, &alarm_set, NULL);
+	sa.sa_handler = alarm_handler;
+	sigemptyset(&sa.sa_mask);
+	TEST_ASSERT(!sigaction(SIGALRM, &sa, NULL), "sigaction failed");
+
+	ksft_print_header();
+	ksft_set_plan(1);
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	virt_map(vm, MMIO_GVA, MMIO_GPA, 1);
+	run = vcpu->run;
+
+	phase = "MMIO priming run";
+	for (;;) {
+		rc = vcpu_run_with_timeout(vcpu, &alarm_set);
+		if (rc == -ETIMEDOUT) {
+			ksft_test_result_fail(TIMEOUT_MSG, phase);
+			kvm_vm_free(vm);
+			ksft_finished();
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
+			phase = "EPT misconfig/NPF run";
+			continue;
+		}
+
+		TEST_ASSERT_EQ(nr_mmio, 1);
+		check_delivery_ev(vcpu, expected_gpa);
+		ksft_test_result_pass("EPT_MISCONFIG_VECTORING_RESULT=PASS\n");
+		kvm_vm_free(vm);
+		ksft_finished();
+	}
+}
-- 
2.43.0

