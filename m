Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778101;
	b=zpo7isADRh4an8gJNi4bmlfHZ9piizysbh3CJzwxaheXsRaBQD2yRWkUR7UallgDgfO4
	 s5SNUKOwJxuLCSpHMY1vEjzdqZvePLeyBFq3UjZX1/+iRLVZ3Gv2TUpsRSSqOstiuQkTg
	 +hRXM1cpjXI9Yy37QSF7wi0WakVz+6MKOTOF/fXNN4vjHGIyjd95cqzgnK76M4wNElcx9
	 JM84T1ezvh+Qb8OLsEH1MHK4QyHj/7MXlVxuXKI5WPW8g/aaFo3d3TursOinLDpmxv58r
	 HD4vV9uvp3gfbGvGP29peCn62EFQnAMhgG/Mh5fehUVXwZx35PvdpDi/8O3a2vyy6gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
	b=gxKZ5pEFognb/zrQ8DwvPVvy9OLtCoqXmNJTiTggVtPy8EUzLLrs2+Y+MyhAsOdxFSNy
	 gMni7LRvks+iRkjc3zxb//+XY+Ji5XGB3Tmr1TwKOgJC/DrGubHxOkU9Kj1CUwbyg1eRf
	 aI7EZ3dYmYUfVH7E2c0kOY1pv9eH4dSWS+OArDirpZCx27Y4HPdg33K/LFBDch7AqHtgw
	 gUszANktGsX+J9GCBgk1J0omcyTontWPwg0uv3bDsu+Btmw6SnNv/cyhCFqvvPK3wDg9S
	 ZX6NjPw0dRad6Y7g+z2SWiSkXnoFNeDwsw3UPdgaJSEm2CcHhIWeonT+GDrUTw9bgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyvRVAk9;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CE6606A680
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 14:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CE6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyvRVAk9
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952643d2dffso139526385a.3
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 06:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778100; x=1798382900; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
        b=ZyvRVAk9Y8wy9R0UWeN4ZBLmGVPmKpGz66l3uqfJp1TKCEVCm6HEKotWH8hUPCqTVs
         VXERbst0SY6ovSse+da6PKRptTWObJp33VtywK3wgYKnBy2v0bjx9eoRsvEuTbRUaiIz
         qVPso6/GxHb7+oQzqnSASf33b/SuA3vH2ODDG9Uiy9n4FB9A7I5aMCioQ6ZCOSbMNrS0
         229gwIfq+sqDlItBIbQht8ACcHxaTlat1hRiwPvR1pTfP2u3GJfjpFeFadCFVFdGzkug
         aWBLbQ2igDr03c9kaQNI0i5Yozq8as9d7ckO6GPCN79kXpiRsrUMf8s7q+aFwb41mrIS
         apKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778100; x=1798382900;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
        b=SF1/qllZInhT4266dWmClVST67LpHhYFlWkjOXfjVKvAJpuPGR0ZsdwXPqhCCcyGnC
         C4BZ8F3QKYfBXsATDdyT+86EQvYiqJrweHghmG/6zOiWJbRiLy8EpF6hM+lPlJSKWDLi
         GQrf8HPqRtH1FRgbnNbhDNjz3Fcqu3cMY+qfLgTMM/7jDyBM7csryR+DPGcuVPvZKqif
         NI+bxm0BzT40da41naThRcgx6Vhcs0a1kub4e+lyKAPTlLZR0bjyd4vYXxR5BmyBeqaW
         r7ysRiH/o5+932eUCc3AuvXHZnErWPeITJrtFP6o8BgTM7Dl/drQSNH6H3fj4obI2DiS
         byGg==
X-Forwarded-Encrypted: i=1; AL+hErG9CgS9Qo6X3kEHJfr74LJDDhRXQtebJAc3f6IBYolaQgrywmKMp4pcFEjPXsT7K2oYzAubWLaETxwwzg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGmOxz0KQzqKlL/IVp4CpvDeNk2UtiLrp3wS4DtqBGQHXKFp6iO
	RNnOb+UAbOIUEM1vSZKALTIinEPsFrw8fe60yndctDtwVzB0hvRkZ1U8
