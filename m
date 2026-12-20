Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778111;
	b=hot+/UAYennAgXrWccakMk6vAaDTPBDwmrT1cp1DGjvjKBLI5RlorqnebEGJ6ByEol+t
	 sJwLsiQelxlb655FPBpIqpuzHuJVMfFULdQGcFO80G/u6nMBPsliDlweVvOjDmE0mThuu
	 3H6bvIukkkD3f/yCAWQW1B88DMlPD4qnZ/9SSXQZTmMR5ZF/CvieJ47E11PFWQYSrb6YV
	 sUmKRSdPs2wOMLJ4GjxoMC6tgjLCUAD3/w4b12ri9xXxC2xgOJAuWhLh5OWpLR/zLYjb+
	 TDemj4A6zSx62zhhRd0Aw9qbwNeEbzTIoCv5uj2Mdedx16ZXeFGpfO+Kph4W8Au80aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=waOeDT6MJa9EHhF+2uh9sJXdavkMyJ51jI8x6+KQtaE=;
	b=1PrI6n7PiZJ3gHhlnnMy24a5e7Jd5wD25SuICbWEPq/9wZbkHbYNkrZXyt+LdaStnswK
	 P/K8W8D0Zs+6xR2uvsad6UDRQ7wTuYvY/2VIKUqqU9xd5gPsgkIXlGZdn8Zcdo2JB8mKk
	 hAsjAjYSha8A0zTNKwPZrlL/usu/zDiXP+p7z5ETpBd0uszMdzp91/oo6+DOEs83RxmrQ
	 hUHG/igw2c672lgU5qUW3lBlaa/SJuKpAriWQMXaXMtzv71lEF6E2eoPA0L8zESFHlDFL
	 y3lbIxTUamhpQtWexi1IO4FBkyqZ3NSmq2qVRck3aBkhzkli96uDFPNaz9yiTy6SX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4L8rgpU;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B788606A6B8
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 14:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B788606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4L8rgpU
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-930c0f9c1b1so495542585a.1
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 06:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778110; x=1798382910; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waOeDT6MJa9EHhF+2uh9sJXdavkMyJ51jI8x6+KQtaE=;
        b=m4L8rgpU32p2cNVVvOLjGeseaDNsxbfIYkFfTLWJnWcLHrdof/zybFpvi77gk8StBi
         U6yUrSxxYJmX9vhkwifneX/5nzFlifQX6n1fNlVfroTP33T3PbhZNU9fOLUVEaWpN1mk
         rnd9tekJYW3tjmGMIiDfcl8xqnQhoc4hXfaYnaqog331YS471BNBrk6+zN8eE9eXm5l/
         Zh2ABIwIyF2gnshGSn4gXVYKC/3Ydo55fJM32N5Mosa/xz8teOm3VqeSwRbmuZFCqTHx
         lTUN9L3Hi/Pvt3mxChoeiMoqSOKspLeY66a/s9sFQ4ssYRqSdlQmWjb/i+BDke5lw2ky
         MYeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778110; x=1798382910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=waOeDT6MJa9EHhF+2uh9sJXdavkMyJ51jI8x6+KQtaE=;
        b=er0FZS+2CgsKmdd6Uj9r4Bgufr1qm1+CO6wJMqFptrCKIABsOCYKJ60d6ujpKUHPsd
         569ibkfmUZXy0IO6xDpweKRAb66Sl0iHppiFMaw1QBjOTaO6VqEeAD/RBtLTfcXMdTEU
         rVsXRUiMRms5Z2+pbmwyIrvy0ViWK1xuiXWbobRynwaOQalEBwmnu+NX8eKzmzvfqe6+
         33NJw3/yg2W/aw6BGpgwnqBT3J+NF0iLv7dDThiiAPzMnoISeZTFSWIBjLFbS8QGnQR3
         ZEkJQPIyizDCk5fX/7/grDLUbtsIeYcRnkhXXXqDllvWe6CtsGelrIX4BIgna47VwkE7
         8JjA==
X-Forwarded-Encrypted: i=1; AL+hErGYT3wG2u3563GVkG32VmWZck5j58+yxIBk90EDp9LnGj6MCFh+Nah2odtu/8MPO5sRK4eAnIHxRTZw5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uH1LUWL9+p6lZLS1K0SZgoQDGxLbgqVHLG2F9qUlzl/M94VnD/2
	7v0ZbfRLpS5sLNXMpAMboHAgVr5L2QwGHSQ73K9NXKGc5436nQtvDGT4rG0HX3f5Byw=
