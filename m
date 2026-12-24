Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132198;
	b=wiBWc8RYZVdbBNXusqTo59of+BASl2bXPpMyQ8nUJD4+OKHoi7MGrU+OkcEFWU8GoANA
	 2yXIl5XvP3DemXCs2J6Vv8muqNqL3U1/O0PKiQT8CL3HgoWVOr4jHhnDKeSIDYPEpThHr
	 p993C3c4RPGy5j7gKIzRLtEbZ0vRus2dUU37uUkLhk5jPSt5F6qwQwxXcOYjLp9bh+/PA
	 XfhrXlluHqu7HkpMWR3JxemsG7tAPDi82i1l2PCrJgcCdtcNK2WvAiMf+e6d7bPFY3WLY
	 Y0auSOm+fQWJ8obrQ/CeLOCzWZB3IY+iK8r039H+VycPzXN2ls3XE+G2yGUYTj2w/nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132198;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Chocolate:X-Operating-System:
	 X-Uptime:User-Agent;
	bh=PDU6mk75whTMX+zw12a34N6FGGA3zqcXM4PIz3W5QiA=;
	b=nboJyI+WPlJTrXFi1aJCWx5tuRm6uQN/hr39bcMqVbVZIwoAySTbAavFbhkMXtSLqzz6
	 rcQtU03hf9VQRa2HSJHfKdm+qZ1APie56jlaMmK+UrRg1BKA8DECBrEmv7szAxqhE95+F
	 BG9Q+gF8+DSmlXM5bkPzqIRb4+mMSRM7ZfE9ALqJHUINb0PYB+1K48ixXO53e5HLDuyFx
	 AMMUhc3nJiiArjiGb0dPs09FdAVYWT8GLLD8Fr2FxulaOoHkPpPpSZ3EMYpddlEzXrly3
	 xd/pdXEKqZsuliGf3vzjmQfhI4s/QBR0Jd1ACFffGWZQxa7OGHECifRV3T1yEoxiULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=QZIf+epw;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645B9606A31A
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 17:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=QZIf+epw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=PDU6mk75whTMX+zw12a34N6FGGA3zqcXM4PIz3W5QiA=; b=QZIf+epwEbouYc0E
	+Lcvd+PvvOyulHTc0iD3cq4gcLOlHmrqoyF/liFa4LehcD0cgSdEdvUIDTazNGprV5OnaH5x2S2TK
	HZScEz5r+7EC7y78WlF1TnV5pWtrcZt3xiGpsrHO6CYqFZ5rwIrBDyBgq3FgQaLTvA/c9gI1U8oLU
	bXmOYlwhiy6JkmdwB4jCRh+aKtGpVVKgiy+4IBSqtIf3O3H9jWjSkeW8aeBNO9ZtPaTEUKeIOGeez
	bAxP44BH8+ufXMaBZmPuUwm/+lXrVCzRPexIRHQQgY9NJsuFfT9thekPHJetPSHP+TWVEnm3Ss65l
	vA3dZM8XjiROOTGlwg==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xgmKA-00000002tEg-30er;
	Thu, 24 Dec 2026 17:09:54 +0000
Date: Thu, 24 Dec 2026 17:09:54 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, adamwill@fedoraproject.org,
	brauner@kernel.org, regressions@lists.linux.dev,
	regressions@leemhuis.info, harry.wentland@amd.com
Subject: Re: Regression with audio and lightdm-gtk-gre crash in head
Message-ID: <ay1R4jTXj-hJF0sN@gallifrey>
References: <ayr3aPtaYJyujvp4@gallifrey>
 <aywN3ttpmRyzMPrU@gallifrey>
 <90987AF7-30C7-4912-826B-065843F31A07@linux.dev>
 <ayxFJw4ZiMX8DvT-@gallifrey>
 <2304651C-C8D3-4888-ADE3-DD3A5B9DC2A1@linux.dev>
 <ay0up2C_-fErCFXs@gallifrey>
 <ay0xdzaJuasxnnW3@hallyn.com>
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
In-Reply-To: <ay0xdzaJuasxnnW3@hallyn.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 17:09:24 up 8 days, 54 min,  3 users,  load average: 0.00, 0.00,
 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* Serge E. Hallyn (serge@hallyn.com) wrote:
