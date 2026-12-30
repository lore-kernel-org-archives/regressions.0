Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635632;
	b=IfjLwjpAkBoFnlvKzoh1n91U4S/2SXB1V8TKeIZJgqfC4J/yTBYOyRqRBgybXmvRHnQR
	 Dk4dHKBeHI9zgP5EQCGumLcxzaLr/+SIYSp3neJSriwgeXCxPCaY4PjI3KVXHHqtNFO2R
	 wEqgkJBUmSCLv2HR4n1FHO9alev55EkpWZiBgv5xduwGZQbuhPKGUpxa0wZyv2mCwo5ss
	 5vll+zD5lOi5/wM5hoJLd7a3PfkGzNQxH5hrcAe/cVfuoBOC5Ow4Hedfy6kb6qSlS6Yxs
	 IhrGzEDVueTpTE4580ka88Db6qzcabdCM8O+6rvFI9/z15Ou4BXs8ibvy07hYzfqQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JOiXGqPdgn3zZBPVCiKTcGlPCIxdNAoc+01utchcLYY=;
	b=KJofWK6x+VFFn2HOmntb7aZJqWD7y552l2SYtSXHqA36W202iOyRTglsgTVbOYtrJE0n
	 f55qGyQlMqLphG9VUJ/ADhOxN101MxEk+uDX15vVem/hTb8xOu4zW/KUqNW2wHbjSMYBd
	 d+N5TTW6idTiPqB6fkx3BCKBx1thIAPt7rhARCG0AUkCtGelJh/DZkAo35Bo3QwDPYCaX
	 C0K9vAPr2WIP3uViKIokHnEsfUTQ90G82EWYCI9D1uhjtGUKTc2IaiMNSK5oanqDOYUgv
	 T/3/5zhuE3L3Cf9InjDKGvgbyn8Fa6RSmDgbQ2OXnPgjLSn5KfXQoUyncWWSHMEjsmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LnD3nv2t;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D805B606A68E
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 13:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D805B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LnD3nv2t
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-59866350c72so173484b6e.0
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 05:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635631; x=1799240431; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JOiXGqPdgn3zZBPVCiKTcGlPCIxdNAoc+01utchcLYY=;
        b=LnD3nv2tiSi/gA9oJA4gUPu8lGbjIdUlqZwH75QZRouCFPbKILKy+N2Sc0pTK38x9j
         BX9KoFtUdoKUCz3cxfqxoIohl7c4BQf6GfFuMIgL+1FB4M4aKI9SWxTD6gAEk7Ih93mN
         HG+XO44qt5SHzBXN//7e1WNLkoU6IP4ktNjgVQ0rZTmNGCDvwCe/OUigcuNoHmJ/d6sr
         lKCHaEkOP8IG5vwTwmdYM4/HCaOjjesYfQ3wDph4yXcE15e4RrnCSGbe+4oKdZ/14Mw1
         vXfcgy/rd0/osiyir7M4ImwAQZgEYkvhsRQNmavHUXujldEJCcjPrNSSmWvPzIfpQvAU
         hGUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635631; x=1799240431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JOiXGqPdgn3zZBPVCiKTcGlPCIxdNAoc+01utchcLYY=;
        b=kmqxmMjlY5BV0v7x+k8UGEqv8ns9lR0fFJT/2B95NZEKExWR7hjPTyQ69nxbj+SHLM
         f4aZd7apnQ7OMxCfiMUsGY5aZNqsB+08W/QEe3rfDwP8GfBKohTsWGXtjpkXotztlHy+
         a18Ai3oh7z+7P1fIOZQS7fx4aE/bLQX27gup3aqFeLLdvfhEc2CH8aF37UpOreitTPkr
         cOtknCdJQQnGCvBCYz2BMqxvZ+4MwfGhWarhDIthgTNjLF2FwhPhW+yxVOSbkHqUCzKp
         +E8Du7VoJMPTqv4bI9Lbt5gH+8fCUlabYxQG8EuoigfkT0gTdY4uECqzIW8PtakinaxU
         lQlg==
X-Forwarded-Encrypted: i=1; AL+hErEra6Jefr/hGnfR0gqO6jxZLyB2uIUMD8JUs5LzAPJuo7VLm7b9F1Xdu1DKV1evC0sd3HpxTOVSg14O3Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFZs9dmM3IM9CRzD+P1Ae90kRgaAocYGChDkIT8Aermj/G7y72C
	qluCAdLENqQxsSGnqlSr/w/rqoduUMf/eotfimpdU+hSNlIfbp6UQRGI
