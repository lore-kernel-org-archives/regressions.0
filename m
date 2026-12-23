Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053229;
	b=yzO8DO2W5Sf0iqHRsRY930EcA/3b34g/D7xgCfyuilg6OSg78xjID+SrGv32dXOa3/bj
	 eHY4pOG4PGFBqymSFG8iB0iS+W57T/Z6lF4vN4aHXnbi+sf8YdLpOYhEVH//VreIuXxES
	 y3yAaB7FgvPkG+E/dgOX0+j2YFGQM37cWw/S9eJsFCMkUpxYrkuZIcUlFuQnR0S6TO5vZ
	 nXASicpE36PAH/tTVHXRDIIJL/hHP56BxZw0GEUzmn2fzqRGjreQQTreLZvTOPKX0CIwf
	 sLDm0wN2y4s4+qPfD0D2n5tU79yrVPdhUSAgU10BYCO+qnI/Y8Br5aWc+3t0pZpYbag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053229;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rwnk/pwHmmpCmMgAo3ziCJ/tBchYEacPXdB0QPXfYYo=;
	b=OpUOZ/PS8egOiqBNue3gHSdUHwrXmFZt031D0xvmh8xhi3+7loq4w1TAe/45VFx8ZXu/
	 /aIy41nlLEG8IjSy44wGL0aiKG6QfJNaxo0AVUST+HLMgwG7Yspsn4ZaVGaq9RLITBJrE
	 Qe/w0Q30zLam8CTh1kVUTl8OZjTgE3JJII4Z09heqZWlxOW/GhLhjO9NKQfgF4lzx3h1f
	 UkbSTbbF61Kf9P5/Ym8PGXaEM/gGqYUGOmORsnG8De0721Itnv0HsY1L9A2XMhXYqkbt9
	 sek3tXp16LxSpJpHzUpaXFy+s1FQFFrn5PCZYJzKNUgHuF2ViZiE03Fn+B+g4yla5kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GCk23OP7;
	arc=none smtp.remote-ip=91.218.175.130
Received: from out-130.mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C62606A337
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 19:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C62606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GCk23OP7
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=d4Ll4Bky34J0dgCKMsD4UecoqwgqxgofNGr9AKAF4bQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798053226; v=1; x=1798658026;
 b=GCk23OP7quQackXXlvmatNo6+JqCozdvdDodC2HRNkW/EMuU+zz+8IXzmRqkZ9hegyMmIVKB
 uAoTg0czI3pjD6SToQ1mPUxJ5JoX3ZUuzv00MtmM719nP7ze27vWcPLzr2C870kx6xvlucvK9lN
 NvMhccYsjTQQV46+iwWQ5eNQ=
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 04f2c7ad8f11ff5b;
	Wed, 23 Dec 2026 19:13:45 +0000
X-Mizu-Trace-ID: 04f2c7ad8f11ff5b
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 19:13:41 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: "Dr. David Alan Gilbert" <linux@treblig.org>, brauner@kernel.org,
 regressions@lists.linux.dev, regressions@leemhuis.info
CC: harry.wentland@amd.com, serge@hallyn.com
Subject: Re: Regression with audio and lightdm-gtk-gre crash in head
In-Reply-To: <aywN3ttpmRyzMPrU@gallifrey>
References: <ayr3aPtaYJyujvp4@gallifrey> <aywN3ttpmRyzMPrU@gallifrey>
Message-ID: <90987AF7-30C7-4912-826B-065843F31A07@linux.dev>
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

On 23 December 2026 18:07:26 GMT, "Dr. David Alan Gilbert"
<linux@treblig.org> wrote:
>* Dr. David Alan Gilbert (linux@treblig.org) wrote:
>> Hi,
>>   I've not bisected this yet, but somewhere between
>>   7.3.10-300.fc45.x86_64
>> and
>>   Linus' 21st december c912c0c963de8cfd561de2f7711a06eb3a623f6c on head
>> I'm seeing a pair of odd regressions, AMD GPU _may_ be a common point:
>> 
>>   a) I get no audio output through HDMI
>>   b) I get a crash in lightdm-gtk-gre - it won't start, but I can
>> manually start an X session with X&xterm and then run a full session.
>
>I've bisected this to:
>2397c70f76451e3d6b8f85458229b8f93b1f5cb7 is the first 'bad' commit
>commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7 (HEAD)
>Author: Mickaël Salaün <mic@digikod.net> 
>Date:   Tue Nov 10 15:42:04 2026 +0100
>
>    userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0
>    Reviewed-by: Serge Hallyn <serge@hallyn.com>
>    Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
>    Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Ah crap, that broke userspace!

