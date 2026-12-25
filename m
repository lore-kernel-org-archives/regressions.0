Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166585;
	b=UX8SO4Ae+FHx1FInlkn4bEEMpAOlc1XpzE5if+r/9Tk0wSenBHhqM6OvBrZqkqGia02R
	 kjA59Me4jHj6mpbwotBqvHldQFtaZMT4WkXFE5VPQ3xnruJjF072ppWRhC+Zbyxrj6rx+
	 nzZAEca8anf/uim1KRq0WwD3lVDY7buuY1cCjYMj4ZaNqKglm0mMiuqG5yQs21GkqQ/xA
	 4R8koH68yURN+I1oC9QDXbEEjdPPsqXYtvD2M98QGunHgq/CIlvTM+62o9tn0AloiPR7c
	 xTdoDoDk/NBd2rSYZ+yhVfXeZzwGHpjm7aNBOtIh028/7RktNSHRyvjsuBI+r3u8qdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
	b=g3isgzMXgF3fi7LeqCiEMAQFrNqBF+4Hkxd6CF0bbrPI+Xa7xnVbRpiiXE+OVlWx16aP
	 y9DjDNahiuYkTSMWhmmAFAjwO/dYQoxjs4W/gBSWizECgebxUBsDNim5XkL9F3xtqbhSS
	 u4r7Kf9tzgY2FXRSiOZYr/M4uxGBJUMylwfhu0UwTjR0sr8ryJKd/tgF/uS2eNVkik9PU
	 sayTJ5YY4qQvl5cyzW+WkXy+Dg9u7dABh9maP7UFeu9sqVKmERQ8MVBs1kOlcjCP4k8/n
	 HB4Af14Y28YZ+japC0K+YANrDrAhwAk58aLAUwRFdEHpAsJuMnWt3GIbp6mS5omvpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wE1vGzYI;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A379606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 02:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A379606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wE1vGzYI
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1364935a12.1
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 18:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166584; x=1798771384; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
        b=wE1vGzYIOKUbUf95PVV+XoyykMrxmJ3P4lxnT7KCPKi0tSUqp9J+OZTjQ8AorQLVn5
         0uF7KfuQbEjDU2KnXbcwxQD+oD5wg4K+tqw+Vc2X9HNPQWoUodCLbubGXD2mG53JtyYi
         69XW8dOYCRYj/VE6bZmYehmoEFtB7w5NTJ/ZyPDNlsO5LpT4MxMef4DctcLI75FckR5p
         QeGQm37MuaEU3tY8ghkDx+wjNRyxswKquCmLiDddRw44mnc/Ir6HXye/H+ImV1wQP7HF
         RYAfkEXLIctHI4tHRWcgR0wIbCi3aPxWWiY+l/LV+fTwk85PFcI+XGgrcjxxgdaL9J20
         CiTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166584; x=1798771384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
        b=UJCUd7qitJyKQ1ltdn+j4uLziCrRWLB+jWDduFgTIZAQgFi2ruYHd7kJ2Jux8sqVuI
         BZh6Hrr+lW0voPly0wJT7oiJchN6kUGeFJptKYpPl/yaJ12V9CRrr8qSpVfwi0RvSYuY
         j4m8LUwOHilxKJrjLturPXqVcO2sima78rcKK2NrfU6E9x6CmBHovJAVFFCWcy2wfXmK
         7uDOaSh83k9hOFRo6pws7XaUyHmqrbncXjb6c2e69Wfqav2ReMv1kmm6YS4tFTeqtvj1
         aGRDHb8APiT+AYZyfsnO07ytzwh4UwZqE/70VI/oKGRapSnJjmr+geqcixNsMASaGxLs
         TA9Q==
X-Forwarded-Encrypted: i=1; AL+hErGMKvtEUKvDmYiaiy6lR/RSTT5CV3VsNy/bQZ37tHGU9O9KNHeTqiUdnwOWXEObDdfGmJPIFbWhEZcWkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHSgskpA1RW2NROE0zo1rb+7TFUpHExoKD9kF/FoCC+7KyKbvQn
	neX1vPFUl3gVaxCecokFzBsvc0xilb3JLBkNSOI1zvOYN+783UfyciF22n0HEL99a2w=
