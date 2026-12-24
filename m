Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108088;
	b=SnkitbvV8qyTDnNP8cJyddO2wBNLtqtC1Nd1NfvrYTqhMr32439Gv4pk2f2wuTnqoUNt
	 HRuyYiM04Z/8ha95tsYXGK8oOvviQo5XVqXc2jaKoPSHJ/ABZF36aqFzw0up0sFVaoY0Y
	 s48K2sA4/3eX1pYso6nsX8EEZIE89pBAHWuBr8CiboACYEPfTeZzPWIQE+BUSSnNPTdI7
	 2Ech0zPDFzPF83q/2idAX+5g3Zx/NEhqljlXGZvtPQaa2L9WyL0Nr/iSCLQhqTcr4/krP
	 Y1/jPM4bGP4dNSUbrW28ov4uxJA9vpcyCU7wGKfj8uKqAc6rZm782zDHUKSuUBj/l+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108088;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=odAOg2mtb3om6/Goc6qiaO64gTT6+N7y3V/eiCxEtgY=;
	b=n2DWAJo7cKNXrzbYHXan0qYblcze7fFunR9iapokD2GgQyx9XTnaZ3XBcWwM98VeWOAq
	 xC6IQKtp1jLb7wsO+Rtztz9kh9M1WBGmYgII7iIxHZiOn2oavaebfrnpgxHqMRd2a3xog
	 IeRbp+kr6LxGhA4zVurjc5lVI6qk0hWZayzvVdN95dqzfc5HMzHQp+hUnDhaltH8aKP49
	 62v5J97dURN/pcMuKVfL/t02G1LHne62etaquRIo8hJFcF/MwlJo179biUf3Lwe+6aeJX
	 nxEyj03lqTuK97QLHUpjtxOnU+54snhxslcSxScdrLfqPRgsYHLNgs0l9UxcuvtiBgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wX3GzjPl;
	arc=none smtp.remote-ip=91.218.175.73
Received: from out-73.mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7B3606A31A
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 10:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wX3GzjPl
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=jEienUWhzqyTcZxOnjURNhAPeC5ePXq6JOYPv8KWs2w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798108085; v=1; x=1798712885;
 b=wX3GzjPlhrQmXLa3NhPSHHnau/0AGWIVlhVwgSWfynz+Bf2/Fm898OWEReJ/KaATlUlzUSgc
 MvCPSbLiZC0b9hweQ0r89guHrzK+Am7R7ykQM+PVd5sK8I+2oCt3hTvbIHFYyfieFgemf7T41r8
 x32vXzXjm/Fp4U+0v/8bBf3E=
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5d2a5cf0f34983d3;
	Thu, 24 Dec 2026 10:28:05 +0000
X-Mizu-Trace-ID: 5d2a5cf0f34983d3
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 10:28:01 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: "Dr. David Alan Gilbert" <linux@treblig.org>
CC: brauner@kernel.org, regressions@lists.linux.dev, regressions@leemhuis.info,
 harry.wentland@amd.com, serge@hallyn.com
Subject: Re: Regression with audio and lightdm-gtk-gre crash in head
In-Reply-To: <ayxFJw4ZiMX8DvT-@gallifrey>
References: <ayr3aPtaYJyujvp4@gallifrey> <aywN3ttpmRyzMPrU@gallifrey> <90987AF7-30C7-4912-826B-065843F31A07@linux.dev> <ayxFJw4ZiMX8DvT-@gallifrey>
Message-ID: <2304651C-C8D3-4888-ADE3-DD3A5B9DC2A1@linux.dev>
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

On 23 December 2026 22:03:19 GMT, "Dr. David Alan Gilbert"
<linux@treblig.org> wrote:
>* Bradley Morgan (bradley.morgan@linux.dev) wrote:
>> On 23 December 2026 18:07:26 GMT, "Dr. David Alan Gilbert"
>> <linux@treblig.org> wrote:
>> >* Dr. David Alan Gilbert (linux@treblig.org) wrote:
>> >> Hi,
>> >>   I've not bisected this yet, but somewhere between
>> >>   7.3.10-300.fc45.x86_64
>> >> and
>> >>   Linus' 21st december c912c0c963de8cfd561de2f7711a06eb3a623f6c on
>head
>> >> I'm seeing a pair of odd regressions, AMD GPU _may_ be a common
>point:
>> >> 
>> >>   a) I get no audio output through HDMI
>> >>   b) I get a crash in lightdm-gtk-gre - it won't start, but I can
>> >> manually start an X session with X&xterm and then run a full session.
>> >
>> >I've bisected this to:
>> >2397c70f76451e3d6b8f85458229b8f93b1f5cb7 is the first 'bad' commit
>> >commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7 (HEAD)
>> >Author: Mickaël Salaün <mic@digikod.net> 
>> >Date:   Tue Nov 10 15:42:04 2026 +0100
>> >
>> >    userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0
>> >    Reviewed-by: Serge Hallyn <serge@hallyn.com>
>> >    Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
>> >    Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
>> 
>> Ah crap, that broke userspace!
>
>Don't worry, they're all asleep for xmas.
>
>> Here's something small I suggest to fix it, what do you guys reckon?
>
>Thanks for the patch, but it doesn't seem to be helping here.
>(Tested on the slightly newer current head of
>204d9a62039b78714199e4e77b03d07618af1f3e )

