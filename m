Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049249;
	b=tOiaFcFUGx8qN5vezQpuEzMV66dE/I8VUn8Kx0UfyqOpFXgvCUXos8pjE3ygqwlQsCUA
	 U9pktGO+StPTGekI7Xf4E4aMhkn1nxppIXzpwvZ/eC/C3kKPpWEDWU7Xj196936/CUGp+
	 42JkV7YU2tor/sdnGw9bqlU2ZPlscMhsZ9Ga7PvWhIz9iALlSV+jCqOFXRXTHpcLbtkis
	 bJgDbQ0l6aWCrs64XfdmYkK4k8IyAH6R34aZ3E8T/DU4A9sDd6r4N41NHxapvRUjzf9IF
	 B5O74OZCn1bQnLFDe5Bd5pbTptUq1Lh/VP5fDeMbK6CAeCujCUrwUSNEs9s3P6t1Ukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049249;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Chocolate:X-Operating-System:
	 X-Uptime:User-Agent;
	bh=s18ENlgjs5ETV7WYV4JvI7tOyPN4HMYOOshUDNN0sHg=;
	b=jJU9ZdqL3xlUDk1i5MaY14EPl3KrtjugAV6lP1XmXF1J9fNc4NjFKTXM8vswXFnngJAc
	 /R8N/5R8985RlnVjoQNos//IdVimWw+kHrF3u3/DHqYJ/bk5U2UI9qdcovbENj3yycCtz
	 dcwiYKWRQNeVhL2mrx7X9xxHcD+CIXiiQbBMj5u9g4XcWPh2Hfo+hR3b67MeC4bLnpO/O
	 TW7Vb8Mv+VCSIdmCP1vx/XfO+bDbecaB62YaKavk6Tn6OwijD7XbFGo0YONJP71aoZfVY
	 tD2e/K5PGdhuDIiKhF/9umEYX+vXLXPrwpK+dxJVFRdNUVRYZpuAwd1rSAv/vsiY9Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=fDgwftJo;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1927F606A31A
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 18:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1927F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=fDgwftJo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=s18ENlgjs5ETV7WYV4JvI7tOyPN4HMYOOshUDNN0sHg=; b=fDgwftJocV0XZxG6
	WIC0fyX2Dx01niAp26dBbNZBjB4tS4XKoGyy1jgrkJNAoJy3v98nYRpxuqYH8oRL19NPUtPQcuky2
	gWcJTxnBDCT6nQLP1de9L0PiDrNN/NBFBLmThaHgS4frrGbvnZ2ZUKgjlAsYeBAHueAnkAEJ5Nocy
	+rFLzO61pXwJHx19NazlflUfp98VG1VfTmxXbk1StekVIehJf0WCDthS417DwDJC1xvkoFV1R1Kn7
	tC4hjXYGs9DDBDeigbmZnKOHRVxCYkCFPYIOvUyVE/qw7J0pkCcxqcotB0sLreS3hmAHxgHFDWRgp
	8cwQDP5GQ7NxhbruJA==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xgQkI-00000002e7v-0eif;
	Wed, 23 Dec 2026 18:07:26 +0000
Date: Wed, 23 Dec 2026 18:07:26 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: brauner@kernel.org, regressions@lists.linux.dev,
	regressions@leemhuis.info
Cc: harry.wentland@amd.com, bradley.morgan@linux.dev, serge@hallyn.com
Subject: Re: Regression with audio and lightdm-gtk-gre crash in head
Message-ID: <aywN3ttpmRyzMPrU@gallifrey>
References: <ayr3aPtaYJyujvp4@gallifrey>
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
In-Reply-To: <ayr3aPtaYJyujvp4@gallifrey>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 17:59:47 up 7 days,  1:44,  2 users,  load average: 0.11, 0.03, 0.01
User-Agent: Mutt/2.2.13 (2024-03-09)

* Dr. David Alan Gilbert (linux@treblig.org) wrote:
> Hi,
>   I've not bisected this yet, but somewhere between
>   7.3.10-300.fc45.x86_64
> and
>   Linus' 21st december c912c0c963de8cfd561de2f7711a06eb3a623f6c on head
> I'm seeing a pair of odd regressions, AMD GPU _may_ be a common point:
> 
>   a) I get no audio output through HDMI
>   b) I get a crash in lightdm-gtk-gre - it won't start, but I can
> manually start an X session with X&xterm and then run a full session.

I've bisected this to:
2397c70f76451e3d6b8f85458229b8f93b1f5cb7 is the first 'bad' commit
commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7 (HEAD)
Author: Mickaël Salaün <mic@digikod.net> 
Date:   Tue Nov 10 15:42:04 2026 +0100

    userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0
    Reviewed-by: Serge Hallyn <serge@hallyn.com>
    Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
    Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

which seems weird, but there we are.

I checked straight 7.4.0 works fine.
So giving some other random information:

  a) Fedora 45 x86-64
  b) The core I'm seeing is in the lightdm-gtk-greeter - it's 100% reliable
     crash
  c) It's running X on a Radeon 550