X-Gm-Gg: AZFdTZfTo92yhvWx3jt7sAXM9kz4btTXyb3WJznlfrFSBiYbuyov5x4qar2uEwcSy+I
	J5/3Ov+Qk93ZwcT6OtyPj9UahGZ3/tDiLG1OrnkQ0bGOoFYJumANqw2eNXOEYajmI3yUr5ns1pC
	XzNFASv5W6krhk92kFf0NQ75i9WM2bABfF0jxxanz39fMEqKyoXs25nVZGKOmr14YN8tWlpDHpK
	y5BOCWqsLSKtFBIqP0zjSoNpgmcprGCtoKktmrVo2op/MUSlrsi8mZEun9bR0EXjAPQFdglx43f
	CRosDXdMADs3CnNQjbp5BpSIG+zi4YJWUrOfCmELo8ui53CBO1QKSySWFjJ54ggMF7Bj/p644tK
	mzcnd6hHrKoduAMJrdpvbJuzm+zXgdqKpDllp40hHmj3b4QvPPy2Rh8pWfG5/E8t5UZHjGRCjzC
	ZhzLdWVMjQJkvyX2h41JFL3hdV05b1r6TtVGaTknMAQn/UZc+mSwMp35QMwHu6zvCWuy3dGmbuH
	fkRiaQOif8d4Ziaap+S5IovjPGqGuGHupPTqPPKkTGoXZgYJNlSL8im4OBWQZBXSSFyJbjMzt2N
	hxA9XB5mV/3rVUSujEG8nrdsnz25eBvpEdrHJ/igBnxkz6PiJ5faagR1NXQBNxgRzdRsJSttNrg
	iTCY9urw6dPbKkjSd3PltlZvUuYjnv40jBBqvcd4=
X-Received: by 2002:a05:6808:14c5:b0:4f4:e6eb:1283 with SMTP id 5614622812f47-589a396c8demr16026685b6e.28.1798635630375;
        Wed, 30 Dec 2026 05:00:30 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm20389228b6e.16.2026.12.30.05.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:00:28 -0800 (PST)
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
Subject: [PATCH v2 1/2] selinux: don't check setfcap when creating a nested user namespace
Date: Wed, 30 Dec 2026 07:00:24 -0600
Message-ID: <20261230130025.11225-1-danishkhateeb03@gmail.com>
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

Only skip it if the parent isn't the initial user namespace, so that root
without setfcap still can't map uid 0.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2:
    - Only skip the check if the parent isn't init_user_ns. With v1, root in a
      domain without setfcap could map uid 0 again, like before 2397c70f7645.
      Found by Sashiko.
    - I didn't add the Reviewed-by tags for v1, because the check has changed.
    
    v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb03@gmail.com/
    
    Serge: I kept CAP_OPT_USERNS_CREATE, because SELinux needs it to tell this
    check from a normal CAP_SETFCAP one. If you'd rather do it another way, I
    can change it.
    
    Reverting 2397c70f7645 would fix this too, but then a task that Landlock
    denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this series
    that is still refused.
    
    2397c70f7645 is marked for stable. If it gets backported, it needs this
    series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
    
    Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
    a79543c10b20, with KASAN and lockdep:
    
                                      before    v1      v2
      lightdm login screen            missing   shown   shown
      in xdm_t, as user lightdm:
        bwrap --unshare-all --dev     EPERM     ok      ok
        unshare -r unshare -r         EPERM     ok      ok
      in xdm_t, as root:
        unshare -r                    EPERM     ok      EPERM
    
    The namespaces setfcap_test selftest passes, and the results of Landlock's
    cap_test are the same before and after.
    
    An LLM was used to help with this patch.

 security/selinux/hooks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 54bec0ff7680..1b105d705fbc 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
 static int selinux_capable(const struct cred *cred, struct user_namespace *ns,
 			   int cap, unsigned int opts)
 {
+	/* Policies that allow creating user namespaces may lack setfcap. */
+	if ((opts & CAP_OPT_USERNS_CREATE) && ns != &init_user_ns)
+		return 0;
+
 	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
 }
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

