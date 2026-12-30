Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648041;
	b=DZNMyXITyqJYQ6tk7ia8mGtl1ZdZ+pFjGausTbK8gQEwrb1Ab2JForAgBr9lH0xuDHiZ
	 /L5HZF9hapm9aEuoSUqIrp+cda4jBg+Myv4w+d4Vn0uojEvXkMAaS3lrI65OvvkvG4Q9+
	 zMeGg+YDmjqCY+bQc0qSPZmZQxSGOmXOeEo8D5W2AJXsaoL9Sw4VnwPQtGe9PYOp41PWu
	 cwBjUBEOePMAmCazpVxxQh+jSruFu2on3LghdbvDKbRPtBhatkojlzj8YpC7LXcF1q9Ki
	 HDdWOd53i0itFaY9RlfiBAmYKGMXfNniKDPRqIc/VJwj+fYMNOf4ksyS1tnnvLnkAHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
	b=Y5x+OvdOoix+Tjdt7oFNXDUmbvdFn2FegxnU7Na072AjCKeJApdyT+yOJl2/R+LEbhB+
	 sfLjH4YRGhaK0W+UaXEBK+c3VNoFvHoKOp9OS0pbEy8rBWWnWpnEV8aXufhdI3jgM9Djj
	 xNaTOAX7btC9HYKstp7Vmtid8ZsQV7p9wDKJaWa8b+fyF7KOgq8AOu+toSsbn59DuMVKM
	 y48/cb735FA/7R6O4B0IKN1WlpTk8QVpS8YTxpwFDxDT656BpeV2hXpQ5lADOR+504L/r
	 jXUQ7AmiJ5L4752GVxKuynfu8EO4J0qM148zOEneTausC6xLdZOooYzIL+LHWmj11cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=TNVqFKCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D0B606A685
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 16:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D0B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=TNVqFKCa
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59c999af7so50852945ad.2
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 08:27:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648040; cv=none;
        d=google.com; s=arc-20260327;
        b=FmBBp3CrazkG91fKpoJS9qn5dL4NLOaZqwSFgT5EVykbxh5xqvu9F4tjIiC3c5B+bq
         VNEbJ7d32TM7Cpqo5AYu9o3mWw5cC6gJzpFaMfb/iIozi5eN8Z01nJ/KuJ2bYaQ9/U4X
         pwW9cJTKy58eazMmhmJIKocIxpDP2ma/6TfYsoHeB7+Os5yMNHs8Unu2UXgwgsrZPmKB
         jlxHFinLYdyjquO4ujKpNIqIKB6g3VNBX+sWTVmt0pHb2JeLJ2C5+h6diKLVjhSx2J3j
         jVvz4Akrc3qIPBVzfT1notYKqV5SHy8s/3vTgnDU0M0S1r8+4wQRF9jmy6K2Ja9xh7mJ
         5xjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        fh=c7v3it5d46OINzp3DTgXrPn6u8GHj6Hr/hOYkjohk9g=;
        b=g/YLPQNcMwpWKJH5MqqaObmSXor4n5DHe9/Y0qz5niejU2zZ6q1yfWnoAtNu+UWmvt
         LVRUf4EgLpQnvFSk/qVPzLWvaxbAGd6CmjniEAYQnlv5fIDGebG3J6N45OPDmXeCerV3
         gS77NjtLVGm9jsTCDehsIwpDSQ/gsdhBDZwOvjja+7w1p9dHFQTtCY7hteO2qsHje7tb
         /2Km3pyXJMBSVDvGFxuYoUEDUxreIC3aAQi96U7/V2lBg6fvVJWv2iUR5obMIhMtF9vw
         Ed9PJAW84jYHSNjge02ZMu/5HdJrLmfSQo8C8X5pc8UTAEVi3sKPmcDyW86z5Tp010Ou
         r9sg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1798648039; x=1799252839; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        b=TNVqFKCaKBBAxlreyB/Rmu8/uow1Op9QIo4Bi4ShriLeb+oPrxMYW6zSBLsAOfvhx7
         zKhCQ8f6byyyQi/G6Z112AysxwcE/b6YHOzPQPB9gYSKc1oIyaasqKFwZhKRs/DfbVuT
         /dFVXyT3f4BFrBbx9zGOjXkrBTT8Ehg0wi+DeKN0/9V8jRdf/Gt7HSPThPjgyIigKtSJ
         49AG/a5J5Dc40nKHJA58DcoEC3LJK8+wA4HDH7sl5BZ9LWXqTJ9iL/c/V4E1w1Kj0k+b
         RY8Gsd1fsDv9ff3su9gtThdd+fQ7AuiFzWI5aYw7Ayf8pGzA/EjOcq9TuzinTqnXf+oR
         awIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648040; x=1799252840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        b=DeXmr4yssvHM7tWg7Va+wVWfcIGW/qlQeFYpujtJGmSzIrDn2eJa2dc3MUu2LqQJYK
         hGgL9iOFPeSL1wFa6ILaSD6aowg9GEAS6f+dDGS9yps7gX3EeQpC/SNSCvigmkWttZg9
         z/3WeilbdlH6M8216PP7YjcW6PT5Dv8mXBKirqscfkbnFyJSRBvQk76ShxWKRtnBCUWm
         vvWrGkRPEQlY2CLg6898zHQoomr3QYHSUpYwJaHWEvb0oq/FAnSGM9A1AXDhL1WVHedw
         HBwkB0PnVdwWqHKPXTfjfNzRzVUUjra0+uhdmtZKQN4ynsNal0sg61/r8F5Ctbp4vLdJ
         pCIg==
