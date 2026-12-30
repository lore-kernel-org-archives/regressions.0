Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635635;
	b=HcQHPzqQJSdcti3RHAih+vgpJOsoJOP7NWJIw1IKz9//+DowpQnLKsFnyMQlN/VCWJ4e
	 S/dvE7aIGBcTVa/m8WFjIa5+e0ZBKWYiCuvvQnrqGtlBePhhiTQV0Fn2wAwb0OMhw0InU
	 JuDMQEGWdfXmfaDpccR5C4jag3XFbooVky/9qY0DIkug0vWxYDPVM830SeTKXcVFNpfoT
	 HMnhVUgkG0YfJ/VYtvYrkhItvXhaFCr0obzuKIlXWAJuWfheOkU1OWszt1bKknGI00qo7
	 NUY9l+9S+UgLyzFGI2oJ4oMweNoZp+2l3P7AAGROoRPmoj0SP/lyjDtajYov8xIhhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
	b=XnpQHDhCWkBGRzEwk9IZZWgWZtUhvbe3c8chD37LavVZLY7bu44ar/qTeGmqODxxQ2kW
	 B9kVQYW3L4ZIFb8QCfPsD7NJ3whdHxulNvny68LZTLoTSvGUZO68iuaxXQ27f2YFbS+w3
	 w+9dNPkEEeitF4I00lRRL4K0VDDSKccsVYsN2IcjpcuaAbWlrsUjS4wiQVWrmh0cjW2qr
	 vOico3RuB6qup22u0ue99M89mqRjmdNGwnZqfWbPj3AugED3/KUhqN0YDbWs0Gsg2DAMi
	 xzo/jACxvZKyifZ7P03QRg7aE2jgzERjL4I8hNMSPEvzwz3w7ONrEXTgxJAn7BsYXjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgZ1WDNO;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DE6606A68F
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 13:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DE6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgZ1WDNO
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-5248f2df372so2710586fac.2
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 05:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635634; x=1799240434; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
        b=LgZ1WDNOIcOxGYz596z16ZEBTQ9kRvwbRn6aCrlqd/VOI0xCXS/EB92562wDkytsft
         b84bVGzYzzY6q1L87EsB/GHj0SvZX4353rvxcu/5jj2exJ9aF5lSuQIxr++wG+efIQu0
         /LmcTzVk/hNaif8epKiL9/PyCrUgIKcL1gTMH/00XS9IrcgD0PFS6k6Pk6QoALsg+tyN
         +uqs50yPJ58+FMuTPNBbSwjvcjxFPAcWmhzxF6QPywwufHPett4N4jxvCwAIi/bsijun
         5JWP3Ex5GGOl+IWw6uPUCMZMgfGyEEX+kJIOE000Rs7svOv/3z/IPrI2G5hKS7aqClNV
         2ZJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635634; x=1799240434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
        b=NS7M31RZtzIsCynUG9fh7UG6rdyS6hNJ6zHm7sISYSu77xZo7dtHrWVMFi/vaHPbsL
         UM9/yOaBOaKHlWzUjQwAZnbvnzOMUmGKyJ4YZQEDySGrgNinuPtnJFPPVp90fRaOeals
         GmVpQ26aaLsFRcDvlX/IC/UPVQDSI7G9kmIVlfgSfAPbxrGKKB4pL3wrhkzqC4Kj4Wwk
         wcG1OsnG/e5i2UtXue30fiy2ea0EsSW0QPCxQ9bTMneJB9ny0Mcr9L6A/fz7XqF6O6Hr
         NbF2RYZ7gUWpFyaBoOlyqOJo8Bk51lxUwsWEB4GnpNSfR9lblBXvpU++VPsRdUPo6ESw
         zNpw==
X-Forwarded-Encrypted: i=1; AL+hErGN5PaWzimVsHkjNovrNzi/ti9Fj4SOlQX1A3TwuoByQyD+IQ1p0t8phNpmrCQekiGGvIEFJQt+gJGq0Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGZkSuIzTeWdeXx6iKWoLjs7i3Htnqrq9xrSHC7wnFYBxg1KAtb
	4W2REjBXeRI9S3tfekClRv4+RVStWsjui7E8zfWGSPP9GM0ieyLdwHty
