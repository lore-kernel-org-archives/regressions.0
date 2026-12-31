Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743629;
	b=trL+dQ5NIR4F0GpBFT9NK7yx4MPqbuzHXOa0kxcAeb3UFWz+9q3fPLMYKpMvMcTog7Of
	 CgF2PKVmSCTxN9kWScdSojb2NQOSLlfKkeSqj7VYL8hSyU20mpBV5rLz5GNrMNKxDHkvT
	 rPnsa9kFXWIDe7q7HKZHf2MVtVlh1ZgusQFhfpNXU9o6+Ivz0Btd1T+grLpk6QhE4l6aM
	 bCYkuD+T2se2mhFCgwa9qDhEbs4DGQ4DmGLSP4YJP+Lc0V2SjFVWrcRydaEk1vjuoM0Hi
	 rtv2qpOitULvp0hxTW67caD9bdl6I8sBggdcv9OWxetllvYaMBmwvbERC+8J8wv9hDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
	b=DoUiaVBW5FBxb9HadnQdPT+jt4blKEVKJHD3kstlD9U2cQ4gEq/vOOtDWZiKkNIbdci3
	 iKOOHFeqsAcsq2p9XvDzpdnm2kpV7yRuwjQKUrwZmOLhgXM4UyP3Q4hPxJ5K1KqquUuY9
	 l0w1kmjqKWY1M9MfADluwNekd52hLzHhxucdyDaG4BMOsr6cprXfryI0hj5ok1UokebM2
	 kv4u+VBI14UYCpnddUaeOqjrbQieZeXQV/BFa6WNdzNMWdoBexoB0ttlt8V+S3DTNqFY2
	 t3WV0nVaDRM9i1Y/HXaeFQC4WMbGKbXjqwnSW3Rpp6pGnW/v1hyYLJGJC2ACfcTzeOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2seDJBO;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8C2606A687
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 19:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8C2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2seDJBO
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-734e9f2ab98so4896929eaf.3
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 11:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743628; x=1799348428; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=t2seDJBON9j9NmoOMHsW266NSP5E9f4+442F3tWASv8ppBiiFOVLTdeQg6sVZ6JZXw
         UUtCOz2ieN3lqUKzv8WEC1X2CkaVDmU1Alzp1gk0/bKN6xik6JR2o3vkBxuOXUthPOrJ
         xyCU+PYnNTWHCq/GiPcTKU2saAq3RQiRO1qjlWD7igl+E6pk5c5J5dVEz7Kf7Km349O1
         lQwnnm90H1hVJvvohIshkeMa16qps/jYjxnGoLXfV0PS8sGmDoDSEtJvvXRukOUK2HQg
         T0vm4YHELwLAsyBXFRvDR2aO4Eek5FQ4DcxCGzUgJT64s4YnOXwJ4ENlBaaeEl5T01s6
         51Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743628; x=1799348428;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=aDdGKZrBA8Fn8zN7hCjMnYRtkRazsM2IJX3zLoKM+RM1sM8TzpOJJZ499L72/d896t
         NrRbd1n4HBwlDWD5Vl/N/ukf9GAoTLmOYdWYCd7OG40Fg4gIvRrXvt/QE7HQIWL9d/OI
         1fPP8Blyl07vPI3cUdrxqw2mB69x1sSQcIipzel3unTdvvZaAboii34oWVjxcE4ImONI
         A8R8lOrho+qQWoyOhwJfVO6g7fEy0LSApHkQKhN2Vau0xh6qrJSzPWrB6tg+/R5iCfQc
         Sno460ESUrJMsVN4gTaxU91C0QgKG62aLo2XGX2L86CIvwkCdoAUqLwRAobZtP2g9lrF
         hdjA==
X-Forwarded-Encrypted: i=1; AL+hErHciRDYa2Wqlm6npAwg9k0TDdwWReweIJXuqTFMeeT05X90+G09jDKR82iSOpBXuHfr7ACdagli97BKtw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGgjqBybeVnRsDP0Ohrdu4BfeFqHSLblhDSGVXwIdPjXeObsWKG
	8gLjFy4FLjjB84I9BJrAx314QjTXQhPjooDPKEEPAnBfLtVLb107iEXd
X-Gm-Gg: AZFdTZcIrvhsts3fNB7baDE/dFn07liSm/BEoOqpeNZ3f/EE795ffpLpR1EX5HQWh2U
	vzwXuFYCTgdBA0/c9AY5ewvGoPjmQVmT+tQFlQ2vW9fy0ggpVKbMWMmrmlSvW0yZkKfOBakHLPU
	PQ5IUUnmK8vUX+c+RYmKmDkYO3shq7L8MhcSRd9TpPvD9kNOfG1kdDBmLAseXCOWUiAg0RPTjOm
	9eWRMNOMO6E9qW2pZ3EzpuqSau28LVRKW4EhJMp4Y4ZZG3HJBp6yKQHDPie6H32rh7bEjXTL8DX
	k4r9jVdv0l4iAqiBZe5wLS1Syx85wE8dm2SgH/qYYmrKzEPx5BNQIH/P2ogB/0h1jmESADCag5Y
	TpVZH+3Oy3JMYaSVRx4ELcF1njVXENpcBAhscPF32WIoFnSABHZMZIf3lpUO4NknVBXhHTF/Xmb
	fHB9AOYMbK1x+F6+vNotDi3KVkozBL3xEJbjfHhuxBnlK2CfZ+4GXzt/KmGs3KuqcbINJ5TBmf5
	NYl8o5dTCCocCQBa0aMwR1i/ZlSnXGPpodB90vMolLqzebWxne6BB//3f9GqrTyNaDfq+GESI0l
	B7GZrMl1DrsgWZ7GnccyLUyd+Gx/lnK4AhUc6POJp785W+W0SP65RxqfhQ79IzUXNUE2cTocYPB
	EF/KAZGyzCp7Wn/Z1fxRgzI/8zEohZQc/I2P0tc4=
X-Received: by 2002:a05:6820:c746:b0:71a:eb63:f39e with SMTP id 006d021491bc7-73ac69620dfmr19248806eaf.62.1798743627901;
        Thu, 31 Dec 2026 11:00:27 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:26 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 0/2] userns: don't ask LSMs for CAP_SETFCAP on creation
Date: Thu, 31 Dec 2026 13:00:21 -0600
Message-ID: <20261231190023.147890-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 2397c70f7645, which is new in 7.5, SELinux and AppArmor
policies that allow creating user namespaces can still stop them from
mapping uid 0. In Fedora, the lightdm login screen is gone because of it.

v3:
- Revert the two commits, as suggested by Paul, instead of skipping the
  check in SELinux and AppArmor.
v2: https://lore.kernel.org/all/20261230130025.11225-1-danishkhateeb03@gmail.com/
v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb03@gmail.com/

Mickaël: this means that denying CAP_SETFCAP with Landlock no longer stops
a task from mapping uid 0 in a namespace it creates.

2397c70f7645 is marked for stable, but no stable tree has it yet.

Danish Khateeb (2):
  Revert "userns: security: Inform LSMs of capability check during
    userns creation"
  Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid
    0"

 include/linux/security.h       | 2 --
 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 9 +--------
 3 files changed, 3 insertions(+), 13 deletions(-)


base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
-- 
2.56.1