journal output:
Dec 23 17:55:34 dalek systemd[1]: Started lightdm.service - Light Display Manager.
Dec 23 17:55:34 dalek audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=lightdm comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Dec 23 17:55:35 dalek audit[2800]: CRED_ACQ pid=2800 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023 msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm" exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session): session opened for user lightdm(uid=973) by (uid=0)
Dec 23 17:55:35 dalek systemd-logind[1734]: New session 'c5' of user 'lightdm' with class 'greeter' and type 'x11'.
Dec 23 17:55:35 dalek systemd[1]: Started session-c5.scope - Session c5 of User lightdm.
Dec 23 17:55:35 dalek audit[2800]: USER_START pid=2800 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023 msg='op=PAM:session_open grantors=pam_unix,pam_systemd acct="lightdm" exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
Dec 23 17:55:35 dalek audit[2804]: ANOM_ABEND auid=4294967295 uid=973 gid=971 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023 pid=2804 comm="lightdm-gtk-gre" exe="/usr/bin/lightdm-gtk-greeter" sig=6 res=1
Dec 23 17:55:35 dalek systemd-coredump[2852]: Process 2804 (lightdm-gtk-gre) of user 973 terminated abnormally with signal 6/ABRT, processing...
Dec 23 17:55:35 dalek systemd-coredump[2853]: Process 2804 (lightdm-gtk-gre) of user 973 dumped core.
                                              Module liblightdm-gobject-1.so.0 from rpm lightdm-1.33.1-7.fc45.x86_64
                                              Module lightdm-gtk-greeter from rpm lightdm-gtk-2.0.8-17.fc45.x86_64
                                              #46 0x0000562c2a954bd8 greeter_background_set_active_monitor (lightdm-gtk-greeter + 0x1abd8)
                                              #47 0x0000562c2a956c0f greeter_background_connect (lightdm-gtk-greeter + 0x1cc0f)
                                              #48 0x0000562c2a9506be main (lightdm-gtk-greeter + 0x166be)
                                              #51 0x0000562c2a951925 _start (lightdm-gtk-greeter + 0x17925)
Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session): session closed for user lightdm
Dec 23 17:55:35 dalek audit[2800]: USER_END pid=2800 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023 msg='op=PAM:session_close grantors=pam_unix,pam_systemd acct="lightdm" exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
Dec 23 17:55:35 dalek audit[2800]: CRED_DISP pid=2800 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023 msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm" exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'

Dave

>   (Whether a is due to b I'm not sure).
> 
> 09:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Lexa PRO [Radeon 540/540X/550/550X / RX 540X/550/550X] (rev c7)
> on Ryzen 9 3950X, Fedora 45.
> 
> (Note this machine has run upstream kernels plenty before).
> I'm using Fedora45's .config as my starting point.
> 
> The lightdm crash ends in :
> #5  0x00007fbe2a29aa32 in g_assertion_message_error
>     (domain=0x7fbe2a6722b4 "Gtk", file=0x7fbe2a682a2f "../gtk/gtkiconhelper.c", line=495, func=0x7fbe2a6db410 <__func__.4.lto_priv.88> "ensure_surface_for_gicon", expr=<optimized out>, error=0x562214a9b060, error_domain=0, error_code=0)
>     at ../glib/gtestutils.c:3648
> #6  0x00007fbe2aaa8f89 in ensure_surface_for_gicon (self=self@entry=0x562214c69740 [GtkIconHelper], style=0x562214c8f070 [GtkCssStaticStyle], dir=dir@entry=GTK_TEXT_DIR_LTR, scale=scale@entry=1, gicon=gicon@entry=0x562214c8e9c0)
>     at ../gtk/gtkiconhelper.c:495
> #7  0x00007fbe2aaa9346 in gtk_icon_helper_load_surface (self=self@entry=0x562214c69740 [GtkIconHelper], scale=1) at ../gtk/gtkiconhelper.c:567
> 
> For alsa differences on the working one I see:
> ---------------------------------------------------------------------------
> Node 0x02 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>   Converter: stream=0, channel=0
>   Digital: Enabled
>   Digital category: 0x0
>   IEC Coding Type: 0x0
> Node 0x03 [Pin Complex] wcaps 0x400381: Stereo Digital
>   Pincap 0x00000094: OUT Detect HDMI
>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
>     Conn = Digital, Color = Unknown
>     DefAssociation = 0xf, Sequence = 0x0
>   Pin-ctls: 0x40: OUT
>   Unsolicited: tag=00, enabled=0
>   Connection: 1
>      0x02
> Node 0x04 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>   Converter: stream=0, channel=0
>   Digital: Enabled
>   Digital category: 0x0
>   IEC Coding Type: 0x0
> Node 0x05 [Pin Complex] wcaps 0x400381: Stereo Digital
>   Pincap 0x00000094: OUT Detect HDMI
>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
>     Conn = Digital, Color = Unknown
>     DefAssociation = 0xf, Sequence = 0x0
>   Pin-ctls: 0x40: OUT
>   Unsolicited: tag=00, enabled=0
>   Connection: 1
>      0x04
> Node 0x06 [Audio Output] wcaps 0x221: Stereo Digital Stripe
>   Device: name="HDMI 2", type="HDMI", device=8
>   Converter: stream=1, channel=0
>   Digital: Enabled GenLevel
>   Digital category: 0x2
> 
> ---------------------------------------------------------------------------
> 
> but the broken one has both 'Digital:' without the enabled.
> Also on the broken one it's showing 'Subdevices: 1/1' on the monitor I feed
> audio to, but 0/1 on the working kernel.
> 
> Shrug.
> I'll bisect.
> 
> Dave
> 
> -- 
>  -----Open up your eyes, open up your mind, open up your code -------   
> / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
> \        dave @ treblig.org |                               | In Hex /
>  \ _________________________|_____ http://www.treblig.org   |_______/
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