X-Gm-Gg: AZFdTZehkXsbxllU5juNWr1v3eX2VE8QlqXM1S2W9fkqe4VzkgomE4cQ/eXJVtIHLhW
	G0HSVAoHmA6TbwxS4Okz+wZ1IWS83saFPVR3vVZ0ochxD6GqFfhcuXEpkSUiRTczzqe7KsclNeL
	0o2/YlBilOEow4hNH0AqNdDWCAQ7+j+QPsx+0/Us1SqdlyNEHhm8qCYQzmtEO3++b+l5jWsuxcB
	2ZZN9+EklHgZevM76oVZI6gu1p3S1kyKofp/kWTM5ANQNY2RsGuyUtjg38n9AGLJTf8sXR8dAEy
	AxpEMBf7F/XwojhceFYgPEJuRfz6Qc+OO5Vz5k4FnEgUJo+6ksN2dDUv4mmgb3mh8ttUFgY74DK
	rWJJPi8BFVGJ/chWegDbDqNh0XRg65lmvtG80HCSgwZJuyZF8HtXdBoPHWxwf/QMMgkzALcNa/1
	LkohUPE27iG+YHfdLTg3FnPYCRBN3EwrhOiI6BeowY56VJHgD6Il4qvsWxMvntkJNDWZCQJejzi
	w3KuZ9Bpj9NgsQDj+QWn+6s2pY869GXkOS3b+WPpmItUAMFcQOBwrGRWuwdrsGtmNGe+piL3nl4
	AwRHhksGiELd7IJMa9k7qev1EUP5wt5CnFJZPwaKv/TRW91WhIDU0wAnVPdhpve7FRxd4EhZdsC
	xRKUIyVLDnUPpUXGrg8lrY5/dAQ==
X-Received: by 2002:a05:620a:a986:10b0:94c:9f66:c9de with SMTP id af79cd13be357-9520c22d641mr494430385a.73.1797778100355;
        Sun, 20 Dec 2026 06:48:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfee9c40sm356159685a.34.2026.12.20.06.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:20 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 17:48:13 +0300
Message-ID: <20261220144818.1169-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The report at=0D
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25F=
fHYBvVmVf6pw@mail.gmail.com/=0D
shows that a guest can make KVM_RUN loop forever when an EPT misconfig=0D
occurs while the CPU is delivering an event (e.g., the IDT lives in an=0D
MMIO page).  handle_ept_misconfig() treats any non-zero return from=0D
vmx_check_emulate_instruction() as handled and returns 1, including=0D
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the=
=0D
guest with the same event pending and takes the same exit again.=0D
=0D
Scope and validation:=0D
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host=0D
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.=0D
- Patch 2 (SVM NPF): the same enum-as-boolean misuse in npf_interception()=
=0D
  after 01cde4eaaecaf wired up its fast-MMIO path.  Code inspection and=0D
  compile-tested with CONFIG_KVM_AMD=3Dy; not runtime-tested.=0D
- Patch 3 (SVM): fix the vectoring predicate to test=0D
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero=0D
  external interrupts).  Compile-tested only; not separately exercised by=0D
  this #UD selftest.=0D
- Patch 4 (selftest): exercises the same guest on both vendors where=0D
  supported, using a five-second timeout per KVM_RUN.=0D
=0D
I don't have access to an AMD host, so independent SVM runtime testing=0D
would be appreciated.=0D
=0D
Fixes and dependencies:=0D
- Patch 1: Fixes 47ef3ef843c0 (added X86EMUL_UNHANDLEABLE_VECTORING to the=
=0D
  pre-existing handle_ept_misconfig() pre-check).=0D
- Patch 2: Fixes 01cde4eaaecaf (v7.0 fast-MMIO caller; before it=0D
  npf_interception() did not call svm_check_emulate_instruction()).=0D
- Patch 3: Fixes 7bd7ff99110a (v6.14 TYPE_MASK predicate).=0D
Patches 2 and 3 both touch the SVM fast-MMIO path and should be taken=0D
together (patch 2 first) on stable trees that carry 01cde4eaaecaf.=0D
=0D
Tested on base d36794e01533 with KVM and KVM_INTEL built-in, booted under=0D
QEMU/KVM on an Intel i7-8700K host; the fixed build also compiled with=0D
CONFIG_KVM_AMD=3Dy.  For the VMX selftest:=0D
- unpatched kernel: KVM_RUN timed out during EPT misconfig/NPF run=0D
  (looping until interrupted), PROBE_RC=3D1=0D
- patched kernel: KVM_EXIT_INTERNAL_ERROR suberror=3D3 ndata=3D5=0D
  data[1]=3D0x31 data[3]=3D0x700000060, EPT_MISCONFIG_VECTORING_RESULT=3DPA=
SS,=0D
  PROBE_RC=3D0=0D
=0D
Nikolai Dokutovich (4):=0D
  KVM: VMX: Report event vectoring error on EPT misconfig=0D
  KVM: SVM: Report event vectoring error on NPF=0D
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring=0D
  KVM: selftests: Test EPT misconfig/NPF during event vectoring=0D
=0D
 arch/x86/kvm/svm/svm.c                        |  10 +-=0D
 arch/x86/kvm/vmx/vmx.c                        |  11 +-=0D
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +=0D
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 170 ++++++++++++++++++=0D
 4 files changed, 188 insertions(+), 4 deletions(-)=0D
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring=
_test.c=0D
=0D
-- =0D
2.43.0=0D
=0D