> On Thu, Dec 24, 2026 at 02:39:35PM +0000, Dr. David Alan Gilbert wrote:
> > * Bradley Morgan (bradley.morgan@linux.dev) wrote:
> > > On 23 December 2026 22:03:19 GMT, "Dr. David Alan Gilbert"
> > > <linux@treblig.org> wrote:
> > > >* Bradley Morgan (bradley.morgan@linux.dev) wrote:
> > > >> On 23 December 2026 18:07:26 GMT, "Dr. David Alan Gilbert"
> > > >> <linux@treblig.org> wrote:
> > > >> >* Dr. David Alan Gilbert (linux@treblig.org) wrote:
> > > >> >> Hi,
> > > >> >>   I've not bisected this yet, but somewhere between
> > > >> >>   7.3.10-300.fc45.x86_64
> > > >> >> and
> > > >> >>   Linus' 21st december c912c0c963de8cfd561de2f7711a06eb3a623f6c on
> > > >head
> > > >> >> I'm seeing a pair of odd regressions, AMD GPU _may_ be a common
> > > >point:
> > > >> >> 
> > > >> >>   a) I get no audio output through HDMI
> > > >> >>   b) I get a crash in lightdm-gtk-gre - it won't start, but I can
> > > >> >> manually start an X session with X&xterm and then run a full session.
> > > >> >
> > > >> >I've bisected this to:
> > > >> >2397c70f76451e3d6b8f85458229b8f93b1f5cb7 is the first 'bad' commit
> > > >> >commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7 (HEAD)
> > > >> >Author: Mickaël Salaün <mic@digikod.net> 
> > > >> >Date:   Tue Nov 10 15:42:04 2026 +0100
> > > >> >
> > > >> >    userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0
> > > >> >    Reviewed-by: Serge Hallyn <serge@hallyn.com>
> > > >> >    Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
> > > >> >    Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> > > >> 
> > > >> Ah crap, that broke userspace!
> > > >
> > > >Don't worry, they're all asleep for xmas.
> > > >
> > > >> Here's something small I suggest to fix it, what do you guys reckon?
> > > >
> > > >Thanks for the patch, but it doesn't seem to be helping here.
> > > >(Tested on the slightly newer current head of
> > > >204d9a62039b78714199e4e77b03d07618af1f3e )
> > > 
> > > oh for god sake...
> > > 
> > > Right, let me turn into a proper debugger..
> > > 
> > > - have you tried on permissive selinux?
> > 
> > OK, that seems to work.
> 
> Oh, interesting.  So the patch was intended for landlock to be able to
> restrict things, but it sounds like instead it's now selinux.  So the
> selinux policy may need to add a permission.
> 
> Can you tell from the syslog which capability was denied?  CAP_SYS_RAWIO?

I don't see any mention of it.

Dave