X-Gm-Gg: AZFdTZfNgH2kE+Y/SDJ2elMoshIoJnohiYAkWvPsm8CFhIOvnw/h4teKv6tC9owlMuv
	t1my0lr+k4q441S6XaEmRfbZKgz6j3UDcYKynPuXGQtArIctKE7pMv37vx+e34HWPSZ9UdonxWe
	3K/o1sue50cHv1OT0zjAaW5un++slTymbXfMX9XXOi2GL1nWAjouOjV72KZ+urwsVlBwm56eMsI
	mFBDx6pH2L+NLhXWoih2vGGDa5+apvlOk8vaq4VqBDhlwgtAe3buW0oY7u+OWgDvEn5peXiXn0e
	zdbAHfKx83V/VoHHul9MdxVnh518pm4GWtvTsY5lndj1A2W/XHOM4SHdGhOgHSuJKlaZgDwovt4
	Z2QrchqlFoTweo3izF5Eym5tnDCh+uQ5xnUrQWhORwC9+U/nFYZ0iALf0Tr9hsB0MOKcU1Ky8JP
	Wf/hY/2fqZVGNeOPZky4PPez7kCHwRvmr3c1v99wWdiuIxY4lk8biw4pfd2IzKIPUTh82nImQ+w
	Le0KmMl5Ryc9etnF1iJNUTkPHqnRC65U0myDkz30/rfQviaE5FrTFc7CdjOcbAvWNI5SN0dAJrQ
	y7MCZYLbUjEev7ebw9Srz/oIYyPwbkFWdrZYeOYsh129Yphh6G/FmFdlqV8qmdOKrTz71V6gwSS
	Kr44iewYnF5ZXuMGewuOyAKCVBg==
X-Received: by 2002:a05:620a:1310:b0:93c:5c60:c3bb with SMTP id af79cd13be357-951de86a027mr737659385a.62.1797778110389;
        Sun, 20 Dec 2026 06:48:30 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm349458985a.24.2026.12.20.06.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:30 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Sun, 20 Dec 2026 17:48:17 +0300
Message-ID: <20261220144818.1169-5-ndokutovich@gmail.com>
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

Add a selftest that maps the guest IDT in an MMIO page, triggers one
one-byte MMIO exit to install an MMIO SPTE, then executes UD2 so the #UD
delivery reads the IDT from MMIO and triggers EPT misconfig (VMX) or NPF
(SVM) with valid IDT-vectoring information.

Require TDP and MMIO caching, validate the hardware exit reason and, on
VMX, the IDT-vectoring word, and assert that KVM exits with
KVM_INTERNAL_ERROR_DELIVERY_EV and the IDT gate GPA in data[3] instead of
looping in KVM_RUN.  On SVM, verify that EXITINFO1 has PFERR_RSVD_MASK
set.  The timeout uses immediate_exit with SIGALRM blocked around
userspace phases so no pending signal can time out the next run.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 170 ++++++++++++++++++
 2 files changed, 171 insertions(+)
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
index 000000000000..0c7fc3d5b7e1
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
@@ -0,0 +1,170 @@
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
+
+#define MMIO_GPA	0x700000000ULL
+#define MMIO_GVA	MMIO_GPA
+#define UD_VECTOR	6
+#define IDT_GATE_SIZE	16
+#define IDT_LIMIT	0xfff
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
+	struct {
+		u16 limit;
+		u64 base;
+	} __attribute__((packed)) idtr;
+	u8 dummy;
+
+	/* Trigger one one-byte MMIO exit so KVM installs an MMIO SPTE. */
+	asm volatile("movb (%1), %0" : "=q"(dummy) : "r"((u64)MMIO_GVA));
+	(void)dummy;
+
+	idtr.limit = IDT_LIMIT;
+	idtr.base = MMIO_GVA;
+	asm volatile("lidt %0" : : "m"(idtr));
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
+static void check_delivery_ev(struct kvm_run *run, gpa_t expected_gpa)
+{
+	u32 ndata;
+
+	TEST_ASSERT(run->exit_reason == KVM_EXIT_INTERNAL_ERROR,
+		    "unexpected exit reason %u", run->exit_reason);
+	ndata = run->internal.ndata;
+	TEST_ASSERT_EQ(ndata, 5);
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
+	printf("KVM_EXIT_INTERNAL_ERROR suberror=%u ndata=%u data[1]=0x%llx data[3]=0x%llx\n",
+	       run->internal.suberror, ndata,
+	       (unsigned long long)run->internal.data[1],
+	       (unsigned long long)run->internal.data[3]);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct sigaction sa = {};
+	sigset_t alarm_set;
+	gpa_t expected_gpa = MMIO_GPA + UD_VECTOR * IDT_GATE_SIZE;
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
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	virt_map(vm, MMIO_GVA, MMIO_GPA, 1);
+	run = vcpu->run;
+
+	phase = "MMIO priming run";
+	for (;;) {
+		rc = vcpu_run_with_timeout(vcpu, &alarm_set);
+		if (rc == -ETIMEDOUT) {
+			printf(TIMEOUT_MSG, phase);
+			alarm(0);
+			kvm_vm_free(vm);
+			return 1;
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
+		check_delivery_ev(run, expected_gpa);
+		printf("EPT_MISCONFIG_VECTORING_RESULT=PASS\n");
+		alarm(0);
+		kvm_vm_free(vm);
+		return 0;
+	}
+}
-- 
2.43.0

