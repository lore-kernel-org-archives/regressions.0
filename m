Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189901;
	b=aNrXn8gOoy0pXoYvmL7Os+tMarGyBirYZw/qFeMd7tW5um1Exs16k9T4713+KzkrTVUX
	 QWRDY1eomwE/pcomUl+HdI7bRT2SJie1v+ijndf+Y2nhtiHCExYqODsd28QeLsEYTgN2g
	 w7PRzNrXPYZTR1TrIiXjULWq+NywnOcKNP4vJmwjVRmuL/SaV9EaDgCAB1/vp5o3kPLcp
	 K9HtNqYspzXQXeJs28jOmSwMBsiLPjm4p+dWuyeC+i9aoJOLwpQW6RDeVl9f4JoD9hEmG
	 cf7fDM5LBxROC7bITj11k39uB0RHEW48pujFewQRv7o9Gp6dCrDn3AZY3SGzMdJtizg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189901;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9JrnFs9FxiXIpKBj24iTiM7wo8Gb+e1iB6NvYmnXyI8=;
	b=0W4ieAolfnXuNl6pdFyaHAfIaqXdJ5yvdfhp5Tc2ZVOyTHZSqJQqiw+OcIdlg5oI4jrJ
	 RQ/Lmb9/dm4qW9OaEcwAgrN38LQmeT558JhV3cZQPCUw/FcAe2T+cqTChQaztnQFrSAFq
	 sy/oKjlcXeEPfVrSwF9fO9cqiMy+Hp4yHyit45lOsXMLBjBRXlHsQ6dE/5O0mCL+R0gRM
	 Tp6pTdGLYIU8s6jB2DpPkIun4VGgNi1lKFCHtCclk0S7fz53iqqX6L7/3OspHIXGAxlK1
	 LNipg1ATmW8dV1rOtzlvq4LkJ+olOXS9qxB+MygH3+ZAaQgAageDk2QdWE9OEL/7DDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZI7k66ha;
	arc=none smtp.remote-ip=91.218.175.92
Received: from out-92.mta0.migadu.com (out-92.mta0.migadu.com [91.218.175.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2BA606A321
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 09:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB2BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZI7k66ha
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=KUmfjliFy7k173zV/rFn5easaqsTz5h5WGpnFpV5Im8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798189898; v=1; x=1798794698;
 b=ZI7k66hab8FByBBP+2XyBRBmcrgNCm/ULb183ziC4LpQDyQDTrvwOtDrisGUt20jW6rz391Z
 VTpGKYofoPdi8qXVtivBfvHkluOeyRabe+rFDpVaGCc1Qaczjy0EHeMAqeRD6ZURA23WyU1pwo/
 vg90IzU5rKWW004mF96fCcJY=
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2ad41fe8174ac2ac;
	Fri, 25 Dec 2026 09:11:38 +0000
X-Mizu-Trace-ID: 2ad41fe8174ac2ac
X-Migadu-Flow: FLOW_OUT
Date: Fri, 25 Dec 2026 09:11:35 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Danish Khateeb <danishkhateeb03@gmail.com>, Paul Moore <paul@paul-moore.com>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 John Johansen <john.johansen@canonical.com>,
 Georgia Garcia <georgia.garcia@canonical.com>
CC: =?UTF-8?Q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
 =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
 Christian Brauner <brauner@kernel.org>, Serge Hallyn <serge@hallyn.com>,
 "Dr. David Alan Gilbert" <linux@treblig.org>,
 Adam Williamson <adamwill@fedoraproject.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/2=5D_selinux=3A_don=27t_check_?=
 =?US-ASCII?Q?setfcap_when_creating_a_user_namespace?=
In-Reply-To: <20261225024254.88465-1-danishkhateeb03@gmail.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
Message-ID: <FC4EB767-6F07-45DE-BF97-C08749FBEB92@linux.dev>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 25 December 2026 02:42:53 GMT, Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
>snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
>CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.
>
>Existing policies never had to allow that.  In Fedora, xdm_t can create
>user namespaces and has cap_userns { sys_admin }, but not setfcap, so
>bubblewrap fails there:
>
>  bwrap: setting up uid map: Operation not permitted
>
>"bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
>uid 0 back to the user in a second one.  It has all capabilities in the
>first one, so this used to work.  GTK loads images in such a sandbox, so
>lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
>audited, so nothing is logged either.
>
>Skip it.  Policies still control the creation of user namespaces with
>user_namespace { create }.
>
>Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
>Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
>Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev> 

Whole series


>Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
>---
>
>Notes:
>    Checking cap_raised() first, as suggested in the report's thread, doesn't
>    help because bwrap does have CAP_SETFCAP in the first namespace.
>    
>    Reverting 2397c70f7645 would fix this too, but then a task that Landlock
>    denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this series
>    that is still refused.
>    
>    2397c70f7645 is marked for stable. If it gets backported, it needs this
>    series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
>    
>    Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
>    a79543c10b20, with KASAN and lockdep:
>    
>                                      before    after
>      lightdm login screen            missing   shown
>      in xdm_t:
>        bwrap --unshare-all           ok        ok
>        bwrap --unshare-all --dev     EPERM     ok
>        unshare -r unshare -r         EPERM     ok
>    
>    The namespaces setfcap_test selftest passes, and the results of Landlock's
>    cap_test are the same before and after. I didn't look into the HDMI audio
>    problem from the report.
>    
>    An LLM was used to help with this patch.
>
> security/selinux/hooks.c | 4 ++++
> 1 file changed, 4 insertions(+)
>
>diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
>index 54bec0ff7680..31315f7e5e92 100644
>--- a/security/selinux/hooks.c
>+++ b/security/selinux/hooks.c
>@@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
> static int selinux_capable(const struct cred *cred, struct user_namespace
> *ns,
> 			   int cap, unsigned int opts)
> {
>+	/* Policies that allow creating user namespaces may lack setfcap. */
>+	if (opts & CAP_OPT_USERNS_CREATE)
>+		return 0;
>+
> 	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
> }
> 
>
>base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
>

--- Thanks!