> > > It's a repeated SIGABRT - which is kinda odd, also no avc, nor bwrap.
> > > 
> > > But the underlying sandbox error didn't get outputted, again, what a pain. 
> > 
> > Yeh Adam suggested it was from Glycin (gtk's sandboxed image loader); it's painfully
> > silent when unhappy.
> > 
> > > It confirms the crash path, but not the actual mechanism if that makes
> > > sense.
> > 
> > So I think this is where I do the setenforce to permissive:
> > Dec 24 14:18:58 dalek audit: MAC_STATUS enforcing=0 old_enforcing=1 auid=1000 ses=2 enabled=1 old-enabled=1 lsm=selinux res=1
> > 
> > now it's a bit tricky to figure out which messages are relevant but there's nothing obviously related to me,
> > I think most of this spew is normal for startup; I've put what I think are the bits from after that audit line
> > above to where it mentions my user, 'dg' - which measn I must have typed it into the login box; see spew below.
> > 
> > > Unbelievable how this patch *BROKE* userspace, still, I'm shocked about
> > > this
> > > odd regression :(
> > 
> > It's always possible it's something vaguely in the area and not directly related
> > to the patch; but the fact that it's:
> >   a) Fixed by turning SE to permissive
> >   b) Probably related to Glycin sandboxing
> >   c) In lightdm which I think is running GUI as root.
> > 
> > all kind of smells related doesn't it?
> > 
> > Since Adam says it tripped in their CI, perhaps a Fedora VM could trigger it for you?
> > There's a https://fedoraproject.org/spins/xfce/download/ xfce spin.
> > 
> > Thanks,
> > 
> > Dave
> > 
> > 
> > Dec 24 14:19:12 dalek chronyd[1642]: Selected source 2a00:da00:f475:b00:0:1111:: (2.fedora.pool.ntp.org)
> > Dec 24 14:19:12 dalek chronyd[1642]: System clock TAI offset set to 37 seconds
> > Dec 24 14:19:14 dalek chronyd[1642]: Selected source 2001:8b0:113:7caa::ab (2.fedora.pool.ntp.org)
> > Dec 24 14:19:20 dalek audit[1639]: USER_MAC_STATUS pid=1639 uid=81 auid=4294967295 ses=4294967295 subj=system_u:system_r:system_dbusd_t:s0-s0:c0.c1023 msg='avc:  op=setenforce lsm=selinux enforcing=0 res=1 exe="/usr/bin/dbus-broker" hostname=? addr=? terminal=? res=success'
> > Dec 24 14:19:20 dalek systemd[1]: systemd-hostnamed.service: Deactivated successfully.
> > Dec 24 14:19:20 dalek audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=systemd-hostnamed comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
> > Dec 24 14:19:20 dalek audit: BPF prog-id=79 op=UNLOAD
> > Dec 24 14:19:41 dalek systemd[1]: Starting lightdm.service - Light Display Manager...
> > Dec 24 14:19:41 dalek systemd[1]: Started lightdm.service - Light Display Manager.
> > Dec 24 14:19:41 dalek audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=lightdm comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
> > Dec 24 14:19:41 dalek systemd[2854]: Reached target sound.target - Sound Card.
> > Dec 24 14:19:41 dalek uresourced[2216]: Setting resources on user-1000.slice (MemoryMin: 0, MemoryLow: 0, CPUWeight: 100, IOWeight: 100)
> > Dec 24 14:19:41 dalek uresourced[2216]: Setting resources on user@1000.service (MemoryMin: 0, MemoryLow: 0, CPUWeight: 100, IOWeight: 100)
> > Dec 24 14:19:41 dalek uresourced[2216]: Setting resources on user.slice (MemoryMin: 0, MemoryLow: 0, CPUWeight: -, IOWeight: -)
> > Dec 24 14:19:41 dalek (udev-worker)[3047]: sr0: Process '/usr/sbin/pktsetup -i -d 11:0' failed with exit code 1.
> > Dec 24 14:19:42 dalek accounts-daemon[1657]: Unable to open /etc/tcb: No such file or directory
> > Dec 24 14:19:42 dalek audit[3091]: CRED_ACQ pid=3091 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023 msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm" exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > Dec 24 14:19:42 dalek lightdm[3091]: pam_unix(lightdm-greeter:session): session opened for user lightdm(uid=973) by (uid=0)
> > Dec 24 14:19:42 dalek systemd-logind[1668]: New session 'c6' of user 'lightdm' with class 'greeter' and type 'x11'.
> > Dec 24 14:19:42 dalek systemd[1]: Created slice user-973.slice - User Slice of UID 973.
> > Dec 24 14:19:42 dalek systemd[1]: Starting user-runtime-dir@973.service - User Runtime Directory /run/user/973...
> > Dec 24 14:19:42 dalek systemd[1]: Finished user-runtime-dir@973.service - User Runtime Directory /run/user/973.
> > Dec 24 14:19:42 dalek audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=user-runtime-dir@973 comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
> > Dec 24 14:19:42 dalek systemd[1]: Starting user@973.service - User Manager for UID 973...
> > Dec 24 14:19:42 dalek audit[3098]: USER_ACCT pid=3098 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:init_t:s0 msg='op=PAM:accounting grantors=pam_unix acct="lightdm" exe="/usr/lib/systemd/systemd-executor" hostname=? addr=? terminal=? res=success'
> > Dec 24 14:19:42 dalek audit[3098]: CRED_ACQ pid=3098 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:init_t:s0 msg='op=PAM:setcred grantors=? acct="lightdm" exe="/usr/lib/systemd/systemd-executor" hostname=? addr=? terminal=? res=failed'
> > Dec 24 14:19:42 dalek audit[3098]: USER_ROLE_CHANGE pid=3098 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:init_t:s0 msg='op=pam_selinux default-context=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 selected-context=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 exe="/usr/lib/systemd/systemd-executor" hostname=? addr=? terminal=? res=success'
> > Dec 24 14:19:42 dalek systemd-logind[1668]: New session '4' of user 'lightdm' with class 'manager-early' and type 'unspecified'.
> > Dec 24 14:19:42 dalek (systemd)[3098]: pam_unix(systemd-user:session): session opened for user lightdm(uid=973) by lightdm(uid=0)
> > Dec 24 14:19:42 dalek audit[3098]: USER_START pid=3098 uid=0 auid=973 ses=4 subj=system_u:system_r:init_t:s0 msg='op=PAM:session_open grantors=pam_selinux,pam_selinux,pam_loginuid,pam_keyinit,pam_namespace,pam_systemd_home,pam_umask,pam_keyinit,pam_limits,pam_systemd,pam_unix acct="lightdm" exe="/usr/lib/systemd/systemd-executor" hostname=? addr=? terminal=? res=success'
> > Dec 24 14:19:42 dalek uresourced[2216]: Setting resources on user.slice (MemoryMin: 262144000, MemoryLow: 0, CPUWeight: -, IOWeight: -)
> > Dec 24 14:19:42 dalek uresourced[2216]: Setting resources on user-973.slice (MemoryMin: 262144000, MemoryLow: 0, CPUWeight: 500, IOWeight: 500)
> > Dec 24 14:19:42 dalek uresourced[2216]: Setting resources on user@973.service (MemoryMin: 0, MemoryLow: 0, CPUWeight: 100, IOWeight: 100)
> > Dec 24 14:19:42 dalek (udev-worker)[3067]: sr0: Process '/usr/sbin/pktsetup -i -d 11:0' failed with exit code 1.
> > Dec 24 14:19:42 dalek systemd[3098]: Queued start job for default target default.target.
> > Dec 24 14:19:42 dalek systemd[3098]: Created slice app.slice - User Application Slice.
> > Dec 24 14:19:42 dalek systemd[3098]: grub-boot-success.timer - Mark boot as successful after the user session has run 2 minutes skipped, unmet condition check ConditionUser=!@system
> > Dec 24 14:19:42 dalek systemd[3098]: Started systemd-tmpfiles-clean.timer - Daily Cleanup of User's Temporary Directories.
> > Dec 24 14:19:42 dalek systemd[3098]: Reached target paths.target - Paths.
> > Dec 24 14:19:42 dalek systemd[3098]: Reached target timers.target - Timers.
> > Dec 24 14:19:42 dalek systemd[3098]: Starting dbus.socket - D-Bus User Message Bus Socket...
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on pipewire-pulse.socket - PipeWire PulseAudio.
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on pipewire.socket - PipeWire Multimedia System Sockets.
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on systemd-ask-password.socket - Query the User Interactively for a Password.
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on systemd-importd.socket - Disk Image Download Service Socket.
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on systemd-journalctl.socket - Journal Log Access Socket.
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on systemd-machined.socket - Virtual Machine and Container Registration Service Socket.
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on systemd-storage-fs.socket - Simple File System Backed Storage Provider.
> > Dec 24 14:19:42 dalek systemd[3098]: Starting systemd-tmpfiles-setup.service - Create User Files and Directories...
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on dbus.socket - D-Bus User Message Bus Socket.
> > Dec 24 14:19:42 dalek systemd[3098]: Reached target sockets.target - Sockets.
> > Dec 24 14:19:42 dalek systemd[3098]: Finished systemd-tmpfiles-setup.service - Create User Files and Directories.
> > Dec 24 14:19:42 dalek systemd[3098]: Reached target basic.target - Basic System.
> > Dec 24 14:19:42 dalek systemd[3098]: Starting unity-gtk-module.service - Unity GTK Module Environment variables...
> > Dec 24 14:19:42 dalek systemd[1]: Started user@973.service - User Manager for UID 973.
> > Dec 24 14:19:42 dalek audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=user@973 comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
> > Dec 24 14:19:42 dalek systemd[1]: Started session-c6.scope - Session c6 of User lightdm.
> > Dec 24 14:19:42 dalek audit[3091]: USER_START pid=3091 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023 msg='op=PAM:session_open grantors=pam_unix,pam_systemd acct="lightdm" exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > Dec 24 14:19:42 dalek systemd[3098]: Created slice session.slice - User Core Session Slice.
> > Dec 24 14:19:42 dalek systemd[3098]: Starting dbus-broker.service - D-Bus User Message Bus...
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Service file '/usr/share//dbus-1/services/org.kde.dolphin.FileManager1.service' is not named after the D-Bus name 'org.freedesktop.FileManager1'.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Service file '/usr/share//dbus-1/services/org.kde.plasma.Notifications.service' is not named after the D-Bus name 'org.freedesktop.Notifications'.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Service file '/usr/share//dbus-1/services/org.xfce.Thunar.FileManager1.service' is not named after the D-Bus name 'org.freedesktop.FileManager1'.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Ignoring duplicate name 'org.freedesktop.FileManager1' in service file '/usr/share//dbus-1/services/org.xfce.Thunar.FileManager1.service'
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Service file '/usr/share//dbus-1/services/org.xfce.Tumbler.Cache1.service' is not named after the D-Bus name 'org.freedesktop.thumbnails.Cache1'.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Service file '/usr/share//dbus-1/services/org.xfce.Tumbler.Manager1.service' is not named after the D-Bus name 'org.freedesktop.thumbnails.Manager1'.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Service file '/usr/share//dbus-1/services/org.xfce.Tumbler.Thumbnailer1.service' is not named after the D-Bus name 'org.freedesktop.thumbnails.Thumbnailer1'.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Service file '/usr/share//dbus-1/services/org.xfce.xfce4-notifyd.Notifications.service' is not named after the D-Bus name 'org.freedesktop.Notifications'.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Ignoring duplicate name 'org.freedesktop.Notifications' in service file '/usr/share//dbus-1/services/org.xfce.xfce4-notifyd.Notifications.service'
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Service file '/usr/share//dbus-1/services/org.xfce.xfce4-notifyd.Notifyd.service' is not named after the D-Bus name 'org.xfce.Notifyd'.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Policy to allow eavesdropping in /usr/share/dbus-1/session.conf +31: Eavesdropping is deprecated and ignored
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Policy to allow eavesdropping in /usr/share/dbus-1/session.conf +33: Eavesdropping is deprecated and ignored
> > Dec 24 14:19:42 dalek systemd[3098]: Started dbus-broker.service - D-Bus User Message Bus.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3125]: Ready
> > Dec 24 14:19:42 dalek systemd[3098]: Finished unity-gtk-module.service - Unity GTK Module Environment variables.
> > Dec 24 14:19:42 dalek systemd[3098]: Reached target default.target - Main User Target.
> > Dec 24 14:19:42 dalek systemd[3098]: Startup finished in 204ms.
> > Dec 24 14:19:42 dalek systemd[3098]: Starting at-spi-dbus-bus.service - Accessibility services bus...
> > Dec 24 14:19:42 dalek systemd[3098]: Starting gcr-ssh-agent.socket - GCR ssh-agent wrapper...
> > Dec 24 14:19:42 dalek systemd[3098]: Listening on gcr-ssh-agent.socket - GCR ssh-agent wrapper.
> > Dec 24 14:19:42 dalek systemd[3098]: Starting gvfs-daemon.service - Virtual filesystem service...
> > Dec 24 14:19:42 dalek systemd[3098]: Started gvfs-daemon.service - Virtual filesystem service.
> > Dec 24 14:19:42 dalek systemd[3098]: Started at-spi-dbus-bus.service - Accessibility services bus.
> > Dec 24 14:19:42 dalek dbus-broker-launch[3149]: Ready
> > Dec 24 14:19:42 dalek accounts-daemon[1657]: Unable to open /etc/tcb: No such file or directory
> > Dec 24 14:19:43 dalek systemd[3098]: Starting gvfs-metadata.service - Virtual filesystem metadata service...
> > Dec 24 14:19:43 dalek systemd[3098]: Started gvfs-metadata.service - Virtual filesystem metadata service.
> > Dec 24 14:19:43 dalek systemd[3098]: Started dbus-:1.6-org.a11y.atspi.Registry@0.service.
> > Dec 24 14:19:43 dalek at-spi2-registryd[3530]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
> > Dec 24 14:19:47 dalek lightdm[3529]: gkr-pam: unable to locate daemon control file
> > Dec 24 14:19:47 dalek audit[3529]: USER_AUTH pid=3529 uid=0 auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023 msg='op=PAM:authentication grantors=pam_usertype,pam_localuser,pam_unix,pam_gnome_keyring acct="dg" exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > Dec 24 14:19:47 dalek lightdm[3529]: gkr-pam: stashed password to try later in open session
> > 
> > > >
> > > >Dave
> > > >
> > > >> userns: only ask LSMs about CAP_SETFCAP the creator actually has
> > > >> 
> > > >> security_capable() in create_user_ns() runs for every creator,
> > > >> including unprivileged ones with no CAP_SETFCAP to snapshot.
> > > >> That turns a snapshot into a real capability check against
> > > >> LSM policy for domains that never held the cap, e.g. a greeter
> > > >> or audio service creating a sandbox namespace, and the denial
> > > >> then poisons parent_could_setfcap for the uid_map write.
> > > >> 
> > > >> Short circuit on cap_raised() first. Creators without the cap
> > > >> snapshot false exactly as before, no LSM check. Creators with
> > > >> it still get the LSM denial Mickael wanted.
> > > >> 
> > > >> The broken commit introduced a regression in userspace, breaking
> > > >> lightdm-gtk-gre / audio.
> > > >> 
> > > >> Reported-by: Dr. David Alan Gilbert <linux@treblig.org>
> > > >> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for
> > > >mapping uid 0")
> > > >> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> > > >> ---
> > > >>  kernel/user_namespace.c | 3 ++-
> > > >>  1 file changed, 2 insertions(+), 1 deletion(-)
> > > >> 
> > > >> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> > > >> --- a/kernel/user_namespace.c
> > > >> +++ b/kernel/user_namespace.c
> > > >> @@ -128,13 +128,14 @@ int create_user_ns(struct cred *new)
> > > >>  	if (ns)
> > > >>  		goto fail_dec;
> > > >>  
> > > >>  	/*
> > > >>  	 * verify_root_map() relies on this once the creator only has
> > > >>  	 * capabilities in the new namespace. Let LSMs deny it, but do not
> > > >>  	 * audit: the creator may never map uid 0.
> > > >>  	 */
> > > >> -	ns->parent_could_setfcap =
> > > >> +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP) &&
> > > >>  		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
> > > >>  
> > > >>  	ret = ns_common_init(ns);
> > > >>  	if (ret)
> > > >> 
> > > >> >
> > > >> >which seems weird, but there we are.
> > > >> >
> > > >> >I checked straight 7.4.0 works fine.
> > > >> >So giving some other random information:
> > > >> >
> > > >> >  a) Fedora 45 x86-64
> > > >> >  b) The core I'm seeing is in the lightdm-gtk-greeter - it's 100%
> > > >reliable
> > > >> >     crash
> > > >> >  c) It's running X on a Radeon 550
> > > >> >
> > > >> >journal output:
> > > >> >Dec 23 17:55:34 dalek systemd[1]: Started lightdm.service - Light
> > > >Display
> > > >> >Manager.
> > > >> >Dec 23 17:55:34 dalek audit[1]: SERVICE_START pid=1 uid=0
> > > >auid=4294967295
> > > >> >ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=lightdm
> > > >> >comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=?
> > > >terminal=?
> > > >> >res=success'
> > > >> >Dec 23 17:55:35 dalek audit[2800]: CRED_ACQ pid=2800 uid=0
> > > >auid=4294967295
> > > >> >ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >> >msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
> > > >> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > > >> >Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
> > > >> >session opened for user lightdm(uid=973) by (uid=0)
> > > >> >Dec 23 17:55:35 dalek systemd-logind[1734]: New session 'c5' of user
> > > >> >'lightdm' with class 'greeter' and type 'x11'.
> > > >> >Dec 23 17:55:35 dalek systemd[1]: Started session-c5.scope - Session c5
> > > >of
> > > >> >User lightdm.
> > > >> >Dec 23 17:55:35 dalek audit[2800]: USER_START pid=2800 uid=0
> > > >> >auid=4294967295 ses=4294967295
> > > >subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >> >msg='op=PAM:session_open grantors=pam_unix,pam_systemd acct="lightdm"
> > > >> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > > >> >Dec 23 17:55:35 dalek audit[2804]: ANOM_ABEND auid=4294967295 uid=973
> > > >> >gid=971 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >> >pid=2804 comm="lightdm-gtk-gre" exe="/usr/bin/lightdm-gtk-greeter"
> > > >sig=6
> > > >> >res=1
> > > >> >Dec 23 17:55:35 dalek systemd-coredump[2852]: Process 2804
> > > >> >(lightdm-gtk-gre) of user 973 terminated abnormally with signal 6/ABRT,
> > > >> >processing...
> > > >> >Dec 23 17:55:35 dalek systemd-coredump[2853]: Process 2804
> > > >> >(lightdm-gtk-gre) of user 973 dumped core.
> > > >> >                                              Module
> > > >liblightdm-gobject-1.so.0 from rpm lightdm-1.33.1-7.fc45.x86_64
> > > >> >                                              Module
> > > >lightdm-gtk-greeter from rpm lightdm-gtk-2.0.8-17.fc45.x86_64
> > > >> >                                              #46 0x0000562c2a954bd8
> > > >greeter_background_set_active_monitor (lightdm-gtk-greeter + 0x1abd8)
> > > >> >                                              #47 0x0000562c2a956c0f
> > > >greeter_background_connect (lightdm-gtk-greeter + 0x1cc0f)
> > > >> >                                              #48 0x0000562c2a9506be
> > > >main (lightdm-gtk-greeter + 0x166be)
> > > >> >                                              #51 0x0000562c2a951925
> > > >_start (lightdm-gtk-greeter + 0x17925)
> > > >> >Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
> > > >> >session closed for user lightdm
> > > >> >Dec 23 17:55:35 dalek audit[2800]: USER_END pid=2800 uid=0
> > > >auid=4294967295
> > > >> >ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >> >msg='op=PAM:session_close grantors=pam_unix,pam_systemd acct="lightdm"
> > > >> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > > >> >Dec 23 17:55:35 dalek audit[2800]: CRED_DISP pid=2800 uid=0
> > > >> >auid=4294967295 ses=4294967295
> > > >subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >> >msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
> > > >> >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > > >> >
> > > >> >Dave
> > > >> >
> > > >> >>   (Whether a is due to b I'm not sure).
> > > >> >> 
> > > >> >> 09:00.0 VGA compatible controller: Advanced Micro Devices, Inc.
> > > >> >[AMD/ATI] Lexa PRO [Radeon 540/540X/550/550X / RX 540X/550/550X] (rev
> > > >c7)
> > > >> >> on Ryzen 9 3950X, Fedora 45.
> > > >> >> 
> > > >> >> (Note this machine has run upstream kernels plenty before).
> > > >> >> I'm using Fedora45's .config as my starting point.
> > > >> >> 
> > > >> >> The lightdm crash ends in :
> > > >> >> #5  0x00007fbe2a29aa32 in g_assertion_message_error
> > > >> >>     (domain=0x7fbe2a6722b4 "Gtk", file=0x7fbe2a682a2f
> > > >> >"../gtk/gtkiconhelper.c", line=495, func=0x7fbe2a6db410
> > > >> ><__func__.4.lto_priv.88> "ensure_surface_for_gicon", expr=<optimized
> > > >out>,
> > > >> >error=0x562214a9b060, error_domain=0, error_code=0)
> > > >> >>     at ../glib/gtestutils.c:3648
> > > >> >> #6  0x00007fbe2aaa8f89 in ensure_surface_for_gicon
> > > >> >(self=self@entry=0x562214c69740 [GtkIconHelper], style=0x562214c8f070
> > > >> >[GtkCssStaticStyle], dir=dir@entry=GTK_TEXT_DIR_LTR,
> > > >scale=scale@entry=1,
> > > >> >gicon=gicon@entry=0x562214c8e9c0)
> > > >> >>     at ../gtk/gtkiconhelper.c:495
> > > >> >> #7  0x00007fbe2aaa9346 in gtk_icon_helper_load_surface
> > > >> >(self=self@entry=0x562214c69740 [GtkIconHelper], scale=1) at
> > > >> >../gtk/gtkiconhelper.c:567
> > > >> >> 
> > > >> >> For alsa differences on the working one I see:
> > > >> >>
> > > >>
> > > >>---------------------------------------------------------------------------
> > > >> >> Node 0x02 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> > > >> >>   Converter: stream=0, channel=0
> > > >> >>   Digital: Enabled
> > > >> >>   Digital category: 0x0
> > > >> >>   IEC Coding Type: 0x0
> > > >> >> Node 0x03 [Pin Complex] wcaps 0x400381: Stereo Digital
> > > >> >>   Pincap 0x00000094: OUT Detect HDMI
> > > >> >>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
> > > >> >>     Conn = Digital, Color = Unknown
> > > >> >>     DefAssociation = 0xf, Sequence = 0x0
> > > >> >>   Pin-ctls: 0x40: OUT
> > > >> >>   Unsolicited: tag=00, enabled=0
> > > >> >>   Connection: 1
> > > >> >>      0x02
> > > >> >> Node 0x04 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> > > >> >>   Converter: stream=0, channel=0
> > > >> >>   Digital: Enabled
> > > >> >>   Digital category: 0x0
> > > >> >>   IEC Coding Type: 0x0
> > > >> >> Node 0x05 [Pin Complex] wcaps 0x400381: Stereo Digital
> > > >> >>   Pincap 0x00000094: OUT Detect HDMI
> > > >> >>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
> > > >> >>     Conn = Digital, Color = Unknown
> > > >> >>     DefAssociation = 0xf, Sequence = 0x0
> > > >> >>   Pin-ctls: 0x40: OUT
> > > >> >>   Unsolicited: tag=00, enabled=0
> > > >> >>   Connection: 1
> > > >> >>      0x04
> > > >> >> Node 0x06 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> > > >> >>   Device: name="HDMI 2", type="HDMI", device=8
> > > >> >>   Converter: stream=1, channel=0
> > > >> >>   Digital: Enabled GenLevel
> > > >> >>   Digital category: 0x2
> > > >> >> 
> > > >> >>
> > > >>
> > > >>---------------------------------------------------------------------------
> > > >> >> 
> > > >> >> but the broken one has both 'Digital:' without the enabled.
> > > >> >> Also on the broken one it's showing 'Subdevices: 1/1' on the monitor
> > > >I
> > > >> >feed
> > > >> >> audio to, but 0/1 on the working kernel.
> > > >> >> 
> > > >> >> Shrug.
> > > >> >> I'll bisect.
> > > >> >> 
> > > >> >> Dave
> > > >> >> 
> > > >> >> -- 
> > > >> >>  -----Open up your eyes, open up your mind, open up your code -------
> > > >  
> > > >> >> / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy 
> > > >\ 
> > > >> >> \        dave @ treblig.org |                               | In Hex
> > > >/
> > > >> >>  \ _________________________|_____ http://www.treblig.org   |_______/
> > > >> >
> > > >> 
> > > >> --- Thanks!
> > > >
> > > 
> > > --- Thanks!
> > -- 
> >  -----Open up your eyes, open up your mind, open up your code -------   
> > / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
> > \        dave @ treblig.org |                               | In Hex /
> >  \ _________________________|_____ http://www.treblig.org   |_______/
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
