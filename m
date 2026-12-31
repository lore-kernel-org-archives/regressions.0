Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743637;
	b=vqJFXGw/5eJ0FkQQ0mnL0IbNvxYKS3GftGyYsUgSoeTRlwxebm8OKYlWFli/OVs6QsI7
	 SgKOEgty3nSL4CUTtUVnWjWAjJGqTBS/F8tH+WS+fbdd0/AH68oNrnAcN/ifMVH+OEssZ
	 qWycL7ns7/2KtiksVdJGUNj4BoKeMbtaR5/KE/ameEjNqPFyTMmkSR04ad5ktjRykgnez
	 ZnM2/7oFWFLWj4AIufr/N5q5MzbcbvTzqF48NaqdcTACTOu69Dcy5nUdeUisBvQ41OHpa
	 cnGTG1hIooTXwre8dooEIf5ISLdaf2cnRA5mepwJoXF+QNDR5JEZOKKHT9UeSjhfRMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
	b=xkRz0Kw5P5pbjjShdR1dZivk6/0Q0pS4l2X4+dyZDiqzKfiMNMNAIlnyywhwVzvc4ldv
	 E6EHawNeGd1CAyEk29dnMR4FuVYGq192jssLuHnoP2eOxmLfpaZxME6w5wGU8rlSKyGrA
	 fS2ZwEQc7vLGX6Hbpq9paSMySFQ4H1OMIy3EYRbOpoCo9Ms1MUUThaTTcV310lc3zLY1P
	 7UTngFrhGtjcXyB0AypRm2Dvdx8rO1LMcvUJd2zcu2sKgwa5VE2OJj6RijivZdhJDKn/z
	 gJShv8ssjuXOzQO0+ReI3FwU/+9TtJLVcp21YJDfqXXtcsQCoyg4qhTiUbKc+Bl1Gog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+uucic2;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C05606A689
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 19:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C05606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+uucic2
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-730d908d5bdso4593766eaf.0
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 11:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743636; x=1799348436; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
        b=F+uucic2IgR7VDVkkoFqBMLdSxnwnj3bKEk3pIqViQFxf25YD9Rikax6AQ7h3of/Ha
         VZaLX4OvlzZOEUp9f2V3k97/+sANy9CNK9R9PZKymT8+XDFoIE8z66cRUfVlQ0xDaZyr
         pdx2ok663HJv+M4bAyRu/ZJjUoaMeZU4rtaeocESsFNtImEfvWr2Ois9JA123ZiseTd/
         Yx8VS7dBzkZYup1rERniTzeKMU29RCHBEDquYd5FJeSPDjaM4Mz5LBCU/93blEwY7vUT
         bhkTLWX1wEHrByuh5yyFWU/ZYIxhEblgF4CZQeX+/MiDxWEU8A9yA8HiIop5NDjV+TZU
         P8+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743636; x=1799348436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
        b=QgzWm1VphuGO2IVfm53v9k4OYxSIAc5bt78X7Kn7xSTCkC+hbPQVC5fm+mwBoOF7ZV
         LPTzXqXnaoojw56LZ5eJYPW6+HQx+zvAPPXg5tMd3BuEWK3iwxoVat+eHOtQgNn4hcuB
         ZeYfZWWeomXcjvlcHEBg2+SpMeMXnhw8oAS6Qi6CnqPgai3luIRlQq4K834Qg7jdSqy6
         z42I5veRjJWDqsHklWaGgW0RGxI/ygoZgb+mEHHc3tjjfjQMVWDFeV64lAOZyTnD4P82
         HTjGcyzciF3fjpqqHaTwarvDqPmXoc4nrWTCjt6Zaxhf4qkc1sCWNaoyy0muYNCj9c3Y
         unbQ==
X-Forwarded-Encrypted: i=1; AL+hErEsG8T/r1OZ4lqG57b1TuCLtXOOnKzF/SuSvRUyw6QO9rZYK07K9MpqC39MtfJWcYnHJ9GtpdKPq61sMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLLFNUVPh8PhUPB/cbuBgD+T/7ns3vWh/rAl2mporlDFosIWxQ
	v0dmApZMxBT8SwwFqIngCu1GDrJ3VeeNWZZfL5+ALA5rAh0ojxu0Q+Ek