X-Gm-Gg: AZFdTZc9IgqVKBRVy+NLOCG5pUn/yY/VgKrUAaVMcvTDN6FYk2b7W+BzmZtRNOIi+xv
	C8LNTncG76zJWgH0/ff406T23J/HanxsKqKznnOggV3/vlFL3G3gIIOLrjiQ+yBmlha8G9aW8bi
	soWc1+p696krsml0QAZGvsQ85Fi+1zPrO5DCEqqk4jw0NWJz9/Vb+WGtFxSUPbjhK7Vx8YgzqU9
	fB5/aGhL7SFD4AO5oHZN+U1Uelx+K4QG2OBKQi7mw9ys3gFmfsZpUvFKMtk9CHawgS0nwNWDGMM
	TpeVL9D5crVwpnhU/ScKMeNUKW3o2qUt2hJjEb2duxmbibFPjIEen0PqiGe5DhX5vwo4gXW1PxL
	kI1HlHOogc6Mxm31w962ZzF7tGzbzAi/PSS0ZE6oF2oPNTkuW8kaD1CExk1lRar/BGBhM0lUK5G
	J+OfhIETEFArDwvXYaemiLmn7hP9Ob9t9BtfOAGVxb+FA8idWwbKG7tb1WeAWkrHbLuYhF7Q7sD
	jzEY+8rCzvpmRjI3Hwv6AVoaTy5WXhiVEtY4QXS0bcLQpV1sXM2ELBF12uH3wA4d8yK9sxVT2Fl
	lXcY4+AYn5PvJX3TIMjOKDTjTABm9RyOiULblyML8KDPrXYD9y9PbFU8KmhRgrZ38pu63mlcIGG
	QYlxMxhEgaPLVKQ==
X-Received: by 2002:a05:6a20:10ca:b0:3fa:c1f3:5406 with SMTP id adf61e73a8af0-430dca37a96mr9982604637.12.1798166584455;
        Thu, 24 Dec 2026 18:43:04 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm1162177a12.26.2026.12.24.18.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:43:03 -0800 (PST)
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
Subject: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Fri, 25 Dec 2026 08:12:53 +0530
Message-ID: <20261225024254.88465-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.

Existing policies never had to allow that.  In Fedora, xdm_t can create
user namespaces and has cap_userns { sys_admin }, but not setfcap, so
bubblewrap fails there:

  bwrap: setting up uid map: Operation not permitted

"bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
uid 0 back to the user in a second one.  It has all capabilities in the
first one, so this used to work.  GTK loads images in such a sandbox, so
lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
audited, so nothing is logged either.

Skip it.  Policies still control the creation of user namespaces with
user_namespace { create }.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Checking cap_raised() first, as suggested in the report's thread, doesn't
    help because bwrap does have CAP_SETFCAP in the first namespace.
    
    Reverting 2397c70f7645 would fix this too, but then a task that Landlock
    denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this series
    that is still refused.
    
    2397c70f7645 is marked for stable. If it gets backported, it needs this
    series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
    
    Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
    a79543c10b20, with KASAN and lockdep:
    
                                      before    after
      lightdm login screen            missing   shown
      in xdm_t:
        bwrap --unshare-all           ok        ok
        bwrap --unshare-all --dev     EPERM     ok
        unshare -r unshare -r         EPERM     ok
    
    The namespaces setfcap_test selftest passes, and the results of Landlock's
    cap_test are the same before and after. I didn't look into the HDMI audio
    problem from the report.
    
    An LLM was used to help with this patch.

 security/selinux/hooks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 54bec0ff7680..31315f7e5e92 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
 static int selinux_capable(const struct cred *cred, struct user_namespace *ns,
 			   int cap, unsigned int opts)
 {
+	/* Policies that allow creating user namespaces may lack setfcap. */
+	if (opts & CAP_OPT_USERNS_CREATE)
+		return 0;
+
 	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
 }
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

