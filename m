Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753336;
	b=yMDjDU2+SzNGUe10XDeT/zF2xBD3Wy1Im/7q99mp4mtoGubJFwth7zn1EHPiAe7VkN11
	 3HgtzYNleZpcMR8hgJlBEsdcYyNYqMMc2+7cINQZzxTKkND2Xektt9ujq49MHOa/vUx/O
	 57JTY0LGDNnieHKE93q+sCxt8PAKd0o2QsVOZ6KNEJytgtArUCVxFWS+aGpm8GeJaHkoJ
	 mOBszQBdViTtwK3v6uEDj1sMUUYQLb47vy3vF+9MfEkAq0TZxIBV/lItFpGdFl8eQHwxU
	 87ThzU4wpnjcCkvvbWduCIYFiKhmC5H7yPoZmWH8TZnqgGf9UGn5TaUm6SR4rz3JH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753336;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wzFEylZPLs01bdfdliIBqj8MVw/mH07b8+uUnp/ZTIM=;
	b=llUVHC1xhyX/NlfSkt8mD2suWZbLJjiVXf5OlRWEtWIBb4cT9Duk+bTiiSUisbLZJiSm
	 /JGg4cDwITWFfWpizzBzS8hz4efVNSyESKBM3MsDYIF6L4seesPFCQqccHZ95GUbRxA3f
	 9IaNKC+6FdPev5nV6Ql/nhjPc5l+1dM2ulAFVhcw5XekFM4GOU6G9KVKYHG2pQ0Jpb3bH
	 Pb2lt7MXAL4Yi1jLVLwJ85Avp+hDimOF3YcVRkIxgcba3b2AKKUUAALV3uWa8EdBixukX
	 Latgave+DYSgH26gXjzJ+Np2y70f1twl7XMSQIo86jK0Kcb9KHm7i+MY4O0cfOxap2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=fMcXEcPV;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA51D606A31F
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 21:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA51D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=fMcXEcPV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798753332; bh=V4EfZKM1lnI0o7TvQmMDLP4/LmRJ3assk5hRK4drU9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fMcXEcPVXnHduZ24qD4l3Gtm7wSMwvti5BM9iAwoupDejjO+xUVEUEtU1awC0IWjh
	 WLKrX0e9rNdUWID1GUhvRv7E00ufuzW3x47oTPocX9Myz2csd8eHWcbw5B7c7AaL+i
	 6cpI+O/rza9EUJ3bgXH9yUZ7dpLpdQgxJqdRWDbu7Ql7NRGZn+eR6uSB+K4yT+Buxb
	 4VbaSeoWkjgi4JA0+3lMt7KNtIKS9VEU5FGonrU2pWqQ0UqPCDChTXrl2SdKed22yR
	 85bXSWkVY3NVoqWmYgbqFP//mK7HlOVgpfEF7gv5WsAw4A1BWdVqtRmsAVMY9V3x6G
	 vyVqYHmqpH0IQ==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id B39B8402; Thu, 31 Dec 2026 15:42:12 -0600 (CST)
Date: Thu, 31 Dec 2026 15:42:12 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of
 capability check during userns creation"
Message-ID: <azbMNO6vczfN6FR0@hallyn.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
 <20261231190023.147890-2-danishkhateeb03@gmail.com>
 <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>

On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
> On 31 December 2026 19:00:22 GMT, Danish Khateeb
> <danishkhateeb03@gmail.com> wrote:
> >This reverts commit 8db7265b44a2fcf613aaf0666573b256bb94520b.
> >
> >The next patch removes the only check that passes CAP_OPT_USERNS_CREATE,
> >and no LSM looks at it.
> 
> Huh?? What does this have to do with the bug?????? 

This, nothing.  Except that the fn it adds a flag to isn't
used after the next revert, and that is 100% the cause of the
regression.

> Unless I'm dumb and this is a hidden cause
> 
> NAK. This will have a user later
> 
> >
> >Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> >---
> >
> >Notes:
> >    An LLM was used to help with this patch.
> >
> > include/linux/security.h | 2 --
> > kernel/user_namespace.c  | 3 +--
> > 2 files changed, 1 insertion(+), 4 deletions(-)
> >
> >diff --git a/include/linux/security.h b/include/linux/security.h
> >index 16483d552be6..1b58f53cce16 100644
> >--- a/include/linux/security.h
> >+++ b/include/linux/security.h
> >@@ -75,8 +75,6 @@ struct nsset;
> > #define CAP_OPT_NOAUDIT BIT(1)
> > /* If capable is being called by a setid function */
> > #define CAP_OPT_INSETID BIT(2)
> >-/* Is capable being called from the user namespace creation path? */
> >-#define CAP_OPT_USERNS_CREATE BIT(3)
> > 
> > /* LSM Agnostic defines for security_sb_set_mnt_opts() flags */
> > #define SECURITY_LSM_NATIVE_LABELS	1
> >diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> >index 2a5ae7f338f9..46e0ea2bcad0 100644
> >--- a/kernel/user_namespace.c
> >+++ b/kernel/user_namespace.c
> >@@ -134,8 +134,7 @@ int create_user_ns(struct cred *new)
> > 	 * audit: the creator may never map uid 0.
> > 	 */
> > 	ns->parent_could_setfcap =
> >-		!security_capable(new, parent_ns, CAP_SETFCAP,
> >-				  CAP_OPT_NOAUDIT | CAP_OPT_USERNS_CREATE);
> >+		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
> > 
> > 	ret = ns_common_init(ns);
> > 	if (ret)
> >
> 
> --- Thanks!