X-Forwarded-Encrypted: i=1; AL+hErFs52jpoBeM3IWKz2Bs5MZTNIwNSDECCjAvdFqjKF2BRufUU5lZBq+tApSLdwmpLRLZkzXDl+waF8xjcg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHudIkHY/sJImfF2bsf+4fYdiVcgtxpAUKz6r3RrB6y77T/+Hb8
	pfC47Ob0fBk/FB7dKlItiFMFR6cn3Ki7U45vDR7xiiJjcjr7NWEB3ixryo3t6b48BO3r5mtB4qw
	99dzpa9dg6MPihStR4vBZyHzC7PjZEAtdsD8Xzaky/swyeM0JexXBgWCY
X-Gm-Gg: AZFdTZfDb90u7hm8EiYowrCd9oYKZ5NBcIc98xJBvUIghc/eATvfYTBXff4/JAWF+wI
	N8c3J4zMZXDjM9RmeLpP6mTzhnfzNBrdXh1oePwgHmnjLuyCqjFu9+ITglBiU3udXit7QJMz5gE
	7URUIqViR7IXJmgKQ1ZUxacA5fVWP5XrQz2X9CFftIovVLvoaUbKklZOJ+aAJ5gM2I83M8A/g72
	LbIliNGM5nzvdTk1ofUd82ZhFYzU/1oZ4TKRbjatOksmmsAJ8RW7ImY3hoBarlG6p0fDJlkUKKn
	OKUDTNaLKnu8g/Zi9wsft0ABxK8m+LDvbxQKCXmjjdNmSrk1QMISUUoR06QcroBrXIRBHqstZd/
	U1G8p/Zt4nQneyWXKhCoJfrCdb0d64DoNQjWywgEiNx9DbfHrOhBCznc8K5iQx244OrZ3AcH+0S
	GyI74pl/k046G2+3wpHtsNm26U0FY3HAjCckBebNjmmuLimkiupw==
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id
 98e67ed59e1d1-3bc15811df6mr15802720a91.65.1798648039383; Wed, 30 Dec 2026
 08:27:19 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 30 Dec 2026 11:27:06 -0500
X-Gm-Features: Aa3M54rzIp6knKYFRN3y5fIydQ_hh8005yCnkUNj0QzduPqTVJbu-L_UGqxA5-8
Message-ID: <CAHC9VhRq0Q3xXzY0ov+d4tZf=PBkR25rGPNJMF=DzraPWec0Ow@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] selinux: don't check setfcap when creating a
 nested user namespace
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, 
	John Johansen <john.johansen@canonical.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Christian Brauner <brauner@kernel.org>, Serge Hallyn <serge@hallyn.com>, 
	Bradley Morgan <bradley.morgan@linux.dev>, "Dr. David Alan Gilbert" <linux@treblig.org>, 
	Adam Williamson <adamwill@fedoraproject.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 8:00=E2=80=AFAM Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>
> Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
> snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
> CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.

Looking at this quickly I don't really like the special casing with
CAP_OPT_USERNS_CREATE in the SELinux code.  (Re)reading commit
2397c70f7645 and the motivation in the description, I think the best
option now is to revert 2397c70f7645 and find a different way to
handle this.

> Existing policies never had to allow that.  In Fedora, xdm_t can create
> user namespaces and has cap_userns { sys_admin }, but not setfcap, so
> bubblewrap fails there:
>
>   bwrap: setting up uid map: Operation not permitted
>
> "bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
> uid 0 back to the user in a second one.  It has all capabilities in the
> first one, so this used to work.  GTK loads images in such a sandbox, so
> lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
> audited, so nothing is logged either.
>
> Only skip it if the parent isn't the initial user namespace, so that root
> without setfcap still can't map uid 0.
>
> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for =
mapping uid 0")
> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
>
> Notes:
>     v2:
>     - Only skip the check if the parent isn't init_user_ns. With v1, root=
 in a
>       domain without setfcap could map uid 0 again, like before 2397c70f7=
645.
>       Found by Sashiko.
>     - I didn't add the Reviewed-by tags for v1, because the check has cha=
nged.
>
>     v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb0=
3@gmail.com/
>
>     Serge: I kept CAP_OPT_USERNS_CREATE, because SELinux needs it to tell=
 this
>     check from a normal CAP_SETFCAP one. If you'd rather do it another wa=
y, I
>     can change it.
>
>     Reverting 2397c70f7645 would fix this too, but then a task that Landl=
ock
>     denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this seri=
es
>     that is still refused.
>
>     2397c70f7645 is marked for stable. If it gets backported, it needs th=
is
>     series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
>
>     Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
>     a79543c10b20, with KASAN and lockdep:
>
>                                       before    v1      v2
>       lightdm login screen            missing   shown   shown
>       in xdm_t, as user lightdm:
>         bwrap --unshare-all --dev     EPERM     ok      ok
>         unshare -r unshare -r         EPERM     ok      ok
>       in xdm_t, as root:
>         unshare -r                    EPERM     ok      EPERM
>
>     The namespaces setfcap_test selftest passes, and the results of Landl=
ock's
>     cap_test are the same before and after.
>
>     An LLM was used to help with this patch.
>
>  security/selinux/hooks.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 54bec0ff7680..1b105d705fbc 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const =
struct cred *old,
>  static int selinux_capable(const struct cred *cred, struct user_namespac=
e *ns,
>                            int cap, unsigned int opts)
>  {
> +       /* Policies that allow creating user namespaces may lack setfcap.=
 */
> +       if ((opts & CAP_OPT_USERNS_CREATE) && ns !=3D &init_user_ns)
> +               return 0;
> +
>         return cred_has_capability(cred, cap, opts, ns =3D=3D &init_user_=
ns);
>  }

--=20
paul-moore.com
