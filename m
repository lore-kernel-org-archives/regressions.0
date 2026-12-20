Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795656;
	b=fm2X13WGRtQGyI7tvcSEuoKt8qva1N12VVBaaHu42sePM432/+hcubdcQu4QvdTjIVIc
	 uNilydGlhnLyIWoyycTYjeAAaQ+jeG4FvJrZBCKQ+WtsczYY8tNFCQBVWp1CN6b0Vn7M0
	 qbZVqLQ0GeP07bivONwldOL0tBYOkAF/duqN1Td3VM/Ig9OmLO/eCOiJbYSfj1yGEThWS
	 0cpDKMHe7femuKk39rasVzo4SO0JiBM2FbTrqyKOIKUNGL2beE9w+uDxTUiwQjHX0yleT
	 XPjJ/MtY+CIImFlx5nOpM54Mpz75mlLb8OW9KNURuq/j8HI+rk4l17zxfh9suTsq25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
	b=Oay2RjlobkvrRJZAkHrsKZ1ByNe+RMuNsfyfXTdLmNlkM6TkvoUi7FQuUZhcLa1Tln1U
	 UQIp0PniWbtPzKz6f6aqt3nX+UflIK1130UaTtWM/iQG4F5jFK8Sb6FdIMH2IkzMxaZT+
	 c1OEoD1xybeJ7+OI5HuecNPDCPY3p1iwwbvhaKuYhwsBGIxORFZmdumVzTun2ly9y5Cor
	 x6/Y+Zkm9RyDiZIpvDvY23A4N1KR58RrOvBldxUoyJqW62kjP7VTxP4KCfGgzCg4ycvXS
	 8cYKZHY4nNA/biTbPcEj1VjBsjU29iL6bUdCRJKg4K2+cdOl28lClOdwHV8Sad5SB+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqr5Ujjz;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA31606A332
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 19:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA31606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqr5Ujjz
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9248aec7696so2070166d6.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 11:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795655; x=1798400455; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=Hqr5UjjzV+k3WvFWuTjCmO960Lvo8UpTURHYVUw8oUdhopVmH7Xmhj/LeA6vY56kEH
         4+kP3hu9p5WOf0qPu2wHQrYAO9rAVMgsn2EnlghRnRGrj+DQxbrTVIRqLa8GVqk+N1C1
         WbV0dY7/qBtR+87/xslIRulrKzx3IXWmJt3WqAiylioyTyow1qNmbbKoQKOpEVXdKghj
         Jqjx/eA6DTrNfkhzzAeEQq7Mxi6ZA5WerxIvEr6fe4biUL4S3i6Ip1TCRkuFyzAyfBCf
         vk7ASf85RDyU2t57J44TkaeG2tPqTJVwygAnXr6iMEKY4wC1F3t4NqdXy0Hmevd5AaVC
         1IMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795655; x=1798400455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=xGbf2FTJkORBX9WsvgjGwtl6EKoHxr5zhTTCLCdx9pYDkGbWoIYULddwg6JNNYwi4Z
         D945Eeg3a8jcEXwGUKEmSVklkNp3MSnCttLVJTPQiKftOCyxcEquxnAsQZmrkWQlNDlL
         tRYLHpL8DFlQeXbFXEro9WMvkdDwZGJMWwScOohHPvObUI7YfBUbnA+6IJ/JzMH7N+nW
         iuJ6DesLuDwVxFVbAQC2kG+sl0or8YzZSeDjhSjHZ9h4ahYlpBXg6SffgWM6rvYisBND
         QJcLy9gB3POrj7ZaUTBAXenSNc1VG5AucG5aBnMp0mjiLbfBYu30+220nFrt/Dc1P2Ge
         h5hw==
X-Forwarded-Encrypted: i=1; AL+hErGa32gaCwxk14apQ6w2fpQeE/etHnHIv/xYCKzAJdeZga3DrryNuz7an44vKgkEH2t/r6MjuiitXWoGfg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHl/50sIrhVlp1spmjeKa/ajvQbfZxV4eEBslnD4zLdkB1OJ/ot
	GPEmG8RHCaftl6pzabttAXYVp9y+5cyuo9zN0oDLD+B8DmjCXBILpY7+
X-Gm-Gg: AZFdTZe8wagnqQJTZt7x8PIKxG3TWduvEDuwgnTEY0tAUqXhf0WdYtHOxYiJeQf5CYJ
	AqLyIjui5hHa+ceMc7vYDSY824hGiUe46uQwIDsuuhfPVlRrS2J2nCEJuEk5UoXb9zF/HcsRGiY
	giXDirAninplBHC5ZFR03MaN2xOospTOwq4gYAsd7uqjLY0+bxPiqG5s5Q2ccemQg/5yPlxNgep
	iStbwdicLqNhOvyV7F1NaY+KBCi8qhym2feB0iNaygAN60QH0fQwGJ5mkb8d4SoXxJ42tSVof2O
	4dKIQSyeQptTMbCiHxGkDAhvcnNC2VomGkOT0OcfHr0bQeFud1F3+HPtGyrqb/dfcxbiOMPyjme
	GrkS35WS8IKqYQjTILMPXAPfBJYOYV5F2If6jvBQDTB4y1sIyrv5qMyMBpsMOv1Od3rmDpe4Sjy
	C5YS8NwvRatTwkmB/8E1cnsugUubW77/lu1TAHfa1y2GR7iKo+NM3q2QnLbt8TOBqWZcGW6L5e5
	UxZ0wrFFkW7SXEXoQGCcwt5jz2VNfEUexOgvbuUTEQJvH0OWXpdocAFyvq+7+Uzzy6OZlVZQOCP
	S0JJNVLi6Lq/HXHnW9gZqaO/BlaM4YF+Kme4J0Pki33+aTcW7WHF4tmzRZdDZWkl6XMi2SJ92Sk
	LBi08FYDn65uyoGTosFRV9BPcZQ==
X-Received: by 2002:ac8:5a05:0:b0:560:7938:dd6a with SMTP id d75a77b69052e-5607938de83mr39011811cf.11.1797795654591;
        Sun, 20 Dec 2026 11:40:54 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm31318881cf.22.2026.12.20.11.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:54 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v3 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Sun, 20 Dec 2026 22:40:38 +0300
Message-ID: <20261220194038.58967-5-ndokutovich@gmail.com>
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

