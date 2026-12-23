Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063403;
	b=v7MkZwovjbg74wwwjW7QCgy38ai/2nL0xEq0OmAn28Ah+j2WxvcEHqHc7XvYcH04esUG
	 tHjlo90BDWIJz0b7zObBnJbIoiDyI+3HI6XkU3OVNfi5iirDYCCzSr+1N67qeFxiGswwn
	 hJjNzG+CN1A6kuuGMZ22OcCXixzpIPIFrLmaBBmfpeM0l8j8V5ThTE0RHk2RSQh+9JknC
	 PdFRiPIyT1igbZw5vL2irOoEnxPohIsMrxOgRoR/B3ll0XEHhC1O75FYJRSsHl8XsZppq
	 tGISxpNQc9g696uYLWHI8AGeh3Ub1oAJyRRkxfhM/Nhwl9bHZM0V5z+ZLDxSvECXOrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063403;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Chocolate:X-Operating-System:
	 X-Uptime:User-Agent;
	bh=Nvr8s28PcoGBiewZNdIK9quRFErOgrb7FexmdSKlvV4=;
	b=Vo/w1rjf4VOQmCDLcXBHCfsUb8n+f6NttZ//WcT7jM2R6CZVZ6K/hTmD7Z84TXqe+bXi
	 SLKz+vkx6Vi1GDBo+5PFFmQJpLSu5+6unNvKaql6gm6nJ/Th/2pIC1UNbvzVia7jeAwRk
	 8no2ZfcoCCABn+0nBR7Zxi3U3xc93OaIgo323JFXejNVjAhc/zCHvilVFXI5umRNrRvg3
	 vOnLMQ/sqreK8rzjWl7jFx3KS05F9/Rq1or0X/77dlsrv99lcATI6QXTYCvNWS/Y2qkbV
	 IVPaKtZG1GzVckT1WWn8+jlvWKtGNyqiKMaC7cqf5bXPW9WwPfQ7IZV0C5NdYQuP1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=DkoHHWr5;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9399B606A31A
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 22:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9399B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=DkoHHWr5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=Nvr8s28PcoGBiewZNdIK9quRFErOgrb7FexmdSKlvV4=; b=DkoHHWr5PGeAbm8a
	ov8VRkJqKSn1l54woaQeRaxpZfUY1KkDnmGBbd341cUbfvAg/BHlw50+HLVc1OuYmdECEalBUVf7E
	Mk0YTs2wEodJjS6iZa5+/F//9FasMh8RkQP0ld1z48EgevDINrCUYLcxkHed+JxY59h80u+QKFsLZ
	MclHpw5hWoMs/+M1Qh+kvFyzuz38MIT4QHbm2jjYeyyqM5sTh4m0kXOfX2FMMOL8k2QzQpPK3/X4S
	ct5KYzzXSAbqm2KZCiL2gGHaHDLfnO8WL81V+aVHtCVMvz34PKNxvYl9LMNf2XpLB9NWqjCIJCplP
	wl8HimDKyCa1bpj0BA==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xgUQZ-00000002fwm-30yb;
	Wed, 23 Dec 2026 22:03:19 +0000
Date: Wed, 23 Dec 2026 22:03:19 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: brauner@kernel.org, regressions@lists.linux.dev,
	regressions@leemhuis.info, harry.wentland@amd.com, serge@hallyn.com
Subject: Re: Regression with audio and lightdm-gtk-gre crash in head
Message-ID: <ayxFJw4ZiMX8DvT-@gallifrey>
References: <ayr3aPtaYJyujvp4@gallifrey>
 <aywN3ttpmRyzMPrU@gallifrey>
 <90987AF7-30C7-4912-826B-065843F31A07@linux.dev>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <90987AF7-30C7-4912-826B-065843F31A07@linux.dev>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 21:59:38 up 7 days,  5:44,  2 users,  load average: 0.00, 0.00, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* Bradley Morgan (bradley.morgan@linux.dev) wrote:
> On 23 December 2026 18:07:26 GMT, "Dr. David Alan Gilbert"
> <linux@treblig.org> wrote:
> >* Dr. David Alan Gilbert (linux@treblig.org) wrote:
> >> Hi,
> >>   I've not bisected this yet, but somewhere between
> >>   7.3.10-300.fc45.x86_64
> >> and
> >>   Linus' 21st december c912c0c963de8cfd561de2f7711a06eb3a623f6c on head
> >> I'm seeing a pair of odd regressions, AMD GPU _may_ be a common point:
> >> 
> >>   a) I get no audio output through HDMI
> >>   b) I get a crash in lightdm-gtk-gre - it won't start, but I can
> >> manually start an X session with X&xterm and then run a full session.
> >
> >I've bisected this to:
> >2397c70f76451e3d6b8f85458229b8f93b1f5cb7 is the first 'bad' commit
> >commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7 (HEAD)
> >Author: Mickaël Salaün <mic@digikod.net> 
> >Date:   Tue Nov 10 15:42:04 2026 +0100
> >
> >    userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0
> >    Reviewed-by: Serge Hallyn <serge@hallyn.com>
> >    Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
> >    Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> 
> Ah crap, that broke userspace!