Here's something small I suggest to fix it, what do you guys reckon?

userns: only ask LSMs about CAP_SETFCAP the creator actually has

security_capable() in create_user_ns() runs for every creator,
including unprivileged ones with no CAP_SETFCAP to snapshot.
That turns a snapshot into a real capability check against
LSM policy for domains that never held the cap, e.g. a greeter
or audio service creating a sandbox namespace, and the denial
then poisons parent_could_setfcap for the uid_map write.

Short circuit on cap_raised() first. Creators without the cap
snapshot false exactly as before, no LSM check. Creators with
it still get the LSM denial Mickael wanted.

The broken commit introduced a regression in userspace, breaking
lightdm-gtk-gre / audio.

Reported-by: Dr. David Alan Gilbert <linux@treblig.org>
Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/user_namespace.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -128,13 +128,14 @@ int create_user_ns(struct cred *new)
 	if (ns)
 		goto fail_dec;
 
 	/*
 	 * verify_root_map() relies on this once the creator only has
 	 * capabilities in the new namespace. Let LSMs deny it, but do not
 	 * audit: the creator may never map uid 0.
 	 */
-	ns->parent_could_setfcap =
+	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP) &&
 		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
 
 	ret = ns_common_init(ns);
 	if (ret)

>
>which seems weird, but there we are.
>
>I checked straight 7.4.0 works fine.
>So giving some other random information:
>
>  a) Fedora 45 x86-64
>  b) The core I'm seeing is in the lightdm-gtk-greeter - it's 100% reliable
>     crash
>  c) It's running X on a Radeon 550
>
>journal output:
>Dec 23 17:55:34 dalek systemd[1]: Started lightdm.service - Light Display
>Manager.
>Dec 23 17:55:34 dalek audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295
>ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=lightdm
>comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=? terminal=?
>res=success'
>Dec 23 17:55:35 dalek audit[2800]: CRED_ACQ pid=2800 uid=0 auid=4294967295
>ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
>exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
>Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
>session opened for user lightdm(uid=973) by (uid=0)
>Dec 23 17:55:35 dalek systemd-logind[1734]: New session 'c5' of user
>'lightdm' with class 'greeter' and type 'x11'.
>Dec 23 17:55:35 dalek systemd[1]: Started session-c5.scope - Session c5 of
>User lightdm.
>Dec 23 17:55:35 dalek audit[2800]: USER_START pid=2800 uid=0
>auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>msg='op=PAM:session_open grantors=pam_unix,pam_systemd acct="lightdm"
>exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
>Dec 23 17:55:35 dalek audit[2804]: ANOM_ABEND auid=4294967295 uid=973
>gid=971 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>pid=2804 comm="lightdm-gtk-gre" exe="/usr/bin/lightdm-gtk-greeter" sig=6
>res=1
>Dec 23 17:55:35 dalek systemd-coredump[2852]: Process 2804
>(lightdm-gtk-gre) of user 973 terminated abnormally with signal 6/ABRT,
>processing...
>Dec 23 17:55:35 dalek systemd-coredump[2853]: Process 2804
>(lightdm-gtk-gre) of user 973 dumped core.
>                                              Module liblightdm-gobject-1.so.0 from rpm lightdm-1.33.1-7.fc45.x86_64
>                                              Module lightdm-gtk-greeter from rpm lightdm-gtk-2.0.8-17.fc45.x86_64
>                                              #46 0x0000562c2a954bd8 greeter_background_set_active_monitor (lightdm-gtk-greeter + 0x1abd8)
>                                              #47 0x0000562c2a956c0f greeter_background_connect (lightdm-gtk-greeter + 0x1cc0f)
>                                              #48 0x0000562c2a9506be main (lightdm-gtk-greeter + 0x166be)
>                                              #51 0x0000562c2a951925 _start (lightdm-gtk-greeter + 0x17925)
>Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
>session closed for user lightdm
>Dec 23 17:55:35 dalek audit[2800]: USER_END pid=2800 uid=0 auid=4294967295
>ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>msg='op=PAM:session_close grantors=pam_unix,pam_systemd acct="lightdm"
>exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
>Dec 23 17:55:35 dalek audit[2800]: CRED_DISP pid=2800 uid=0
>auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
>exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
>
>Dave
>
>>   (Whether a is due to b I'm not sure).
>> 
>> 09:00.0 VGA compatible controller: Advanced Micro Devices, Inc.
>[AMD/ATI] Lexa PRO [Radeon 540/540X/550/550X / RX 540X/550/550X] (rev c7)
>> on Ryzen 9 3950X, Fedora 45.
>> 
>> (Note this machine has run upstream kernels plenty before).
>> I'm using Fedora45's .config as my starting point.
>> 
>> The lightdm crash ends in :
>> #5  0x00007fbe2a29aa32 in g_assertion_message_error
>>     (domain=0x7fbe2a6722b4 "Gtk", file=0x7fbe2a682a2f
>"../gtk/gtkiconhelper.c", line=495, func=0x7fbe2a6db410
><__func__.4.lto_priv.88> "ensure_surface_for_gicon", expr=<optimized out>,
>error=0x562214a9b060, error_domain=0, error_code=0)
>>     at ../glib/gtestutils.c:3648
>> #6  0x00007fbe2aaa8f89 in ensure_surface_for_gicon
>(self=self@entry=0x562214c69740 [GtkIconHelper], style=0x562214c8f070
>[GtkCssStaticStyle], dir=dir@entry=GTK_TEXT_DIR_LTR, scale=scale@entry=1,
>gicon=gicon@entry=0x562214c8e9c0)
>>     at ../gtk/gtkiconhelper.c:495
>> #7  0x00007fbe2aaa9346 in gtk_icon_helper_load_surface
>(self=self@entry=0x562214c69740 [GtkIconHelper], scale=1) at
>../gtk/gtkiconhelper.c:567
>> 
>> For alsa differences on the working one I see:
>>
>---------------------------------------------------------------------------
>> Node 0x02 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>>   Converter: stream=0, channel=0
>>   Digital: Enabled
>>   Digital category: 0x0
>>   IEC Coding Type: 0x0
>> Node 0x03 [Pin Complex] wcaps 0x400381: Stereo Digital
>>   Pincap 0x00000094: OUT Detect HDMI
>>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
>>     Conn = Digital, Color = Unknown
>>     DefAssociation = 0xf, Sequence = 0x0
>>   Pin-ctls: 0x40: OUT
>>   Unsolicited: tag=00, enabled=0
>>   Connection: 1
>>      0x02
>> Node 0x04 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>>   Converter: stream=0, channel=0
>>   Digital: Enabled
>>   Digital category: 0x0
>>   IEC Coding Type: 0x0
>> Node 0x05 [Pin Complex] wcaps 0x400381: Stereo Digital
>>   Pincap 0x00000094: OUT Detect HDMI
>>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
>>     Conn = Digital, Color = Unknown
>>     DefAssociation = 0xf, Sequence = 0x0
>>   Pin-ctls: 0x40: OUT
>>   Unsolicited: tag=00, enabled=0
>>   Connection: 1
>>      0x04
>> Node 0x06 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>>   Device: name="HDMI 2", type="HDMI", device=8
>>   Converter: stream=1, channel=0
>>   Digital: Enabled GenLevel
>>   Digital category: 0x2
>> 
>>
>---------------------------------------------------------------------------
>> 
>> but the broken one has both 'Digital:' without the enabled.
>> Also on the broken one it's showing 'Subdevices: 1/1' on the monitor I
>feed
>> audio to, but 0/1 on the working kernel.
>> 
>> Shrug.
>> I'll bisect.
>> 
>> Dave
>> 
>> -- 
>>  -----Open up your eyes, open up your mind, open up your code -------   
>> / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
>> \        dave @ treblig.org |                               | In Hex /
>>  \ _________________________|_____ http://www.treblig.org   |_______/
>

--- Thanks!
