Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166591;
	b=Sda7XsDFDnYtkaGMhfH8kwUBjcl9JPlyRa2X5zvlAhpFKIzwZGfuPGE6QTqF+0tFN/Mx
	 EgbiZY8XgYznKZiIDDJmf+pPtlp9tnYA/XAW9gZm8XMkAGwnp9bnrWuwnfJucSGD/WA/H
	 pYRuR7ioSK1cjJBMfXBW9O/Ht8agvSonMu9cT7FWm9InDjI/LHlnkdQbRhI7xz4uEVc5w
	 NRof4VZYzgjU7b77ut1yqwXq5JxL7X4zDBn6JpkCsNrJX2d4klxWz59S+TNM7IjPOYNM4
	 el+LmQY0BcEpZJ0oCtXgqIl+2S5QoM9Ru4liXnq9EnefeLpddZSOk8u0stb6R6DbYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
	b=1FnSIAVxfN/tLPBeK0vssjL3RHfA4q5avfj8By6OO4A1fBQMbspgjzIK9rgIVPCVaGI6
	 OeOs05OawyaizLp12oWXa2fZ+jb+k30JHiUMsdxYiyCkC9Iv9U4zPI83Fio++UW38w+ei
	 whHv2ORQQoELMqITPXefEB4RtR1r6OIJiB6HrMYEgFPThBujYUIGxKj4kzV6n9L7fyPZ+
	 rLnZae1UVIgyQMVhIdxON6BDmHN8JjgRm0ANk1OiqO7F5pURwqbh2IQT4ju2qMmZHFXX7
	 reu2GnQqIXQs+cWa9LnNOd9r7HpFDHSjGveO9AXhPqsI7FHVwdoM/29IGDtFPnYaMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="offRAFQ/";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C94606A321
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 02:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C94606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=offRAFQ/
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso1876234a12.1
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 18:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166591; x=1798771391; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
        b=offRAFQ/TLkb+760schSX/osASqJot8xrqQnqQGK0AKlRcdmNARqrPUT7Vrw3RksUH
         wf5jxX59NrZ6GZO1+9mBn7XEHL0YPWX2j1W+6/GY35NwiSP5J8gUgG9uyJ1L3JQCyQKu
         mWpSIR4MNPKCKZP7uncFeN+oQM+J6zeKEgEP+oCVffDxNsrBiWluolEOdOU5TY+dC4iO
         lAAjBzEXeRA9TjghYQpjoYXk6SUPejtyC0DxoAorakrLurbRAiKals6/QN4ece54F/KW
         L6b0ow21s4e6GMFSvFXejajo7oMRbQYKcU+pBtOO1sndRc36X4sYOPtJE5ORgYMYMbmy
         HEMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166591; x=1798771391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
        b=ZFSkaFJIqDB63px2CZ7RYM4Tcc8jTVjkjHtYqYBtqhLcmn9Up5UbJfwHyNzVy5UNxL
         MlXuj+ekEja7Zue+/RXhuzfoqSuiIAauJTyPOhfoyLRjOJGg+vAOuUerO6DhWTjW/mXP
         Pqh5EioSsgeftl3LnS0vedHCtG1idEuX0KcfK81UtS1y5rgtrkNQAq0cyi1UNamDqMsZ
         nO26VYAVhhNjEXDtu4ogxDzmwGjp6oIgrRFcEjpNfKO6ryr2BP6UiZKDzj/u08VAUxXP
         ry9qpKmSk/uXupvrnCWJbjmO30d90V27yWEzQk2VumDC6T667eYnfGNkJrV2Fl7uqCB7
         dIXg==
X-Forwarded-Encrypted: i=1; AL+hErGRDPUfIJ0QYdrpr1eNaCUnfE9gKnXrve4BSc4Agf4p0yfsGRXTHIHHxQkT7k+kTsubRqlAt2lwo4jerg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlQiy89z0IOD+7xGZM+Q3Ig5Qq/7MjLGJT9gXIcNEUAeKJsbZZ
	OA4Kd6EH48NGKpA69wnm8Rh4tDHiER0ttofEnn4hkV6x6K7aQmCFpXiL
X-Gm-Gg: AZFdTZfDIixln7HmGsnHWRDkJzomdKG2lgpEBhnKzWeMy8ZBSj6FuP6EK8FflQcUhGM
	9xkLLKf0zsU2T4nlHi4YRKzCTcCzfjx3tHpADXB9vZuXfHZFZsvwsE/3btZLOWpqkkNkaiybRHc
	Alrv+wTX0gP0gwEsjG4ZVDK19Q/7Nh2b7dx/igODu9SALvx8BMC6Ef4SVzMrRh1LLCO8Q3WN+5F
	VWejK4ng8X8vchxWMR+/L5U9rLbY6vEA91ozrwbype46YqolI6Re8+5xFUj4YWr0aXz+NBXvcsb
	9T8g5PIhgQLiptMKuEyjKbwbvH4fHb1rqHRUW8lLCY9KjC//bcmSv7lImpJNCyrKrly8TAVk4Oz
	inaQNWOUUFBuPDO31rIIGBwFUWwV/10e6pqGyvkQtDBdNMshf4d6DIdnWlh9qC4u9hixKZvP/rT
	V91T0QfMmDHzcOz5bvLDMLHxaxla+KpXCxRpJ9O9tSRFVItcPtt0mGAexBv28qsopKFBqo2GMXj
	eFhparWNEl38oy5D5+sfc/i6dZG/qUvlrKI365wA5Cgm/ndM28I4EgACrFozLXBn5I0vCorUGdw
	3zKG3Z1cCFY6zM5EmTcoCTH6AVzuRx3W0SuOUFHpQ+YdjNtb3vrIsJmfCdz4ccIwWoWNT6Qu9Dr
	R3WHljiVj8kCI
X-Received: by 2002:a05:6a21:608a:b0:424:fe1e:ecff with SMTP id adf61e73a8af0-4306be78e66mr8332113637.12.1798166590729;
        Thu, 24 Dec 2026 18:43:10 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm1162177a12.26.2026.12.24.18.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:43:10 -0800 (PST)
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
Subject: [PATCH 2/2] apparmor: don't check setfcap when creating a user namespace
Date: Fri, 25 Dec 2026 08:12:54 +0530
Message-ID: <20261225024254.88465-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225024254.88465-1-danishkhateeb03@gmail.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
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

Skip it.  Profiles still control the creation of user namespaces with
userns rules.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Found while fixing the SELinux side, I haven't seen a report for AppArmor.
    
    Tested in a VM by loading an SVG with glycin 2.2.6 under the unmodified
    glycin.bwrap profile from AppArmor 5.0.2: it failed 3 out of 3 times
    before and works 3 out of 3 times after. I used bubblewrap 0.11.2 for
    this, because the profile doesn't allow 0.13.1 to create /proc, with or
    without this patch.
    
    An LLM was used to help with this patch.

 security/apparmor/lsm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5dab791b1a2..0162c66d7986 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -202,6 +202,10 @@ static int apparmor_capable(const struct cred *cred, struct user_namespace *ns,
 	struct aa_label *label;
 	int error = 0;
 
+	/* Profiles that allow creating user namespaces may lack setfcap. */
+	if (opts & CAP_OPT_USERNS_CREATE)
+		return 0;
+
 	label = aa_get_newest_cred_label(cred);
 	if (!unconfined(label))
 		error = aa_capable(cred, label, cap, opts);
-- 
2.98.0