Don't worry, they're all asleep for xmas.

> Here's something small I suggest to fix it, what do you guys reckon?

Thanks for the patch, but it doesn't seem to be helping here.
(Tested on the slightly newer current head of 204d9a62039b78714199e4e77b03d07618af1f3e )

Dave

> userns: only ask LSMs about CAP_SETFCAP the creator actually has
> 
> security_capable() in create_user_ns() runs for every creator,
> including unprivileged ones with no CAP_SETFCAP to snapshot.
> That turns a snapshot into a real capability check against
> LSM policy for domains that never held the cap, e.g. a greeter
> or audio service creating a sandbox namespace, and the denial
> then poisons parent_could_setfcap for the uid_map write.
> 
> Short circuit on cap_raised() first. Creators without the cap
> snapshot false exactly as before, no LSM check. Creators with
> it still get the LSM denial Mickael wanted.
> 
> The broken commit introduced a regression in userspace, breaking
> lightdm-gtk-gre / audio.
> 
> Reported-by: Dr. David Alan Gilbert <linux@treblig.org>
> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  kernel/user_namespace.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -128,13 +128,14 @@ int create_user_ns(struct cred *new)
>  	if (ns)
>  		goto fail_dec;
>  
>  	/*
>  	 * verify_root_map() relies on this once the creator only has
>  	 * capabilities in the new namespace. Let LSMs deny it, but do not
>  	 * audit: the creator may never map uid 0.
>  	 */
> -	ns->parent_could_setfcap =
> +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP) &&
>  		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
>  
>  	ret = ns_common_init(ns);
>  	if (ret)
> 
> >
> >which seems weird, but there we are.
> >
> >I checked straight 7.4.0 works fine.
> >So giving some other random information:
> >
> >  a) Fedora 45 x86-64
> >  b) The core I'm seeing is in the lightdm-gtk-greeter - it's 100% reliable
> >     crash
> >  c) It's running X on a Radeon 550
> >
> >journal output:
> >Dec 23 17:55:34 dalek systemd[1]: Started lightdm.service - Light Display
> >Manager.
> >Dec 23 17:55:34 dalek audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295
> >ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=lightdm
> >comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=? terminal=?
> >res=success'
> >Dec 23 17:55:35 dalek audit[2800]: CRED_ACQ pid=2800 uid=0 auid=4294967295
> >ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> >msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> >Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
> >session opened for user lightdm(uid=973) by (uid=0)
> >Dec 23 17:55:35 dalek systemd-logind[1734]: New session 'c5' of user
> >'lightdm' with class 'greeter' and type 'x11'.
> >Dec 23 17:55:35 dalek systemd[1]: Started session-c5.scope - Session c5 of
> >User lightdm.
> >Dec 23 17:55:35 dalek audit[2800]: USER_START pid=2800 uid=0
> >auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> >msg='op=PAM:session_open grantors=pam_unix,pam_systemd acct="lightdm"
> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> >Dec 23 17:55:35 dalek audit[2804]: ANOM_ABEND auid=4294967295 uid=973
> >gid=971 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> >pid=2804 comm="lightdm-gtk-gre" exe="/usr/bin/lightdm-gtk-greeter" sig=6
> >res=1
> >Dec 23 17:55:35 dalek systemd-coredump[2852]: Process 2804
> >(lightdm-gtk-gre) of user 973 terminated abnormally with signal 6/ABRT,
> >processing...
> >Dec 23 17:55:35 dalek systemd-coredump[2853]: Process 2804
> >(lightdm-gtk-gre) of user 973 dumped core.
> >                                              Module liblightdm-gobject-1.so.0 from rpm lightdm-1.33.1-7.fc45.x86_64
> >                                              Module lightdm-gtk-greeter from rpm lightdm-gtk-2.0.8-17.fc45.x86_64
> >                                              #46 0x0000562c2a954bd8 greeter_background_set_active_monitor (lightdm-gtk-greeter + 0x1abd8)
> >                                              #47 0x0000562c2a956c0f greeter_background_connect (lightdm-gtk-greeter + 0x1cc0f)
> >                                              #48 0x0000562c2a9506be main (lightdm-gtk-greeter + 0x166be)
> >                                              #51 0x0000562c2a951925 _start (lightdm-gtk-greeter + 0x17925)
> >Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
> >session closed for user lightdm
> >Dec 23 17:55:35 dalek audit[2800]: USER_END pid=2800 uid=0 auid=4294967295
> >ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> >msg='op=PAM:session_close grantors=pam_unix,pam_systemd acct="lightdm"
> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> >Dec 23 17:55:35 dalek audit[2800]: CRED_DISP pid=2800 uid=0
> >auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> >msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> >
> >Dave
> >
> >>   (Whether a is due to b I'm not sure).
> >> 
> >> 09:00.0 VGA compatible controller: Advanced Micro Devices, Inc.
> >[AMD/ATI] Lexa PRO [Radeon 540/540X/550/550X / RX 540X/550/550X] (rev c7)
> >> on Ryzen 9 3950X, Fedora 45.
> >> 
> >> (Note this machine has run upstream kernels plenty before).
> >> I'm using Fedora45's .config as my starting point.
> >> 
> >> The lightdm crash ends in :
> >> #5  0x00007fbe2a29aa32 in g_assertion_message_error
> >>     (domain=0x7fbe2a6722b4 "Gtk", file=0x7fbe2a682a2f
> >"../gtk/gtkiconhelper.c", line=495, func=0x7fbe2a6db410
> ><__func__.4.lto_priv.88> "ensure_surface_for_gicon", expr=<optimized out>,
> >error=0x562214a9b060, error_domain=0, error_code=0)
> >>     at ../glib/gtestutils.c:3648
> >> #6  0x00007fbe2aaa8f89 in ensure_surface_for_gicon
> >(self=self@entry=0x562214c69740 [GtkIconHelper], style=0x562214c8f070
> >[GtkCssStaticStyle], dir=dir@entry=GTK_TEXT_DIR_LTR, scale=scale@entry=1,
> >gicon=gicon@entry=0x562214c8e9c0)
> >>     at ../gtk/gtkiconhelper.c:495
> >> #7  0x00007fbe2aaa9346 in gtk_icon_helper_load_surface
> >(self=self@entry=0x562214c69740 [GtkIconHelper], scale=1) at
> >../gtk/gtkiconhelper.c:567
> >> 
> >> For alsa differences on the working one I see:
> >>
> >---------------------------------------------------------------------------
> >> Node 0x02 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> >>   Converter: stream=0, channel=0
> >>   Digital: Enabled
> >>   Digital category: 0x0
> >>   IEC Coding Type: 0x0
> >> Node 0x03 [Pin Complex] wcaps 0x400381: Stereo Digital
> >>   Pincap 0x00000094: OUT Detect HDMI
> >>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
> >>     Conn = Digital, Color = Unknown
> >>     DefAssociation = 0xf, Sequence = 0x0
> >>   Pin-ctls: 0x40: OUT
> >>   Unsolicited: tag=00, enabled=0
> >>   Connection: 1
> >>      0x02
> >> Node 0x04 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> >>   Converter: stream=0, channel=0
> >>   Digital: Enabled
> >>   Digital category: 0x0
> >>   IEC Coding Type: 0x0
> >> Node 0x05 [Pin Complex] wcaps 0x400381: Stereo Digital
> >>   Pincap 0x00000094: OUT Detect HDMI
> >>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
> >>     Conn = Digital, Color = Unknown
> >>     DefAssociation = 0xf, Sequence = 0x0
> >>   Pin-ctls: 0x40: OUT
> >>   Unsolicited: tag=00, enabled=0
> >>   Connection: 1
> >>      0x04
> >> Node 0x06 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> >>   Device: name="HDMI 2", type="HDMI", device=8
> >>   Converter: stream=1, channel=0
> >>   Digital: Enabled GenLevel
> >>   Digital category: 0x2
> >> 
> >>
> >---------------------------------------------------------------------------
> >> 
> >> but the broken one has both 'Digital:' without the enabled.
> >> Also on the broken one it's showing 'Subdevices: 1/1' on the monitor I
> >feed
> >> audio to, but 0/1 on the working kernel.
> >> 
> >> Shrug.
> >> I'll bisect.
> >> 
> >> Dave
> >> 
> >> -- 
> >>  -----Open up your eyes, open up your mind, open up your code -------   
> >> / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
> >> \        dave @ treblig.org |                               | In Hex /
> >>  \ _________________________|_____ http://www.treblig.org   |_______/
> >
> 
> --- Thanks!
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