oh for god sake...

Right, let me turn into a proper debugger..

- have you tried on permissive selinux?

It's a repeated SIGABRT - which is kinda odd, also no avc, nor bwrap.

But the underlying sandbox error didn't get outputted, again, what a pain. 

It confirms the crash path, but not the actual mechanism if that makes
sense.

Unbelievable how this patch *BROKE* userspace, still, I'm shocked about
this
odd regression :(

>
>Dave
>
>> userns: only ask LSMs about CAP_SETFCAP the creator actually has
>> 
>> security_capable() in create_user_ns() runs for every creator,
>> including unprivileged ones with no CAP_SETFCAP to snapshot.
>> That turns a snapshot into a real capability check against
>> LSM policy for domains that never held the cap, e.g. a greeter
>> or audio service creating a sandbox namespace, and the denial
>> then poisons parent_could_setfcap for the uid_map write.
>> 
>> Short circuit on cap_raised() first. Creators without the cap
>> snapshot false exactly as before, no LSM check. Creators with
>> it still get the LSM denial Mickael wanted.
>> 
>> The broken commit introduced a regression in userspace, breaking
>> lightdm-gtk-gre / audio.
>> 
>> Reported-by: Dr. David Alan Gilbert <linux@treblig.org>
>> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for
>mapping uid 0")
>> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
>> ---
>>  kernel/user_namespace.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>> 
>> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
>> --- a/kernel/user_namespace.c
>> +++ b/kernel/user_namespace.c
>> @@ -128,13 +128,14 @@ int create_user_ns(struct cred *new)
>>  	if (ns)
>>  		goto fail_dec;
>>  
>>  	/*
>>  	 * verify_root_map() relies on this once the creator only has
>>  	 * capabilities in the new namespace. Let LSMs deny it, but do not
>>  	 * audit: the creator may never map uid 0.
>>  	 */
>> -	ns->parent_could_setfcap =
>> +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP) &&
>>  		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
>>  
>>  	ret = ns_common_init(ns);
>>  	if (ret)
>> 
>> >
>> >which seems weird, but there we are.
>> >
>> >I checked straight 7.4.0 works fine.
>> >So giving some other random information:
>> >
>> >  a) Fedora 45 x86-64
>> >  b) The core I'm seeing is in the lightdm-gtk-greeter - it's 100%
>reliable
>> >     crash
>> >  c) It's running X on a Radeon 550
>> >
>> >journal output:
>> >Dec 23 17:55:34 dalek systemd[1]: Started lightdm.service - Light
>Display
>> >Manager.
>> >Dec 23 17:55:34 dalek audit[1]: SERVICE_START pid=1 uid=0
>auid=4294967295
>> >ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=lightdm
>> >comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=?
>terminal=?
>> >res=success'
>> >Dec 23 17:55:35 dalek audit[2800]: CRED_ACQ pid=2800 uid=0
>auid=4294967295
>> >ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>> >msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
>> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
>> >Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
>> >session opened for user lightdm(uid=973) by (uid=0)
>> >Dec 23 17:55:35 dalek systemd-logind[1734]: New session 'c5' of user
>> >'lightdm' with class 'greeter' and type 'x11'.
>> >Dec 23 17:55:35 dalek systemd[1]: Started session-c5.scope - Session c5
>of
>> >User lightdm.
>> >Dec 23 17:55:35 dalek audit[2800]: USER_START pid=2800 uid=0
>> >auid=4294967295 ses=4294967295
>subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>> >msg='op=PAM:session_open grantors=pam_unix,pam_systemd acct="lightdm"
>> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
>> >Dec 23 17:55:35 dalek audit[2804]: ANOM_ABEND auid=4294967295 uid=973
>> >gid=971 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>> >pid=2804 comm="lightdm-gtk-gre" exe="/usr/bin/lightdm-gtk-greeter"
>sig=6
>> >res=1
>> >Dec 23 17:55:35 dalek systemd-coredump[2852]: Process 2804
>> >(lightdm-gtk-gre) of user 973 terminated abnormally with signal 6/ABRT,
>> >processing...
>> >Dec 23 17:55:35 dalek systemd-coredump[2853]: Process 2804
>> >(lightdm-gtk-gre) of user 973 dumped core.
>> >                                              Module
>liblightdm-gobject-1.so.0 from rpm lightdm-1.33.1-7.fc45.x86_64
>> >                                              Module
>lightdm-gtk-greeter from rpm lightdm-gtk-2.0.8-17.fc45.x86_64
>> >                                              #46 0x0000562c2a954bd8
>greeter_background_set_active_monitor (lightdm-gtk-greeter + 0x1abd8)
>> >                                              #47 0x0000562c2a956c0f
>greeter_background_connect (lightdm-gtk-greeter + 0x1cc0f)
>> >                                              #48 0x0000562c2a9506be
>main (lightdm-gtk-greeter + 0x166be)
>> >                                              #51 0x0000562c2a951925
>_start (lightdm-gtk-greeter + 0x17925)
>> >Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
>> >session closed for user lightdm
>> >Dec 23 17:55:35 dalek audit[2800]: USER_END pid=2800 uid=0
>auid=4294967295
>> >ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>> >msg='op=PAM:session_close grantors=pam_unix,pam_systemd acct="lightdm"
>> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
>> >Dec 23 17:55:35 dalek audit[2800]: CRED_DISP pid=2800 uid=0
>> >auid=4294967295 ses=4294967295
>subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
>> >msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
>> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
>> >
>> >Dave
>> >
>> >>   (Whether a is due to b I'm not sure).
>> >> 
>> >> 09:00.0 VGA compatible controller: Advanced Micro Devices, Inc.
>> >[AMD/ATI] Lexa PRO [Radeon 540/540X/550/550X / RX 540X/550/550X] (rev
>c7)
>> >> on Ryzen 9 3950X, Fedora 45.
>> >> 
>> >> (Note this machine has run upstream kernels plenty before).
>> >> I'm using Fedora45's .config as my starting point.
>> >> 
>> >> The lightdm crash ends in :
>> >> #5  0x00007fbe2a29aa32 in g_assertion_message_error
>> >>     (domain=0x7fbe2a6722b4 "Gtk", file=0x7fbe2a682a2f
>> >"../gtk/gtkiconhelper.c", line=495, func=0x7fbe2a6db410
>> ><__func__.4.lto_priv.88> "ensure_surface_for_gicon", expr=<optimized
>out>,
>> >error=0x562214a9b060, error_domain=0, error_code=0)
>> >>     at ../glib/gtestutils.c:3648
>> >> #6  0x00007fbe2aaa8f89 in ensure_surface_for_gicon
>> >(self=self@entry=0x562214c69740 [GtkIconHelper], style=0x562214c8f070
>> >[GtkCssStaticStyle], dir=dir@entry=GTK_TEXT_DIR_LTR,
>scale=scale@entry=1,
>> >gicon=gicon@entry=0x562214c8e9c0)
>> >>     at ../gtk/gtkiconhelper.c:495
>> >> #7  0x00007fbe2aaa9346 in gtk_icon_helper_load_surface
>> >(self=self@entry=0x562214c69740 [GtkIconHelper], scale=1) at
>> >../gtk/gtkiconhelper.c:567
>> >> 
>> >> For alsa differences on the working one I see:
>> >>
>>
>>---------------------------------------------------------------------------
>> >> Node 0x02 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>> >>   Converter: stream=0, channel=0
>> >>   Digital: Enabled
>> >>   Digital category: 0x0
>> >>   IEC Coding Type: 0x0
>> >> Node 0x03 [Pin Complex] wcaps 0x400381: Stereo Digital
>> >>   Pincap 0x00000094: OUT Detect HDMI
>> >>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
>> >>     Conn = Digital, Color = Unknown
>> >>     DefAssociation = 0xf, Sequence = 0x0
>> >>   Pin-ctls: 0x40: OUT
>> >>   Unsolicited: tag=00, enabled=0
>> >>   Connection: 1
>> >>      0x02
>> >> Node 0x04 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>> >>   Converter: stream=0, channel=0
>> >>   Digital: Enabled
>> >>   Digital category: 0x0
>> >>   IEC Coding Type: 0x0
>> >> Node 0x05 [Pin Complex] wcaps 0x400381: Stereo Digital
>> >>   Pincap 0x00000094: OUT Detect HDMI
>> >>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
>> >>     Conn = Digital, Color = Unknown
>> >>     DefAssociation = 0xf, Sequence = 0x0
>> >>   Pin-ctls: 0x40: OUT
>> >>   Unsolicited: tag=00, enabled=0
>> >>   Connection: 1
>> >>      0x04
>> >> Node 0x06 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>> >>   Device: name="HDMI 2", type="HDMI", device=8
>> >>   Converter: stream=1, channel=0
>> >>   Digital: Enabled GenLevel
>> >>   Digital category: 0x2
>> >> 
>> >>
>>
>>---------------------------------------------------------------------------
>> >> 
>> >> but the broken one has both 'Digital:' without the enabled.
>> >> Also on the broken one it's showing 'Subdevices: 1/1' on the monitor
>I
>> >feed
>> >> audio to, but 0/1 on the working kernel.
>> >> 
>> >> Shrug.
>> >> I'll bisect.
>> >> 
>> >> Dave
>> >> 
>> >> -- 
>> >>  -----Open up your eyes, open up your mind, open up your code -------
>  
>> >> / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy 
>\ 
>> >> \        dave @ treblig.org |                               | In Hex
>/
>> >>  \ _________________________|_____ http://www.treblig.org   |_______/
>> >
>> 
>> --- Thanks!
>

--- Thanks!