X-Gm-Gg: AZFdTZeSwIt9RL6KCqi1ZmeCtWr7OiCnBJkqkIP/e8QSU9x81vgvdLtZH7Ssnk/ERe/
	7QizcmxBQhyI5joZgiN5eiLKnjH/HAfSiMAPCrR98MKgGrw+ZDXziN+SaxgSIu/d4dJROqb1fCp
	JycKszQ/pTLJBxzsxockFddace+4Vx1DpOe2PFjSxGp4v8XdzNru2kPChTSSWMl+icDcffjqUMX
	TpaJ0+CXR80xTe3IqVi7dI6Hxg1YJGJvZyT14a000m6tF02OfxN5qwseZWPo+990wI9oabbkKBm
	pHuCCTUfJjfxtnqvb8Okfgy+Bf9NYmCmnoQ+jAhR9pXV8c83x86vt5vocc9s88DO4tk8tfmYv50
	Dh8SPimLxu+AnblIj0XT8VA92MQJfSC7C6w0ppOhM0YhIEx+7LwNBdTI/cgerTr5KrVcew2hQ1l
	Mm5Y8eDlE3eB8QGQXthaIb5WbTeQVHVbTEzGH9uibnW7sHMCXf5ZYK8bCAIm3p/BZHm01a7QCdt
	X5FO8ZS1GkWduY1ZHE+ap/bTcs3/b0Rk9g808lxKmi0AkceEFgS3K8fCu2cft5MTqwOjPiCTW4E
	563vlHYNFFjof6P3ErQg6JmATc4v6tGzS/HYNkPtzKiV0y4zh54+Jc7nimn5DA/U53iLDphCrqz
	JZIeVshxO5TI8Qm483w==
X-Received: by 2002:a05:6808:2203:b0:580:45c3:124 with SMTP id 5614622812f47-5899b590af7mr23432077b6e.5.1798635633794;
        Wed, 30 Dec 2026 05:00:33 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm20389228b6e.16.2026.12.30.05.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:00:32 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 2/2] apparmor: don't check setfcap when creating a nested user namespace
Date: Wed, 30 Dec 2026 07:00:25 -0600
Message-ID: <20261230130025.11225-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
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

Commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for
mapping uid 0") also breaks AppArmor profiles that allow userns and
sys_admin, but not setfcap.

One of them is glycin.bwrap, which AppArmor ships for the bubblewrap
sandbox that GTK loads images in.  bwrap can't map uid 0 in its second
user namespace anymore, so loading an image fails, and nothing is logged
because the check isn't audited.

Skip it if the parent isn't the initial user namespace, like in SELinux.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2: Only skip the check if the parent isn't init_user_ns, see patch 1.
    
    Tested in a VM by loading an SVG with glycin 2.2.6 under the unmodified
    glycin.bwrap profile from AppArmor 5.0.2: it fails before and works after.
    I used bubblewrap 0.11.2 for this, because the profile doesn't allow
    0.13.1 to create /proc, with or without this patch.
    
    Root with a profile that allows userns but not setfcap can't map uid 0,
    like before this patch. With v1 it could.
    
    An LLM was used to help with this patch.

 security/apparmor/lsm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5dab791b1a2..3567856e4a92 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -202,6 +202,10 @@ static int apparmor_capable(const struct cred *cred, struct user_namespace *ns,
 	struct aa_label *label;
 	int error = 0;
 
+	/* Profiles that allow creating user namespaces may lack setfcap. */
+	if ((opts & CAP_OPT_USERNS_CREATE) && ns != &init_user_ns)
+		return 0;
+
 	label = aa_get_newest_cred_label(cred);
 	if (!unconfined(label))
 		error = aa_capable(cred, label, cap, opts);
-- 
2.56.1