X-Gm-Gg: AZFdTZfk97oF2AhOhL8FXsZbovwDg8eEgbo7SmHg3cfXW3VYCz8aIjic3r+CdmqLrdl
	FCn9SKArhHzGy4b5RgZdpMBXi/ugzqWK3o/lL4OHruTkI2mlvdGhs+/fKCdXtmIhYTvUQ4AK/mv
	+c4Z43kM2s2ggtWhkoZhvw1x22ZWmuIO1d+R5bM/SRX7i6PoDwEJgCedinwIumMLLbyVVNIC/gW
	s7XBu7pw0autihmu/0QP4SSUELkylozlhAbrC40YJ67auTAVoahJ9Er6duPIQ73zcGjk3wzYtb8
	22EnZjQvzBf/YPOWxyHjMEJrWKS4z0cvLHBNtQ8Z47E9hRwGIXLPgaSYoO1DSVt1bBpO6GV56to
	2OQiocun+ytOFoTtLIz1pjWUcn8IKToXgLgPqiup1K7eLF1twTYW0+mvz1fTIe038HDrVAcmUdp
	UOpOnkmtbWeMh3fxD4lwVd9haiM6yK7NQRXfqeaYIG9zkRl+bYyivhwPMTxQ5R4h1HFUMXURhkg
	iZ5Bs+aRp4TWd916xAC+B2vMe7eOPy0527G62dgmQj/Kdx87SWbor1yarS5+vINKuMRRJWl9OV1
	xKJtiySiyof7pFM+MHi2jJeI15pn8Tswd5nBG8pYOTTytYa8XBoiUJgbcrrIDPrv5zR38U5V2x5
	uUM/sDxR19RVF40ZGMw==
X-Received: by 2002:a4a:ee0a:0:b0:750:d75d:c46a with SMTP id 006d021491bc7-750d75dca0dmr12792475eaf.37.1798743635565;
        Thu, 31 Dec 2026 11:00:35 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:34 -0800 (PST)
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
Subject: [PATCH v3 2/2] Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0"
Date: Thu, 31 Dec 2026 13:00:23 -0600
Message-ID: <20261231190023.147890-3-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231190023.147890-1-danishkhateeb03@gmail.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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

This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.

That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
created, and if they deny it, the namespace can't map uid 0. Existing
policies never had to allow that. In Fedora, xdm_t can create user
namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
two of them, fails there:

  bwrap: setting up uid map: Operation not permitted

GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
there is no login screen.

This reopens the gap that the commit closed. As in v7.4, a task can map
uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
Fixing that needs a way that doesn't break existing policies.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Suggested-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
    
                                          before    after
      Fedora 45, SELinux enforcing:
        lightdm login screen              missing   shown
        in xdm_t, as user lightdm:
          bwrap --unshare-all --dev       EPERM     ok
          unshare -r unshare -r           EPERM     ok
        in xdm_t, as root:
          unshare -r                      EPERM     ok
      AppArmor, profile without setfcap:
        bwrap --unshare-all --dev         EPERM     ok
        unshare -r unshare -r             EPERM     ok
      Landlock without CAP_SETFCAP:
        mapping uid 0                     EPERM     ok
    
    The root and Landlock lines are the gap that this reopens. The namespaces
    setfcap_test selftest passes, and the results of Landlock's cap_test are
    the same before and after.
    
    An LLM was used to help with this patch.

 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 8 +-------
 2 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index 370961fde45f..91232053775d 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -86,9 +86,8 @@ struct user_namespace {
 	kgid_t			group;
 	struct ns_common	ns;
 	unsigned long		flags;
-	/* parent_could_setfcap: true if the creator of this ns could use
-	 * CAP_SETFCAP in the parent ns at the child ns creation time.
-	 */
+	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
+	 * in its effective capability set at the child ns creation time. */
 	bool			parent_could_setfcap;
 
 #ifdef CONFIG_KEYS
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 46e0ea2bcad0..7491dc4c05b2 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
 	if (!ns)
 		goto fail_dec;
 
-	/*
-	 * verify_root_map() relies on this once the creator only has
-	 * capabilities in the new namespace.  Let LSMs deny it, but do not
-	 * audit: the creator may never map uid 0.
-	 */
-	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
+	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

