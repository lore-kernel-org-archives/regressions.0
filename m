Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743633;
	b=U7gVUXI4gSAjgYjcc43GK9aF+TzzQnDGOzHWSYaaAMaiHTV8wSLMQFvKZufqOGUcbg5l
	 fxl9D/+lwvdJGDNMS2pqnh754l4RSRA64hLqSQCmu225bCV1lrpKmW533E5Q9o1um199X
	 fhAFEAfI91k3v2VywBcXEJguWTyIRKs0RE+5qw443L4AJtfG67dL1nkHGMTrtqBaYZnd4
	 ztB5QhfkIrkV78UpkzWNytJKM2qbQbMBlY2K79Wb2AzZkXB7OcObd68ENXa0nqKRLTKWN
	 GVxsLGckfKSZAjfHRYETHPv37bPbzzG70WaSw6LCjCr+jOFndKAE4UOeVro13PKlJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
	b=NBdhfCnZJql4GgPPCihxTNzxWpwsyYElc/LsULwy6ZyVpNWsh83gvch5+TuvDAdJlOki
	 2Zo6wNlj9enw1uuAWYATMZiIA6S+MGv3eBEPaNxcCgfZeXmMnAONa2nAaA7gHURTwC6wH
	 1XugOTx65VXFv/ebiyxe5QCsyZH3QwZ5qt5/bzo0qAKcWoHrJU39omCSfXlS2Jvt8gY+2
	 0jchH9fO2kKBXl9spFxdqbLez0TT0YgyccC5Udgt8JHLypFxGQ7Pcc7Or7XWPwchpe5/6
	 NT17sA2CRRwCuK/XIaRD37h8P6UtqtfbpF0rVMJitt26nON6MDDv0nD34lauJenLXDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLFbVLuv;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CAF606A31F
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 19:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLFbVLuv
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8665653f0b6so5912811a34.1
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 11:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743632; x=1799348432; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=GLFbVLuvxduhyJcIbuuz1qnTWzyBYh9PfqcTvreba/wEpCLRuY/joQAasv6hkRYiW/
         tce1srH6XcZIgmsIJWvIqAMyzA6fkYyoMrWmgLcheZdOe3Z7BZ2mEG52Xmxl5PEo9RlR
         +faVDzjIwx6QMZkui6Lrm6iZdkepVgisz6qGK9to+HK1P+C9zDw8q/Flh9L+Ng5cBe7E
         uSrp4Vkybh0jsvNW0G4IGkFVoK+u7zO5ZxBIHPNU9Z8VcXx/YawHfLRplUscFlPbChrD
         9givNi+Ud81g0NKL36DqpN1kEF6dWErE9vs4C1UPh37WsiYMmSomCTsGSeZ/RTRBncYX
         R9pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743632; x=1799348432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=cLVfDsyc0ybiK9jPMOwPu/pkCKDXaYs1/8dRtg7MojUknN6Tj6EqVMQ//OTyzJAAbz
         reL+1WASgCBow5pBaH2CFvcSIUq2s4XC3fJ4aSiHCCyYTi441nN5OJJxJNGkOSraPLLy
         R+h8pkpGuZRhO8BkIc/CSN0oYt51OOT21KIB8jSyHRWJebPimGiq+rL26nPtKH916YCY
         1nmczMlJbpnqMhKBI9UyfYpAcrSWSjcI43FZf40ua+AtXdaMJEtknIjmuK3b+S9Aq1oU
         gcv2PDU+gCr3yarIAU75fPtjSqrbGlmBxa09E5SUXKGEIy8VrpfEeyl9IsNU6hWnwh6d
         PB7g==
X-Forwarded-Encrypted: i=1; AL+hErHkDKQWYMx4plQygKlSQK0Xv2vqxG/Ia51ju7Eh0/Bm6NZjIblUkIj3ejiCqJo93u0uVGZONfzx/r1KIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJ5VHRfZi6HI2hDRD5b2kdup0ItHJ1Y6NDspnUeuRYaoNoFBdI
	9iqH6JIIDNKGnE6XN4p+i4/N99FzbJcHrivxyOMDqxYk/NgkKIMwNYsc
X-Gm-Gg: AZFdTZfRFj7K6kpq9IKKKmXjZu+2gQldnb4NLeHSm7FiPVwIyOfP3UW4Cv/t36TqpmX
	cYIcGZe0vs77ATNuQzYD5mJH3m1Y7X9T9sx+cPJBuyN1RtQQdJeai9Oh0ZF67PM35HOcJoIzkEG
	Bv9/U/vyzIA/d5WJh3john4tzEatVh7KxKHc2I6mq5lTSx6tuFuWAhAHHSfUadVCR+9PlWQJy++
	6kYvvlY640BVfodjYsLCTOwSrLO27uWGey9wnntkvLqw79lDpXqsRxsAkZySKqJWmXICYoCW1CI
	8nADWBTVYVERZy8TnnIKRx4OtqDIpjnDetM17WlNj+iRbl/EOIpP14fwOhPHofVhw8vKGXFw7BN
	Dbjg87+2xbC8pIMXdHfRha17eTlQw198ohsy5XonyaxNUN6oIqzIMZHP8I7tEdOGAok2u57vUm8
	AEf1edSB5KyEYFdDQITNaUEcF3Hj7kinp+jqusov5VJrvua+wkEUDdD4em9UfzplZYlrQqj3GbV
	qVvmYmRIU034YE5VVTst11NGjGCAk7CspbJArW6fnh8X/vbk3WFVImRw+5LaL0GYW8TgTHdHcGz
	geA+1w9RaP1zlEko5n87XLofW6jbQHcyyHyDe8NbR++Fni22iBzAXoC7bJeAJKBYGup+35+TMzv
	xbPNDUN+jjV/x6K5Oyw==
X-Received: by 2002:a05:6820:200a:b0:735:90de:a0fb with SMTP id 006d021491bc7-73abcd62dc6mr21297318eaf.3.1798743631846;
        Thu, 31 Dec 2026 11:00:31 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:30 -0800 (PST)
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
Subject: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 13:00:22 -0600
Message-ID: <20261231190023.147890-2-danishkhateeb03@gmail.com>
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

This reverts commit 8db7265b44a2fcf613aaf0666573b256bb94520b.

The next patch removes the only check that passes CAP_OPT_USERNS_CREATE,
and no LSM looks at it.

Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 include/linux/security.h | 2 --
 kernel/user_namespace.c  | 3 +--
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/include/linux/security.h b/include/linux/security.h
index 16483d552be6..1b58f53cce16 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -75,8 +75,6 @@ struct nsset;
 #define CAP_OPT_NOAUDIT BIT(1)
 /* If capable is being called by a setid function */
 #define CAP_OPT_INSETID BIT(2)
-/* Is capable being called from the user namespace creation path? */
-#define CAP_OPT_USERNS_CREATE BIT(3)
 
 /* LSM Agnostic defines for security_sb_set_mnt_opts() flags */
 #define SECURITY_LSM_NATIVE_LABELS	1
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 2a5ae7f338f9..46e0ea2bcad0 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -134,8 +134,7 @@ int create_user_ns(struct cred *new)
 	 * audit: the creator may never map uid 0.
 	 */
 	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP,
-				  CAP_OPT_NOAUDIT | CAP_OPT_USERNS_CREATE);
+		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

