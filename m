Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131963;
	b=Uy07R3oIaud/Lk2gzTqnV2wiofZbl2zXh5WEqdgXxy9Dp4N3A8oAu1JlATUoLwcTANJO
	 hC1Gd6qJLdMAAU4Dc5XrJtql98QXUjqjY/jDoQ23hs1ozzgWwBH1iR+72vg9jBWTvt8tM
	 p7iaAqrJfJcexZ1CMQVYKXwFo3XEjHISxBUpntl8Sft8827MfCe8ChyWLZALwOpsoBNPy
	 mfxw6oeDTzoUMmB1LQRL8z0HnkITPu6GW5jS6q+DfVRw8mxr1kUlZlYEF/VZHxf705pWW
	 J3wKs8ggpuxJ7MGUCu9wN+3foW3EDCTOom+m7iqYejfKUQnezuEpvOv2FOFsWBbYISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131963;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Chocolate:X-Operating-System:
	 X-Uptime:User-Agent;
	bh=ELeB4+9TDBhlBLRqVivjQeIZaCW7iDlP16jKF7i9Ybg=;
	b=ToKC5uiNNNlTQhfOJmsHvVxS/xrXp0MuEyihnGy+/PCn/5fDhSfDQ08B0czTaJ//XI8d
	 xNVefQlUYUTvwi4u13FJpdlDCmTKRsNuJVH9QjJe5XQQ6an2djtImBIxN8LkE9MAt4zwZ
	 jkDUCB0ONA6zvcOAPFggcwVuBJ6w533cyb6Nmc+MdJgewIyACiJdjcLhrL3mvtBX7DaID
	 Yzsf06BKIO5Q5FYwtFHKjIi644jyGcrCsKdlCamqrpEtfIbXRGAPnQfS8tgOEOVXnMjKL
	 Vaer3upkRqJ4GmVW1V45sd43QLWG36bMbC3Y05Xz0vPmQ5r6rll7O18SBl9+7RP++6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=G+XZjgz7;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B52606A31A
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 17:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=G+XZjgz7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=ELeB4+9TDBhlBLRqVivjQeIZaCW7iDlP16jKF7i9Ybg=; b=G+XZjgz7abD45Iys
	1W1KNbzHFPWLrFScdvhVxa/Nla7I9LwUG1veSP+TCgxluwaJjFPZkwnaMYFJvhME1cgwiL3qkm/z9
	hMoM6gFWS5/e7XEjyv8wEGrsHFc4lQUePbZpOFQnYXQk5BGaPNmEpgIy3wEdw3Yl8muD3u99Q0DBb
	pl9nnqDWQXec+lCPD5g465kazZ8sRkrtHbvAXdEJ4yUA7lwosw9NDWGBiL8Ot2Hl9b3GHA/nvIZjb
	rABeMxnAEveh1/Lj3lNPUf1eI0F4vsV3A50whAM1X5S32TxxLPGBadVLl1nm28gumlRG3CTm9YxhG
	foY23VvvZHiwNq6VPA==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xgmGL-00000002tB3-0Yep;
	Thu, 24 Dec 2026 17:05:57 +0000
Date: Thu, 24 Dec 2026 17:05:57 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, brauner@kernel.org,
	regressions@lists.linux.dev, regressions@leemhuis.info,
	harry.wentland@amd.com
Subject: Re: Regression with audio and lightdm-gtk-gre crash in head
Message-ID: <ay1Q9QNxqnPfl1qm@gallifrey>
References: <ayr3aPtaYJyujvp4@gallifrey>
 <aywN3ttpmRyzMPrU@gallifrey>
 <90987AF7-30C7-4912-826B-065843F31A07@linux.dev>
 <ayxFJw4ZiMX8DvT-@gallifrey>
 <ay0w5Z63GChU+03X@hallyn.com>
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
In-Reply-To: <ay0w5Z63GChU+03X@hallyn.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 16:58:40 up 8 days, 43 min,  3 users,  load average: 0.00, 0.00,
 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* Serge E. Hallyn (serge@hallyn.com) wrote:
> On Wed, Dec 23, 2026 at 10:03:19PM +0000, Dr. David Alan Gilbert wrote:
> > * Bradley Morgan (bradley.morgan@linux.dev) wrote:
> > > On 23 December 2026 18:07:26 GMT, "Dr. David Alan Gilbert"
> > > <linux@treblig.org> wrote:
> > > >* Dr. David Alan Gilbert (linux@treblig.org) wrote:
> > > >> Hi,
> > > >>   I've not bisected this yet, but somewhere between
> > > >>   7.3.10-300.fc45.x86_64
> > > >> and
> > > >>   Linus' 21st december c912c0c963de8cfd561de2f7711a06eb3a623f6c on head
> > > >> I'm seeing a pair of odd regressions, AMD GPU _may_ be a common point:
> > > >> 
> > > >>   a) I get no audio output through HDMI
> > > >>   b) I get a crash in lightdm-gtk-gre - it won't start, but I can
> > > >> manually start an X session with X&xterm and then run a full session.
> > > >
> > > >I've bisected this to:
> > > >2397c70f76451e3d6b8f85458229b8f93b1f5cb7 is the first 'bad' commit
> > > >commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7 (HEAD)
> > > >Author: Mickaël Salaün <mic@digikod.net> 
> > > >Date:   Tue Nov 10 15:42:04 2026 +0100
> > > >
> > > >    userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0
> > > >    Reviewed-by: Serge Hallyn <serge@hallyn.com>
> > > >    Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
> > > >    Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> > > 
> > > Ah crap, that broke userspace!
> > 
> > Don't worry, they're all asleep for xmas.
> > 
> > > Here's something small I suggest to fix it, what do you guys reckon?
> > 
> > Thanks for the patch, but it doesn't seem to be helping here.
> > (Tested on the slightly newer current head of 204d9a62039b78714199e4e77b03d07618af1f3e )
> 
> Hm.  Can you (from a console login) tell the namespaces and capabilities (from
> /proc/pid/status, /proc/pid/attr/current, and /proc/pid/ns) of the lightdm-gtk
> process?

See the attached dump at the end of the mail, this was extracted by doing:
ps -eaf|grep lightdm > pslist
cut -w -f2 pslist | while read p
do
  echo "____"
  echo $p
  cat /proc/$p/cmdline
  echo
  grep -a '' /proc/$p/status /proc/$p/attr/current
  ls -l /proc/$p/ns
done
echo "__END___"

in permissive selinux mode while it was succesfully sitting at the login
prompt.
Which process is the culprit may be tricky; although it's lightdm-gtk-greeter
that's actually crashing, it might be fall out from the various bwraps
and glycin processes that tried to run; my experience is that when glycin
fails everything else falls to bit randomly.

> I don't know the best way to determine whether it is confined by
> landlock.  Google suggests 'ausearch -m LANDLOCK_ACCESS,LANDLOCK_DOMAIN'

That's giving <no matches>
The only thing I see in journalctl -b 0 | grep -i landlock is an
'Up and running.' notice.

(I know nothing about the LSM glue!)

Dave

____
33068
/usr/sbin/lightdm 
/proc/33068/status:Name:	lightdm
/proc/33068/status:Umask:	0022
/proc/33068/status:State:	S (sleeping)
/proc/33068/status:Tgid:	33068
/proc/33068/status:Ngid:	0
/proc/33068/status:Pid:	33068
/proc/33068/status:PPid:	1
/proc/33068/status:TracerPid:	0
/proc/33068/status:Uid:	0	0	0	0
/proc/33068/status:Gid:	0	0	0	0
/proc/33068/status:FDSize:	512
/proc/33068/status:Groups:	 
/proc/33068/status:NStgid:	33068
/proc/33068/status:NSpid:	33068
/proc/33068/status:NSpgid:	33068
/proc/33068/status:NSsid:	33068
/proc/33068/status:Kthread:	0
/proc/33068/status:VmPeak:	  520716 kB
/proc/33068/status:VmSize:	  455180 kB
/proc/33068/status:VmLck:	       0 kB
/proc/33068/status:VmPin:	       0 kB
/proc/33068/status:VmHWM:	    8732 kB
/proc/33068/status:VmRSS:	    8732 kB
/proc/33068/status:RssAnon:	    1152 kB
/proc/33068/status:RssFile:	    7580 kB
/proc/33068/status:RssShmem:	       0 kB
/proc/33068/status:VmData:	   50716 kB
/proc/33068/status:VmStk:	     132 kB
/proc/33068/status:VmExe:	     180 kB
/proc/33068/status:VmLib:	    7664 kB
/proc/33068/status:VmPTE:	     112 kB
/proc/33068/status:VmSwap:	       0 kB
/proc/33068/status:HugetlbPages:	       0 kB
/proc/33068/status:CoreDumping:	0
/proc/33068/status:THP_enabled:	1
/proc/33068/status:untag_mask:	0xffffffffffffffff
/proc/33068/status:Threads:	7
/proc/33068/status:SigQ:	2/255486
/proc/33068/status:SigPnd:	0000000000000000
/proc/33068/status:ShdPnd:	0000000000000000
/proc/33068/status:SigBlk:	0000000000000000
/proc/33068/status:SigIgn:	0000000000001001
/proc/33068/status:SigCgt:	0000000100004a02
/proc/33068/status:CapInh:	0000000000000000
/proc/33068/status:CapPrm:	000001ffffffffff
/proc/33068/status:CapEff:	000001ffffffffff
/proc/33068/status:CapBnd:	000001ffffffffff
/proc/33068/status:CapAmb:	0000000000000000
/proc/33068/status:NoNewPrivs:	0
/proc/33068/status:Seccomp:	0
/proc/33068/status:Seccomp_filters:	0
/proc/33068/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33068/status:SpeculationIndirectBranch:	conditional enabled
/proc/33068/status:Cpus_allowed:	ffffffff
/proc/33068/status:Cpus_allowed_list:	0-31
/proc/33068/status:Mems_allowed:	1
/proc/33068/status:Mems_allowed_list:	0
/proc/33068/status:voluntary_ctxt_switches:	42
/proc/33068/status:nonvoluntary_ctxt_switches:	1
/proc/33068/status:x86_Thread_features:	
/proc/33068/status:x86_Thread_features_locked:	
/proc/33068/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33077
/usr/libexec/Xorg :0 -seat seat0 -auth /run/lightdm/root/:0 -nolisten tcp vt7 -novtswitch -core -noreset 
/proc/33077/status:Name:	Xorg
/proc/33077/status:Umask:	0022
/proc/33077/status:State:	S (sleeping)
/proc/33077/status:Tgid:	33077
/proc/33077/status:Ngid:	0
/proc/33077/status:Pid:	33077
/proc/33077/status:PPid:	33068
/proc/33077/status:TracerPid:	0
/proc/33077/status:Uid:	0	0	0	0
/proc/33077/status:Gid:	0	0	0	0
/proc/33077/status:FDSize:	256
/proc/33077/status:Groups:	 
/proc/33077/status:NStgid:	33077
/proc/33077/status:NSpid:	33077
/proc/33077/status:NSpgid:	33077
/proc/33077/status:NSsid:	33077
/proc/33077/status:Kthread:	0
/proc/33077/status:VmPeak:	 1492360 kB
/proc/33077/status:VmSize:	 1449812 kB
/proc/33077/status:VmLck:	       0 kB
/proc/33077/status:VmPin:	       0 kB
/proc/33077/status:VmHWM:	  131128 kB
/proc/33077/status:VmRSS:	  131128 kB
/proc/33077/status:RssAnon:	   27832 kB
/proc/33077/status:RssFile:	   62756 kB
/proc/33077/status:RssShmem:	   40540 kB
/proc/33077/status:VmData:	  126592 kB
/proc/33077/status:VmStk:	     132 kB
/proc/33077/status:VmExe:	    1832 kB
/proc/33077/status:VmLib:	  127572 kB
/proc/33077/status:VmPTE:	     692 kB
/proc/33077/status:VmSwap:	       0 kB
/proc/33077/status:HugetlbPages:	       0 kB
/proc/33077/status:CoreDumping:	0
/proc/33077/status:THP_enabled:	1
/proc/33077/status:untag_mask:	0xffffffffffffffff
/proc/33077/status:Threads:	13
/proc/33077/status:SigQ:	2/255486
/proc/33077/status:SigPnd:	0000000000000000
/proc/33077/status:ShdPnd:	0000000000000000
/proc/33077/status:SigBlk:	0000000000000000
/proc/33077/status:SigIgn:	0000000000001000
/proc/33077/status:SigCgt:	00000001418066ef
/proc/33077/status:CapInh:	0000000000000000
/proc/33077/status:CapPrm:	000001ffffffffff
/proc/33077/status:CapEff:	000001ffffffffff
/proc/33077/status:CapBnd:	000001ffffffffff
/proc/33077/status:CapAmb:	0000000000000000
/proc/33077/status:NoNewPrivs:	0
/proc/33077/status:Seccomp:	0
/proc/33077/status:Seccomp_filters:	0
/proc/33077/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33077/status:SpeculationIndirectBranch:	conditional enabled
/proc/33077/status:Cpus_allowed:	ffffffff
/proc/33077/status:Cpus_allowed_list:	0-31
/proc/33077/status:Mems_allowed:	1
/proc/33077/status:Mems_allowed_list:	0
/proc/33077/status:voluntary_ctxt_switches:	280
/proc/33077/status:nonvoluntary_ctxt_switches:	37
/proc/33077/status:x86_Thread_features:	
/proc/33077/status:x86_Thread_features_locked:	
/proc/33077/attr/current:system_u:system_r:xserver_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33121
lightdm --session-child 17 20 
/proc/33121/status:Name:	lightdm
/proc/33121/status:Umask:	0022
/proc/33121/status:State:	S (sleeping)
/proc/33121/status:Tgid:	33121
/proc/33121/status:Ngid:	0
/proc/33121/status:Pid:	33121
/proc/33121/status:PPid:	33068
/proc/33121/status:TracerPid:	0
/proc/33121/status:Uid:	0	0	0	0
/proc/33121/status:Gid:	0	0	0	0
/proc/33121/status:FDSize:	64
/proc/33121/status:Groups:	971 
/proc/33121/status:NStgid:	33121
/proc/33121/status:NSpid:	33121
/proc/33121/status:NSpgid:	33068
/proc/33121/status:NSsid:	33068
/proc/33121/status:Kthread:	0
/proc/33121/status:VmPeak:	  242268 kB
/proc/33121/status:VmSize:	  177612 kB
/proc/33121/status:VmLck:	       0 kB
/proc/33121/status:VmPin:	       0 kB
/proc/33121/status:VmHWM:	   11800 kB
/proc/33121/status:VmRSS:	   11800 kB
/proc/33121/status:RssAnon:	    1768 kB
/proc/33121/status:RssFile:	   10032 kB
/proc/33121/status:RssShmem:	       0 kB
/proc/33121/status:VmData:	   25956 kB
/proc/33121/status:VmStk:	     132 kB
/proc/33121/status:VmExe:	     180 kB
/proc/33121/status:VmLib:	   13352 kB
/proc/33121/status:VmPTE:	      96 kB
/proc/33121/status:VmSwap:	       0 kB
/proc/33121/status:HugetlbPages:	       0 kB
/proc/33121/status:CoreDumping:	0
/proc/33121/status:THP_enabled:	1
/proc/33121/status:untag_mask:	0xffffffffffffffff
/proc/33121/status:Threads:	4
/proc/33121/status:SigQ:	2/255486
/proc/33121/status:SigPnd:	0000000000000000
/proc/33121/status:ShdPnd:	0000000000000000
/proc/33121/status:SigBlk:	0000000000000000
/proc/33121/status:SigIgn:	0000000000001001
/proc/33121/status:SigCgt:	0000000100004000
/proc/33121/status:CapInh:	0000000000000000
/proc/33121/status:CapPrm:	000001ffffffffff
/proc/33121/status:CapEff:	000001ffffffffff
/proc/33121/status:CapBnd:	000001ffffffffff
/proc/33121/status:CapAmb:	0000000000000000
/proc/33121/status:NoNewPrivs:	0
/proc/33121/status:Seccomp:	0
/proc/33121/status:Seccomp_filters:	0
/proc/33121/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33121/status:SpeculationIndirectBranch:	conditional enabled
/proc/33121/status:Cpus_allowed:	ffffffff
/proc/33121/status:Cpus_allowed_list:	0-31
/proc/33121/status:Mems_allowed:	1
/proc/33121/status:Mems_allowed_list:	0
/proc/33121/status:voluntary_ctxt_switches:	26
/proc/33121/status:nonvoluntary_ctxt_switches:	0
/proc/33121/status:x86_Thread_features:	
/proc/33121/status:x86_Thread_features_locked:	
/proc/33121/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33138
/usr/lib/systemd/systemd --user 
/proc/33138/status:Name:	systemd
/proc/33138/status:Umask:	0022
/proc/33138/status:State:	S (sleeping)
/proc/33138/status:Tgid:	33138
/proc/33138/status:Ngid:	0
/proc/33138/status:Pid:	33138
/proc/33138/status:PPid:	1
/proc/33138/status:TracerPid:	0
/proc/33138/status:Uid:	973	973	973	973
/proc/33138/status:Gid:	971	971	971	971
/proc/33138/status:FDSize:	512
/proc/33138/status:Groups:	971 
/proc/33138/status:NStgid:	33138
/proc/33138/status:NSpid:	33138
/proc/33138/status:NSpgid:	33138
/proc/33138/status:NSsid:	33138
/proc/33138/status:Kthread:	0
/proc/33138/status:VmPeak:	   22276 kB
/proc/33138/status:VmSize:	   22240 kB
/proc/33138/status:VmLck:	       0 kB
/proc/33138/status:VmPin:	       0 kB
/proc/33138/status:VmHWM:	   15876 kB
/proc/33138/status:VmRSS:	   15876 kB
/proc/33138/status:RssAnon:	    4016 kB
/proc/33138/status:RssFile:	   11860 kB
/proc/33138/status:RssShmem:	       0 kB
/proc/33138/status:VmData:	    3948 kB
/proc/33138/status:VmStk:	     132 kB
/proc/33138/status:VmExe:	      92 kB
/proc/33138/status:VmLib:	   10756 kB
/proc/33138/status:VmPTE:	      84 kB
/proc/33138/status:VmSwap:	       0 kB
/proc/33138/status:HugetlbPages:	       0 kB
/proc/33138/status:CoreDumping:	0
/proc/33138/status:THP_enabled:	1
/proc/33138/status:untag_mask:	0xffffffffffffffff
/proc/33138/status:Threads:	1
/proc/33138/status:SigQ:	0/255486
/proc/33138/status:SigPnd:	0000000000000000
/proc/33138/status:ShdPnd:	0000000000000000
/proc/33138/status:SigBlk:	7fefc1fe28014a03
/proc/33138/status:SigIgn:	0000000000001000
/proc/33138/status:SigCgt:	0000000000000000
/proc/33138/status:CapInh:	0000000000000000
/proc/33138/status:CapPrm:	0000000000000000
/proc/33138/status:CapEff:	0000000000000000
/proc/33138/status:CapBnd:	000001ffffffffff
/proc/33138/status:CapAmb:	0000000000000000
/proc/33138/status:NoNewPrivs:	0
/proc/33138/status:Seccomp:	0
/proc/33138/status:Seccomp_filters:	0
/proc/33138/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33138/status:SpeculationIndirectBranch:	conditional enabled
/proc/33138/status:Cpus_allowed:	ffffffff
/proc/33138/status:Cpus_allowed_list:	0-31
/proc/33138/status:Mems_allowed:	1
/proc/33138/status:Mems_allowed_list:	0
/proc/33138/status:voluntary_ctxt_switches:	85
/proc/33138/status:nonvoluntary_ctxt_switches:	5
/proc/33138/status:x86_Thread_features:	
/proc/33138/status:x86_Thread_features_locked:	
/proc/33138/attr/current:unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33143
(sd-pam) 
/proc/33143/status:Name:	(sd-pam)
/proc/33143/status:Umask:	0022
/proc/33143/status:State:	S (sleeping)
/proc/33143/status:Tgid:	33143
/proc/33143/status:Ngid:	0
/proc/33143/status:Pid:	33143
/proc/33143/status:PPid:	33138
/proc/33143/status:TracerPid:	0
/proc/33143/status:Uid:	973	973	973	973
/proc/33143/status:Gid:	971	971	971	971
/proc/33143/status:FDSize:	512
/proc/33143/status:Groups:	 
/proc/33143/status:NStgid:	33143
/proc/33143/status:NSpid:	33143
/proc/33143/status:NSpgid:	33138
/proc/33143/status:NSsid:	33138
/proc/33143/status:Kthread:	0
/proc/33143/status:VmPeak:	   16292 kB
/proc/33143/status:VmSize:	   16292 kB
/proc/33143/status:VmLck:	       0 kB
/proc/33143/status:VmPin:	       0 kB
/proc/33143/status:VmHWM:	    3452 kB
/proc/33143/status:VmRSS:	    3452 kB
/proc/33143/status:RssAnon:	    1416 kB
/proc/33143/status:RssFile:	    2036 kB
/proc/33143/status:RssShmem:	       0 kB
/proc/33143/status:VmData:	     764 kB
/proc/33143/status:VmStk:	     132 kB
/proc/33143/status:VmExe:	    1140 kB
/proc/33143/status:VmLib:	    8972 kB
/proc/33143/status:VmPTE:	      60 kB
/proc/33143/status:VmSwap:	       0 kB
/proc/33143/status:HugetlbPages:	       0 kB
/proc/33143/status:CoreDumping:	0
/proc/33143/status:THP_enabled:	1
/proc/33143/status:untag_mask:	0xffffffffffffffff
/proc/33143/status:Threads:	1
/proc/33143/status:SigQ:	0/255486
/proc/33143/status:SigPnd:	0000000000000000
/proc/33143/status:ShdPnd:	0000000000000000
/proc/33143/status:SigBlk:	0000000000000000
/proc/33143/status:SigIgn:	0000000000001000
/proc/33143/status:SigCgt:	0000000000000000
/proc/33143/status:CapInh:	0000000000000000
/proc/33143/status:CapPrm:	0000000000000000
/proc/33143/status:CapEff:	0000000000000000
/proc/33143/status:CapBnd:	000001ffffffffff
/proc/33143/status:CapAmb:	0000000000000000
/proc/33143/status:NoNewPrivs:	0
/proc/33143/status:Seccomp:	0
/proc/33143/status:Seccomp_filters:	0
/proc/33143/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33143/status:SpeculationIndirectBranch:	conditional enabled
/proc/33143/status:Cpus_allowed:	ffffffff
/proc/33143/status:Cpus_allowed_list:	0-31
/proc/33143/status:Mems_allowed:	1
/proc/33143/status:Mems_allowed_list:	0
/proc/33143/status:voluntary_ctxt_switches:	1
/proc/33143/status:nonvoluntary_ctxt_switches:	0
/proc/33143/status:x86_Thread_features:	
/proc/33143/status:x86_Thread_features_locked:	
/proc/33143/attr/current:system_u:system_r:init_t:s0 
total 0
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33169
/usr/bin/lightdm-gtk-greeter 
/proc/33169/status:Name:	lightdm-gtk-gre
/proc/33169/status:Umask:	0022
/proc/33169/status:State:	S (sleeping)
/proc/33169/status:Tgid:	33169
/proc/33169/status:Ngid:	0
/proc/33169/status:Pid:	33169
/proc/33169/status:PPid:	33121
/proc/33169/status:TracerPid:	0
/proc/33169/status:Uid:	973	973	973	973
/proc/33169/status:Gid:	971	971	971	971
/proc/33169/status:FDSize:	64
/proc/33169/status:Groups:	971 
/proc/33169/status:NStgid:	33169
/proc/33169/status:NSpid:	33169
/proc/33169/status:NSpgid:	33169
/proc/33169/status:NSsid:	33169
/proc/33169/status:Kthread:	0
/proc/33169/status:VmPeak:	 3005120 kB
/proc/33169/status:VmSize:	 2978548 kB
/proc/33169/status:VmLck:	       0 kB
/proc/33169/status:VmPin:	       0 kB
/proc/33169/status:VmHWM:	  193896 kB
/proc/33169/status:VmRSS:	  178168 kB
/proc/33169/status:RssAnon:	   57188 kB
/proc/33169/status:RssFile:	   80440 kB
/proc/33169/status:RssShmem:	   40540 kB
/proc/33169/status:VmData:	  202952 kB
/proc/33169/status:VmStk:	     132 kB
/proc/33169/status:VmExe:	      60 kB
/proc/33169/status:VmLib:	  138032 kB
/proc/33169/status:VmPTE:	    1288 kB
/proc/33169/status:VmSwap:	       0 kB
/proc/33169/status:HugetlbPages:	       0 kB
/proc/33169/status:CoreDumping:	0
/proc/33169/status:THP_enabled:	1
/proc/33169/status:untag_mask:	0xffffffffffffffff
/proc/33169/status:Threads:	19
/proc/33169/status:SigQ:	0/255486
/proc/33169/status:SigPnd:	0000000000000000
/proc/33169/status:ShdPnd:	0000000000000000
/proc/33169/status:SigBlk:	0000000000000000
/proc/33169/status:SigIgn:	0000000000001001
/proc/33169/status:SigCgt:	0000000100004000
/proc/33169/status:CapInh:	0000000000000000
/proc/33169/status:CapPrm:	0000000000000000
/proc/33169/status:CapEff:	0000000000000000
/proc/33169/status:CapBnd:	000001ffffffffff
/proc/33169/status:CapAmb:	0000000000000000
/proc/33169/status:NoNewPrivs:	0
/proc/33169/status:Seccomp:	0
/proc/33169/status:Seccomp_filters:	0
/proc/33169/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33169/status:SpeculationIndirectBranch:	conditional enabled
/proc/33169/status:Cpus_allowed:	ffffffff
/proc/33169/status:Cpus_allowed_list:	0-31
/proc/33169/status:Mems_allowed:	1
/proc/33169/status:Mems_allowed_list:	0
/proc/33169/status:voluntary_ctxt_switches:	765
/proc/33169/status:nonvoluntary_ctxt_switches:	47
/proc/33169/status:x86_Thread_features:	
/proc/33169/status:x86_Thread_features_locked:	
/proc/33169/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33170
/usr/bin/dbus-broker-launch --scope user 
/proc/33170/status:Name:	dbus-broker-lau
/proc/33170/status:Umask:	0022
/proc/33170/status:State:	S (sleeping)
/proc/33170/status:Tgid:	33170
/proc/33170/status:Ngid:	0
/proc/33170/status:Pid:	33170
/proc/33170/status:PPid:	33138
/proc/33170/status:TracerPid:	0
/proc/33170/status:Uid:	973	973	973	973
/proc/33170/status:Gid:	971	971	971	971
/proc/33170/status:FDSize:	64
/proc/33170/status:Groups:	971 
/proc/33170/status:NStgid:	33170
/proc/33170/status:NSpid:	33170
/proc/33170/status:NSpgid:	33170
/proc/33170/status:NSsid:	33170
/proc/33170/status:Kthread:	0
/proc/33170/status:VmPeak:	    8588 kB
/proc/33170/status:VmSize:	    8588 kB
/proc/33170/status:VmLck:	       0 kB
/proc/33170/status:VmPin:	       0 kB
/proc/33170/status:VmHWM:	    4508 kB
/proc/33170/status:VmRSS:	    4508 kB
/proc/33170/status:RssAnon:	     376 kB
/proc/33170/status:RssFile:	    4128 kB
/proc/33170/status:RssShmem:	       4 kB
/proc/33170/status:VmData:	     960 kB
/proc/33170/status:VmStk:	     132 kB
/proc/33170/status:VmExe:	      88 kB
/proc/33170/status:VmLib:	    3592 kB
/proc/33170/status:VmPTE:	      56 kB
/proc/33170/status:VmSwap:	       0 kB
/proc/33170/status:HugetlbPages:	       0 kB
/proc/33170/status:CoreDumping:	0
/proc/33170/status:THP_enabled:	1
/proc/33170/status:untag_mask:	0xffffffffffffffff
/proc/33170/status:Threads:	1
/proc/33170/status:SigQ:	0/255486
/proc/33170/status:SigPnd:	0000000000000000
/proc/33170/status:ShdPnd:	0000000000000000
/proc/33170/status:SigBlk:	0000000000014003
/proc/33170/status:SigIgn:	0000000000001000
/proc/33170/status:SigCgt:	0000000000000000
/proc/33170/status:CapInh:	0000000000000000
/proc/33170/status:CapPrm:	0000000000000000
/proc/33170/status:CapEff:	0000000000000000
/proc/33170/status:CapBnd:	000001ffffffffff
/proc/33170/status:CapAmb:	0000000000000000
/proc/33170/status:NoNewPrivs:	0
/proc/33170/status:Seccomp:	0
/proc/33170/status:Seccomp_filters:	0
/proc/33170/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33170/status:SpeculationIndirectBranch:	conditional enabled
/proc/33170/status:Cpus_allowed:	ffffffff
/proc/33170/status:Cpus_allowed_list:	0-31
/proc/33170/status:Mems_allowed:	1
/proc/33170/status:Mems_allowed_list:	0
/proc/33170/status:voluntary_ctxt_switches:	153
/proc/33170/status:nonvoluntary_ctxt_switches:	1
/proc/33170/status:x86_Thread_features:	
/proc/33170/status:x86_Thread_features_locked:	
/proc/33170/attr/current:unconfined_u:unconfined_r:unconfined_dbusd_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33171
dbus-broker --log 11 --controller 10 --machine-id cb4a786d6ad34ce3aead4464db17d3e9 --max-bytes 100000000000000 --max-fds 25000000000000 --max-matches 5000000000 
/proc/33171/status:Name:	dbus-broker
/proc/33171/status:Umask:	0022
/proc/33171/status:State:	S (sleeping)
/proc/33171/status:Tgid:	33171
/proc/33171/status:Ngid:	0
/proc/33171/status:Pid:	33171
/proc/33171/status:PPid:	33170
/proc/33171/status:TracerPid:	0
/proc/33171/status:Uid:	973	973	973	973
/proc/33171/status:Gid:	971	971	971	971
/proc/33171/status:FDSize:	64
/proc/33171/status:Groups:	971 
/proc/33171/status:NStgid:	33171
/proc/33171/status:NSpid:	33171
/proc/33171/status:NSpgid:	33170
/proc/33171/status:NSsid:	33170
/proc/33171/status:Kthread:	0
/proc/33171/status:VmPeak:	    5720 kB
/proc/33171/status:VmSize:	    5716 kB
/proc/33171/status:VmLck:	       0 kB
/proc/33171/status:VmPin:	       0 kB
/proc/33171/status:VmHWM:	    3680 kB
/proc/33171/status:VmRSS:	    3680 kB
/proc/33171/status:RssAnon:	     368 kB
/proc/33171/status:RssFile:	    3312 kB
/proc/33171/status:RssShmem:	       0 kB
/proc/33171/status:VmData:	     420 kB
/proc/33171/status:VmStk:	     132 kB
/proc/33171/status:VmExe:	     152 kB
/proc/33171/status:VmLib:	    3156 kB
/proc/33171/status:VmPTE:	      52 kB
/proc/33171/status:VmSwap:	       0 kB
/proc/33171/status:HugetlbPages:	       0 kB
/proc/33171/status:CoreDumping:	0
/proc/33171/status:THP_enabled:	1
/proc/33171/status:untag_mask:	0xffffffffffffffff
/proc/33171/status:Threads:	1
/proc/33171/status:SigQ:	0/255486
/proc/33171/status:SigPnd:	0000000000000000
/proc/33171/status:ShdPnd:	0000000000000000
/proc/33171/status:SigBlk:	0000000000014003
/proc/33171/status:SigIgn:	0000000000001000
/proc/33171/status:SigCgt:	0000000000000000
/proc/33171/status:CapInh:	0000000000000000
/proc/33171/status:CapPrm:	0000000000000000
/proc/33171/status:CapEff:	0000000000000000
/proc/33171/status:CapBnd:	000001ffffffffff
/proc/33171/status:CapAmb:	0000000000000000
/proc/33171/status:NoNewPrivs:	0
/proc/33171/status:Seccomp:	0
/proc/33171/status:Seccomp_filters:	0
/proc/33171/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33171/status:SpeculationIndirectBranch:	conditional enabled
/proc/33171/status:Cpus_allowed:	ffffffff
/proc/33171/status:Cpus_allowed_list:	0-31
/proc/33171/status:Mems_allowed:	1
/proc/33171/status:Mems_allowed_list:	0
/proc/33171/status:voluntary_ctxt_switches:	697
/proc/33171/status:nonvoluntary_ctxt_switches:	0
/proc/33171/status:x86_Thread_features:	
/proc/33171/status:x86_Thread_features_locked:	
/proc/33171/attr/current:unconfined_u:unconfined_r:unconfined_dbusd_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33179
/usr/libexec/at-spi-bus-launcher 
/proc/33179/status:Name:	at-spi-bus-laun
/proc/33179/status:Umask:	0022
/proc/33179/status:State:	S (sleeping)
/proc/33179/status:Tgid:	33179
/proc/33179/status:Ngid:	0
/proc/33179/status:Pid:	33179
/proc/33179/status:PPid:	33138
/proc/33179/status:TracerPid:	0
/proc/33179/status:Uid:	973	973	973	973
/proc/33179/status:Gid:	971	971	971	971
/proc/33179/status:FDSize:	64
/proc/33179/status:Groups:	971 
/proc/33179/status:NStgid:	33179
/proc/33179/status:NSpid:	33179
/proc/33179/status:NSpgid:	33179
/proc/33179/status:NSsid:	33179
/proc/33179/status:Kthread:	0
/proc/33179/status:VmPeak:	  381324 kB
/proc/33179/status:VmSize:	  381324 kB
/proc/33179/status:VmLck:	       0 kB
/proc/33179/status:VmPin:	       0 kB
/proc/33179/status:VmHWM:	    8644 kB
/proc/33179/status:VmRSS:	    8644 kB
/proc/33179/status:RssAnon:	     780 kB
/proc/33179/status:RssFile:	    7860 kB
/proc/33179/status:RssShmem:	       4 kB
/proc/33179/status:VmData:	   42124 kB
/proc/33179/status:VmStk:	     132 kB
/proc/33179/status:VmExe:	      12 kB
/proc/33179/status:VmLib:	    7224 kB
/proc/33179/status:VmPTE:	     108 kB
/proc/33179/status:VmSwap:	       0 kB
/proc/33179/status:HugetlbPages:	       0 kB
/proc/33179/status:CoreDumping:	0
/proc/33179/status:THP_enabled:	1
/proc/33179/status:untag_mask:	0xffffffffffffffff
/proc/33179/status:Threads:	6
/proc/33179/status:SigQ:	0/255486
/proc/33179/status:SigPnd:	0000000000000000
/proc/33179/status:ShdPnd:	0000000000000000
/proc/33179/status:SigBlk:	0000000000000000
/proc/33179/status:SigIgn:	0000000000001000
/proc/33179/status:SigCgt:	0000000100004003
/proc/33179/status:CapInh:	0000000000000000
/proc/33179/status:CapPrm:	0000000000000000
/proc/33179/status:CapEff:	0000000000000000
/proc/33179/status:CapBnd:	000001ffffffffff
/proc/33179/status:CapAmb:	0000000000000000
/proc/33179/status:NoNewPrivs:	0
/proc/33179/status:Seccomp:	0
/proc/33179/status:Seccomp_filters:	0
/proc/33179/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33179/status:SpeculationIndirectBranch:	conditional enabled
/proc/33179/status:Cpus_allowed:	ffffffff
/proc/33179/status:Cpus_allowed_list:	0-31
/proc/33179/status:Mems_allowed:	1
/proc/33179/status:Mems_allowed_list:	0
/proc/33179/status:voluntary_ctxt_switches:	21
/proc/33179/status:nonvoluntary_ctxt_switches:	1
/proc/33179/status:x86_Thread_features:	
/proc/33179/status:x86_Thread_features_locked:	
/proc/33179/attr/current:unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33185
/usr/libexec/gvfsd 
/proc/33185/status:Name:	gvfsd
/proc/33185/status:Umask:	0022
/proc/33185/status:State:	S (sleeping)
/proc/33185/status:Tgid:	33185
/proc/33185/status:Ngid:	0
/proc/33185/status:Pid:	33185
/proc/33185/status:PPid:	33138
/proc/33185/status:TracerPid:	0
/proc/33185/status:Uid:	973	973	973	973
/proc/33185/status:Gid:	971	971	971	971
/proc/33185/status:FDSize:	64
/proc/33185/status:Groups:	971 
/proc/33185/status:NStgid:	33185
/proc/33185/status:NSpid:	33185
/proc/33185/status:NSpgid:	33185
/proc/33185/status:NSsid:	33185
/proc/33185/status:Kthread:	0
/proc/33185/status:VmPeak:	  607964 kB
/proc/33185/status:VmSize:	  542704 kB
/proc/33185/status:VmLck:	       0 kB
/proc/33185/status:VmPin:	       0 kB
/proc/33185/status:VmHWM:	   10712 kB
/proc/33185/status:VmRSS:	   10712 kB
/proc/33185/status:RssAnon:	    1136 kB
/proc/33185/status:RssFile:	    9576 kB
/proc/33185/status:RssShmem:	       0 kB
/proc/33185/status:VmData:	   34060 kB
/proc/33185/status:VmStk:	     132 kB
/proc/33185/status:VmExe:	      16 kB
/proc/33185/status:VmLib:	   10520 kB
/proc/33185/status:VmPTE:	     136 kB
/proc/33185/status:VmSwap:	       0 kB
/proc/33185/status:HugetlbPages:	       0 kB
/proc/33185/status:CoreDumping:	0
/proc/33185/status:THP_enabled:	1
/proc/33185/status:untag_mask:	0xffffffffffffffff
/proc/33185/status:Threads:	5
/proc/33185/status:SigQ:	0/255486
/proc/33185/status:SigPnd:	0000000000000000
/proc/33185/status:ShdPnd:	0000000000000000
/proc/33185/status:SigBlk:	0000000000000000
/proc/33185/status:SigIgn:	0000000000001000
/proc/33185/status:SigCgt:	0000000100000a00
/proc/33185/status:CapInh:	0000000000000000
/proc/33185/status:CapPrm:	0000000000000000
/proc/33185/status:CapEff:	0000000000000000
/proc/33185/status:CapBnd:	000001ffffffffff
/proc/33185/status:CapAmb:	0000000000000000
/proc/33185/status:NoNewPrivs:	0
/proc/33185/status:Seccomp:	0
/proc/33185/status:Seccomp_filters:	0
/proc/33185/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33185/status:SpeculationIndirectBranch:	conditional enabled
/proc/33185/status:Cpus_allowed:	ffffffff
/proc/33185/status:Cpus_allowed_list:	0-31
/proc/33185/status:Mems_allowed:	1
/proc/33185/status:Mems_allowed_list:	0
/proc/33185/status:voluntary_ctxt_switches:	16
/proc/33185/status:nonvoluntary_ctxt_switches:	2
/proc/33185/status:x86_Thread_features:	
/proc/33185/status:x86_Thread_features_locked:	
/proc/33185/attr/current:unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33191
/usr/libexec/gvfsd-fuse /run/user/973/gvfs -f 
/proc/33191/status:Name:	gvfsd-fuse
/proc/33191/status:Umask:	0022
/proc/33191/status:State:	S (sleeping)
/proc/33191/status:Tgid:	33191
/proc/33191/status:Ngid:	0
/proc/33191/status:Pid:	33191
/proc/33191/status:PPid:	33138
/proc/33191/status:TracerPid:	0
/proc/33191/status:Uid:	973	973	973	973
/proc/33191/status:Gid:	971	971	971	971
/proc/33191/status:FDSize:	64
/proc/33191/status:Groups:	971 
/proc/33191/status:NStgid:	33191
/proc/33191/status:NSpid:	33191
/proc/33191/status:NSpgid:	33185
/proc/33191/status:NSsid:	33185
/proc/33191/status:Kthread:	0
/proc/33191/status:VmPeak:	  615664 kB
/proc/33191/status:VmSize:	  550128 kB
/proc/33191/status:VmLck:	       0 kB
/proc/33191/status:VmPin:	       0 kB
/proc/33191/status:VmHWM:	    8112 kB
/proc/33191/status:VmRSS:	    8112 kB
/proc/33191/status:RssAnon:	     796 kB
/proc/33191/status:RssFile:	    7316 kB
/proc/33191/status:RssShmem:	       0 kB
/proc/33191/status:VmData:	   51244 kB
/proc/33191/status:VmStk:	     132 kB
/proc/33191/status:VmExe:	      24 kB
/proc/33191/status:VmLib:	    6468 kB
/proc/33191/status:VmPTE:	     132 kB
/proc/33191/status:VmSwap:	       0 kB
/proc/33191/status:HugetlbPages:	       0 kB
/proc/33191/status:CoreDumping:	0
/proc/33191/status:THP_enabled:	1
/proc/33191/status:untag_mask:	0xffffffffffffffff
/proc/33191/status:Threads:	6
/proc/33191/status:SigQ:	0/255486
/proc/33191/status:SigPnd:	0000000000000000
/proc/33191/status:ShdPnd:	0000000000000000
/proc/33191/status:SigBlk:	0000000000000000
/proc/33191/status:SigIgn:	0000000000001000
/proc/33191/status:SigCgt:	0000000100004803
/proc/33191/status:CapInh:	0000000000000000
/proc/33191/status:CapPrm:	0000000000000000
/proc/33191/status:CapEff:	0000000000000000
/proc/33191/status:CapBnd:	000001ffffffffff
/proc/33191/status:CapAmb:	0000000000000000
/proc/33191/status:NoNewPrivs:	0
/proc/33191/status:Seccomp:	0
/proc/33191/status:Seccomp_filters:	0
/proc/33191/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33191/status:SpeculationIndirectBranch:	conditional enabled
/proc/33191/status:Cpus_allowed:	ffffffff
/proc/33191/status:Cpus_allowed_list:	0-31
/proc/33191/status:Mems_allowed:	1
/proc/33191/status:Mems_allowed_list:	0
/proc/33191/status:voluntary_ctxt_switches:	4
/proc/33191/status:nonvoluntary_ctxt_switches:	0
/proc/33191/status:x86_Thread_features:	
/proc/33191/status:x86_Thread_features_locked:	
/proc/33191/attr/current:unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33195
/usr/bin/dbus-broker-launch --config-file=/usr/share/defaults/at-spi2/accessibility.conf --scope user 
/proc/33195/status:Name:	dbus-broker-lau
/proc/33195/status:Umask:	0022
/proc/33195/status:State:	S (sleeping)
/proc/33195/status:Tgid:	33195
/proc/33195/status:Ngid:	0
/proc/33195/status:Pid:	33195
/proc/33195/status:PPid:	33179
/proc/33195/status:TracerPid:	0
/proc/33195/status:Uid:	973	973	973	973
/proc/33195/status:Gid:	971	971	971	971
/proc/33195/status:FDSize:	64
/proc/33195/status:Groups:	971 
/proc/33195/status:NStgid:	33195
/proc/33195/status:NSpid:	33195
/proc/33195/status:NSpgid:	33179
/proc/33195/status:NSsid:	33179
/proc/33195/status:Kthread:	0
/proc/33195/status:VmPeak:	    8460 kB
/proc/33195/status:VmSize:	    8460 kB
/proc/33195/status:VmLck:	       0 kB
/proc/33195/status:VmPin:	       0 kB
/proc/33195/status:VmHWM:	    4260 kB
/proc/33195/status:VmRSS:	    4260 kB
/proc/33195/status:RssAnon:	     300 kB
/proc/33195/status:RssFile:	    3956 kB
/proc/33195/status:RssShmem:	       4 kB
/proc/33195/status:VmData:	     832 kB
/proc/33195/status:VmStk:	     132 kB
/proc/33195/status:VmExe:	      88 kB
/proc/33195/status:VmLib:	    3592 kB
/proc/33195/status:VmPTE:	      56 kB
/proc/33195/status:VmSwap:	       0 kB
/proc/33195/status:HugetlbPages:	       0 kB
/proc/33195/status:CoreDumping:	0
/proc/33195/status:THP_enabled:	1
/proc/33195/status:untag_mask:	0xffffffffffffffff
/proc/33195/status:Threads:	1
/proc/33195/status:SigQ:	0/255486
/proc/33195/status:SigPnd:	0000000000000000
/proc/33195/status:ShdPnd:	0000000000000000
/proc/33195/status:SigBlk:	0000000000014003
/proc/33195/status:SigIgn:	0000000000000000
/proc/33195/status:SigCgt:	0000000000000000
/proc/33195/status:CapInh:	0000000000000000
/proc/33195/status:CapPrm:	0000000000000000
/proc/33195/status:CapEff:	0000000000000000
/proc/33195/status:CapBnd:	000001ffffffffff
/proc/33195/status:CapAmb:	0000000000000000
/proc/33195/status:NoNewPrivs:	0
/proc/33195/status:Seccomp:	0
/proc/33195/status:Seccomp_filters:	0
/proc/33195/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33195/status:SpeculationIndirectBranch:	conditional enabled
/proc/33195/status:Cpus_allowed:	ffffffff
/proc/33195/status:Cpus_allowed_list:	0-31
/proc/33195/status:Mems_allowed:	1
/proc/33195/status:Mems_allowed_list:	0
/proc/33195/status:voluntary_ctxt_switches:	13
/proc/33195/status:nonvoluntary_ctxt_switches:	0
/proc/33195/status:x86_Thread_features:	
/proc/33195/status:x86_Thread_features_locked:	
/proc/33195/attr/current:unconfined_u:unconfined_r:unconfined_dbusd_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33197
dbus-broker --log 10 --controller 9 --machine-id cb4a786d6ad34ce3aead4464db17d3e9 --max-bytes 100000000000000 --max-fds 6400000 --max-matches 5000000000 
/proc/33197/status:Name:	dbus-broker
/proc/33197/status:Umask:	0022
/proc/33197/status:State:	S (sleeping)
/proc/33197/status:Tgid:	33197
/proc/33197/status:Ngid:	0
/proc/33197/status:Pid:	33197
/proc/33197/status:PPid:	33195
/proc/33197/status:TracerPid:	0
/proc/33197/status:Uid:	973	973	973	973
/proc/33197/status:Gid:	971	971	971	971
/proc/33197/status:FDSize:	64
/proc/33197/status:Groups:	971 
/proc/33197/status:NStgid:	33197
/proc/33197/status:NSpid:	33197
/proc/33197/status:NSpgid:	33179
/proc/33197/status:NSsid:	33179
/proc/33197/status:Kthread:	0
/proc/33197/status:VmPeak:	    5588 kB
/proc/33197/status:VmSize:	    5588 kB
/proc/33197/status:VmLck:	       0 kB
/proc/33197/status:VmPin:	       0 kB
/proc/33197/status:VmHWM:	    3700 kB
/proc/33197/status:VmRSS:	    3700 kB
/proc/33197/status:RssAnon:	     272 kB
/proc/33197/status:RssFile:	    3428 kB
/proc/33197/status:RssShmem:	       0 kB
/proc/33197/status:VmData:	     292 kB
/proc/33197/status:VmStk:	     132 kB
/proc/33197/status:VmExe:	     152 kB
/proc/33197/status:VmLib:	    3156 kB
/proc/33197/status:VmPTE:	      48 kB
/proc/33197/status:VmSwap:	       0 kB
/proc/33197/status:HugetlbPages:	       0 kB
/proc/33197/status:CoreDumping:	0
/proc/33197/status:THP_enabled:	1
/proc/33197/status:untag_mask:	0xffffffffffffffff
/proc/33197/status:Threads:	1
/proc/33197/status:SigQ:	0/255486
/proc/33197/status:SigPnd:	0000000000000000
/proc/33197/status:ShdPnd:	0000000000000000
/proc/33197/status:SigBlk:	0000000000014003
/proc/33197/status:SigIgn:	0000000000000000
/proc/33197/status:SigCgt:	0000000000000000
/proc/33197/status:CapInh:	0000000000000000
/proc/33197/status:CapPrm:	0000000000000000
/proc/33197/status:CapEff:	0000000000000000
/proc/33197/status:CapBnd:	000001ffffffffff
/proc/33197/status:CapAmb:	0000000000000000
/proc/33197/status:NoNewPrivs:	0
/proc/33197/status:Seccomp:	0
/proc/33197/status:Seccomp_filters:	0
/proc/33197/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33197/status:SpeculationIndirectBranch:	conditional enabled
/proc/33197/status:Cpus_allowed:	ffffffff
/proc/33197/status:Cpus_allowed_list:	0-31
/proc/33197/status:Mems_allowed:	1
/proc/33197/status:Mems_allowed_list:	0
/proc/33197/status:voluntary_ctxt_switches:	35
/proc/33197/status:nonvoluntary_ctxt_switches:	0
/proc/33197/status:x86_Thread_features:	
/proc/33197/status:x86_Thread_features_locked:	
/proc/33197/attr/current:unconfined_u:unconfined_r:unconfined_dbusd_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33228
bwrap --unshare-all --die-with-parent --chdir / --ro-bind /usr /usr --dev /dev --ro-bind-try /etc/ld.so.cache /etc/ld.so.cache --ro-bind-try /nix/store /nix/store --tmpfs /tmp-home --tmpfs /tmp-run --clearenv --setenv HOME /tmp-home --setenv XDG_RUNTIME_DIR /tmp-run --setenv XDG_RUNTIME_DIR /run/user/973 --symlink /usr/lib /lib --symlink /usr/lib64 /lib64 --seccomp 25 /usr/libexec/glycin-loaders/2+/glycin-jxl --dbus-fd 24 
/proc/33228/status:Name:	bwrap
/proc/33228/status:Umask:	0022
/proc/33228/status:State:	S (sleeping)
/proc/33228/status:Tgid:	33228
/proc/33228/status:Ngid:	0
/proc/33228/status:Pid:	33228
/proc/33228/status:PPid:	33169
/proc/33228/status:TracerPid:	0
/proc/33228/status:Uid:	973	973	973	973
/proc/33228/status:Gid:	971	971	971	971
/proc/33228/status:FDSize:	64
/proc/33228/status:Groups:	971 
/proc/33228/status:NStgid:	33228
/proc/33228/status:NSpid:	33228
/proc/33228/status:NSpgid:	33169
/proc/33228/status:NSsid:	33169
/proc/33228/status:Kthread:	0
/proc/33228/status:VmPeak:	    4096 kB
/proc/33228/status:VmSize:	    4096 kB
/proc/33228/status:VmLck:	       0 kB
/proc/33228/status:VmPin:	       0 kB
/proc/33228/status:VmHWM:	    2572 kB
/proc/33228/status:VmRSS:	    2572 kB
/proc/33228/status:RssAnon:	     148 kB
/proc/33228/status:RssFile:	    2424 kB
/proc/33228/status:RssShmem:	       0 kB
/proc/33228/status:VmData:	     236 kB
/proc/33228/status:VmStk:	     132 kB
/proc/33228/status:VmExe:	      52 kB
/proc/33228/status:VmLib:	    2520 kB
/proc/33228/status:VmPTE:	      52 kB
/proc/33228/status:VmSwap:	       0 kB
/proc/33228/status:HugetlbPages:	       0 kB
/proc/33228/status:CoreDumping:	0
/proc/33228/status:THP_enabled:	1
/proc/33228/status:untag_mask:	0xffffffffffffffff
/proc/33228/status:Threads:	1
/proc/33228/status:SigQ:	0/255486
/proc/33228/status:SigPnd:	0000000000000000
/proc/33228/status:ShdPnd:	0000000000000000
/proc/33228/status:SigBlk:	0000000000010000
/proc/33228/status:SigIgn:	0000000000000001
/proc/33228/status:SigCgt:	0000000000000000
/proc/33228/status:CapInh:	0000000000000000
/proc/33228/status:CapPrm:	0000000000000000
/proc/33228/status:CapEff:	0000000000000000
/proc/33228/status:CapBnd:	000001ffffffffff
/proc/33228/status:CapAmb:	0000000000000000
/proc/33228/status:NoNewPrivs:	1
/proc/33228/status:Seccomp:	0
/proc/33228/status:Seccomp_filters:	0
/proc/33228/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33228/status:SpeculationIndirectBranch:	conditional enabled
/proc/33228/status:Cpus_allowed:	ffffffff
/proc/33228/status:Cpus_allowed_list:	0-31
/proc/33228/status:Mems_allowed:	1
/proc/33228/status:Mems_allowed_list:	0
/proc/33228/status:voluntary_ctxt_switches:	1
/proc/33228/status:nonvoluntary_ctxt_switches:	0
/proc/33228/status:x86_Thread_features:	
/proc/33228/status:x86_Thread_features_locked:	
/proc/33228/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33229
bwrap --unshare-all --die-with-parent --chdir / --ro-bind /usr /usr --dev /dev --ro-bind-try /etc/ld.so.cache /etc/ld.so.cache --ro-bind-try /nix/store /nix/store --tmpfs /tmp-home --tmpfs /tmp-run --clearenv --setenv HOME /tmp-home --setenv XDG_RUNTIME_DIR /tmp-run --setenv XDG_RUNTIME_DIR /run/user/973 --symlink /usr/lib /lib --symlink /usr/lib64 /lib64 --seccomp 25 /usr/libexec/glycin-loaders/2+/glycin-jxl --dbus-fd 24 
/proc/33229/status:Name:	bwrap
/proc/33229/status:Umask:	0022
/proc/33229/status:State:	S (sleeping)
/proc/33229/status:Tgid:	33229
/proc/33229/status:Ngid:	0
/proc/33229/status:Pid:	33229
/proc/33229/status:PPid:	33228
/proc/33229/status:TracerPid:	0
/proc/33229/status:Uid:	973	973	973	973
/proc/33229/status:Gid:	971	971	971	971
/proc/33229/status:FDSize:	64
/proc/33229/status:Groups:	971 
/proc/33229/status:NStgid:	33229	1
/proc/33229/status:NSpid:	33229	1
/proc/33229/status:NSpgid:	33169	0
/proc/33229/status:NSsid:	33169	0
/proc/33229/status:Kthread:	0
/proc/33229/status:VmPeak:	    4096 kB
/proc/33229/status:VmSize:	    4096 kB
/proc/33229/status:VmLck:	       0 kB
/proc/33229/status:VmPin:	       0 kB
/proc/33229/status:VmHWM:	    1380 kB
/proc/33229/status:VmRSS:	    1380 kB
/proc/33229/status:RssAnon:	     152 kB
/proc/33229/status:RssFile:	    1228 kB
/proc/33229/status:RssShmem:	       0 kB
/proc/33229/status:VmData:	     236 kB
/proc/33229/status:VmStk:	     132 kB
/proc/33229/status:VmExe:	      52 kB
/proc/33229/status:VmLib:	    2520 kB
/proc/33229/status:VmPTE:	      52 kB
/proc/33229/status:VmSwap:	       0 kB
/proc/33229/status:HugetlbPages:	       0 kB
/proc/33229/status:CoreDumping:	0
/proc/33229/status:THP_enabled:	1
/proc/33229/status:untag_mask:	0xffffffffffffffff
/proc/33229/status:Threads:	1
/proc/33229/status:SigQ:	0/255486
/proc/33229/status:SigPnd:	0000000000000000
/proc/33229/status:ShdPnd:	0000000000000000
/proc/33229/status:SigBlk:	0000000000010000
/proc/33229/status:SigIgn:	0000000000000001
/proc/33229/status:SigCgt:	0000000000000000
/proc/33229/status:CapInh:	0000000000000000
/proc/33229/status:CapPrm:	0000000000000000
/proc/33229/status:CapEff:	0000000000000000
/proc/33229/status:CapBnd:	0000000000000000
/proc/33229/status:CapAmb:	0000000000000000
/proc/33229/status:NoNewPrivs:	1
/proc/33229/status:Seccomp:	2
/proc/33229/status:Seccomp_filters:	1
/proc/33229/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33229/status:SpeculationIndirectBranch:	conditional enabled
/proc/33229/status:Cpus_allowed:	ffffffff
/proc/33229/status:Cpus_allowed_list:	0-31
/proc/33229/status:Mems_allowed:	1
/proc/33229/status:Mems_allowed_list:	0
/proc/33229/status:voluntary_ctxt_switches:	3
/proc/33229/status:nonvoluntary_ctxt_switches:	2
/proc/33229/status:x86_Thread_features:	
/proc/33229/status:x86_Thread_features_locked:	
/proc/33229/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026533701]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026533432]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026533428]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026533702]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026533700]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026533700]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026533799]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026533429]
____
33230
/usr/libexec/glycin-loaders/2+/glycin-jxl --dbus-fd 24 
/proc/33230/status:Name:	glycin-jxl
/proc/33230/status:Umask:	0022
/proc/33230/status:State:	S (sleeping)
/proc/33230/status:Tgid:	33230
/proc/33230/status:Ngid:	0
/proc/33230/status:Pid:	33230
/proc/33230/status:PPid:	33229
/proc/33230/status:TracerPid:	0
/proc/33230/status:Uid:	973	973	973	973
/proc/33230/status:Gid:	971	971	971	971
/proc/33230/status:FDSize:	64
/proc/33230/status:Groups:	971 
/proc/33230/status:NStgid:	33230	2
/proc/33230/status:NSpid:	33230	2
/proc/33230/status:NSpgid:	33169	0
/proc/33230/status:NSsid:	33169	0
/proc/33230/status:Kthread:	0
/proc/33230/status:VmPeak:	 2532464 kB
/proc/33230/status:VmSize:	 2085880 kB
/proc/33230/status:VmLck:	       0 kB
/proc/33230/status:VmPin:	       0 kB
/proc/33230/status:VmHWM:	  258684 kB
/proc/33230/status:VmRSS:	   36712 kB
/proc/33230/status:RssAnon:	   27360 kB
/proc/33230/status:RssFile:	    9352 kB
/proc/33230/status:RssShmem:	       0 kB
/proc/33230/status:VmData:	   98988 kB
/proc/33230/status:VmStk:	     132 kB
/proc/33230/status:VmExe:	    2344 kB
/proc/33230/status:VmLib:	    8128 kB
/proc/33230/status:VmPTE:	     272 kB
/proc/33230/status:VmSwap:	       0 kB
/proc/33230/status:HugetlbPages:	       0 kB
/proc/33230/status:CoreDumping:	0
/proc/33230/status:THP_enabled:	1
/proc/33230/status:untag_mask:	0xffffffffffffffff
/proc/33230/status:Threads:	4
/proc/33230/status:SigQ:	0/255486
/proc/33230/status:SigPnd:	0000000000000000
/proc/33230/status:ShdPnd:	0000000000000000
/proc/33230/status:SigBlk:	0000000000000000
/proc/33230/status:SigIgn:	0000000000001001
/proc/33230/status:SigCgt:	0000000100000440
/proc/33230/status:CapInh:	0000000000000000
/proc/33230/status:CapPrm:	0000000000000000
/proc/33230/status:CapEff:	0000000000000000
/proc/33230/status:CapBnd:	0000000000000000
/proc/33230/status:CapAmb:	0000000000000000
/proc/33230/status:NoNewPrivs:	1
/proc/33230/status:Seccomp:	2
/proc/33230/status:Seccomp_filters:	1
/proc/33230/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33230/status:SpeculationIndirectBranch:	conditional enabled
/proc/33230/status:Cpus_allowed:	ffffffff
/proc/33230/status:Cpus_allowed_list:	0-31
/proc/33230/status:Mems_allowed:	1
/proc/33230/status:Mems_allowed_list:	0
/proc/33230/status:voluntary_ctxt_switches:	3
/proc/33230/status:nonvoluntary_ctxt_switches:	1
/proc/33230/status:x86_Thread_features:	
/proc/33230/status:x86_Thread_features_locked:	
/proc/33230/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026533701]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026533432]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026533428]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026533702]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026533700]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026533700]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026533799]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026533429]
____
33267
bwrap --unshare-all --die-with-parent --chdir / --ro-bind /usr /usr --dev /dev --ro-bind-try /etc/ld.so.cache /etc/ld.so.cache --ro-bind-try /nix/store /nix/store --tmpfs /tmp-home --tmpfs /tmp-run --clearenv --setenv HOME /tmp-home --setenv XDG_RUNTIME_DIR /tmp-run --setenv XDG_RUNTIME_DIR /run/user/973 --symlink /usr/lib /lib --symlink /usr/lib64 /lib64 --ro-bind-try /etc/fonts/conf.d /etc/fonts/conf.d --ro-bind-try /etc/fonts/fonts.conf /etc/fonts/fonts.conf --ro-bind-try /usr/lib/fontconfig/cache /usr/lib/fontconfig/cache --bind-try /var/lib/lightdm/.cache/glycin/usr/libexec/glycin-loaders/2+/glycin-svg /var/lib/lightdm/.cache/glycin/usr/libexec/glycin-loaders/2+/glycin-svg --setenv XDG_CACHE_HOME /var/lib/lightdm/.cache/glycin/usr/libexec/glycin-loaders/2+/glycin-svg --seccomp 26 /usr/libexec/glycin-loaders/2+/glycin-svg --dbus-fd 25 
/proc/33267/status:Name:	bwrap
/proc/33267/status:Umask:	0022
/proc/33267/status:State:	S (sleeping)
/proc/33267/status:Tgid:	33267
/proc/33267/status:Ngid:	0
/proc/33267/status:Pid:	33267
/proc/33267/status:PPid:	33169
/proc/33267/status:TracerPid:	0
/proc/33267/status:Uid:	973	973	973	973
/proc/33267/status:Gid:	971	971	971	971
/proc/33267/status:FDSize:	64
/proc/33267/status:Groups:	971 
/proc/33267/status:NStgid:	33267
/proc/33267/status:NSpid:	33267
/proc/33267/status:NSpgid:	33169
/proc/33267/status:NSsid:	33169
/proc/33267/status:Kthread:	0
/proc/33267/status:VmPeak:	    4096 kB
/proc/33267/status:VmSize:	    4096 kB
/proc/33267/status:VmLck:	       0 kB
/proc/33267/status:VmPin:	       0 kB
/proc/33267/status:VmHWM:	    2596 kB
/proc/33267/status:VmRSS:	    2596 kB
/proc/33267/status:RssAnon:	     148 kB
/proc/33267/status:RssFile:	    2448 kB
/proc/33267/status:RssShmem:	       0 kB
/proc/33267/status:VmData:	     236 kB
/proc/33267/status:VmStk:	     132 kB
/proc/33267/status:VmExe:	      52 kB
/proc/33267/status:VmLib:	    2520 kB
/proc/33267/status:VmPTE:	      44 kB
/proc/33267/status:VmSwap:	       0 kB
/proc/33267/status:HugetlbPages:	       0 kB
/proc/33267/status:CoreDumping:	0
/proc/33267/status:THP_enabled:	1
/proc/33267/status:untag_mask:	0xffffffffffffffff
/proc/33267/status:Threads:	1
/proc/33267/status:SigQ:	0/255486
/proc/33267/status:SigPnd:	0000000000000000
/proc/33267/status:ShdPnd:	0000000000000000
/proc/33267/status:SigBlk:	0000000000010000
/proc/33267/status:SigIgn:	0000000000000001
/proc/33267/status:SigCgt:	0000000000000000
/proc/33267/status:CapInh:	0000000000000000
/proc/33267/status:CapPrm:	0000000000000000
/proc/33267/status:CapEff:	0000000000000000
/proc/33267/status:CapBnd:	000001ffffffffff
/proc/33267/status:CapAmb:	0000000000000000
/proc/33267/status:NoNewPrivs:	1
/proc/33267/status:Seccomp:	0
/proc/33267/status:Seccomp_filters:	0
/proc/33267/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33267/status:SpeculationIndirectBranch:	conditional enabled
/proc/33267/status:Cpus_allowed:	ffffffff
/proc/33267/status:Cpus_allowed_list:	0-31
/proc/33267/status:Mems_allowed:	1
/proc/33267/status:Mems_allowed_list:	0
/proc/33267/status:voluntary_ctxt_switches:	1
/proc/33267/status:nonvoluntary_ctxt_switches:	0
/proc/33267/status:x86_Thread_features:	
/proc/33267/status:x86_Thread_features_locked:	
/proc/33267/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33268
bwrap --unshare-all --die-with-parent --chdir / --ro-bind /usr /usr --dev /dev --ro-bind-try /etc/ld.so.cache /etc/ld.so.cache --ro-bind-try /nix/store /nix/store --tmpfs /tmp-home --tmpfs /tmp-run --clearenv --setenv HOME /tmp-home --setenv XDG_RUNTIME_DIR /tmp-run --setenv XDG_RUNTIME_DIR /run/user/973 --symlink /usr/lib /lib --symlink /usr/lib64 /lib64 --ro-bind-try /etc/fonts/conf.d /etc/fonts/conf.d --ro-bind-try /etc/fonts/fonts.conf /etc/fonts/fonts.conf --ro-bind-try /usr/lib/fontconfig/cache /usr/lib/fontconfig/cache --bind-try /var/lib/lightdm/.cache/glycin/usr/libexec/glycin-loaders/2+/glycin-svg /var/lib/lightdm/.cache/glycin/usr/libexec/glycin-loaders/2+/glycin-svg --setenv XDG_CACHE_HOME /var/lib/lightdm/.cache/glycin/usr/libexec/glycin-loaders/2+/glycin-svg --seccomp 26 /usr/libexec/glycin-loaders/2+/glycin-svg --dbus-fd 25 
/proc/33268/status:Name:	bwrap
/proc/33268/status:Umask:	0022
/proc/33268/status:State:	S (sleeping)
/proc/33268/status:Tgid:	33268
/proc/33268/status:Ngid:	0
/proc/33268/status:Pid:	33268
/proc/33268/status:PPid:	33267
/proc/33268/status:TracerPid:	0
/proc/33268/status:Uid:	973	973	973	973
/proc/33268/status:Gid:	971	971	971	971
/proc/33268/status:FDSize:	64
/proc/33268/status:Groups:	971 
/proc/33268/status:NStgid:	33268	1
/proc/33268/status:NSpid:	33268	1
/proc/33268/status:NSpgid:	33169	0
/proc/33268/status:NSsid:	33169	0
/proc/33268/status:Kthread:	0
/proc/33268/status:VmPeak:	    4096 kB
/proc/33268/status:VmSize:	    4096 kB
/proc/33268/status:VmLck:	       0 kB
/proc/33268/status:VmPin:	       0 kB
/proc/33268/status:VmHWM:	    1388 kB
/proc/33268/status:VmRSS:	    1388 kB
/proc/33268/status:RssAnon:	     152 kB
/proc/33268/status:RssFile:	    1236 kB
/proc/33268/status:RssShmem:	       0 kB
/proc/33268/status:VmData:	     236 kB
/proc/33268/status:VmStk:	     132 kB
/proc/33268/status:VmExe:	      52 kB
/proc/33268/status:VmLib:	    2520 kB
/proc/33268/status:VmPTE:	      44 kB
/proc/33268/status:VmSwap:	       0 kB
/proc/33268/status:HugetlbPages:	       0 kB
/proc/33268/status:CoreDumping:	0
/proc/33268/status:THP_enabled:	1
/proc/33268/status:untag_mask:	0xffffffffffffffff
/proc/33268/status:Threads:	1
/proc/33268/status:SigQ:	0/255486
/proc/33268/status:SigPnd:	0000000000000000
/proc/33268/status:ShdPnd:	0000000000000000
/proc/33268/status:SigBlk:	0000000000010000
/proc/33268/status:SigIgn:	0000000000000001
/proc/33268/status:SigCgt:	0000000000000000
/proc/33268/status:CapInh:	0000000000000000
/proc/33268/status:CapPrm:	0000000000000000
/proc/33268/status:CapEff:	0000000000000000
/proc/33268/status:CapBnd:	0000000000000000
/proc/33268/status:CapAmb:	0000000000000000
/proc/33268/status:NoNewPrivs:	1
/proc/33268/status:Seccomp:	2
/proc/33268/status:Seccomp_filters:	1
/proc/33268/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33268/status:SpeculationIndirectBranch:	conditional enabled
/proc/33268/status:Cpus_allowed:	ffffffff
/proc/33268/status:Cpus_allowed_list:	0-31
/proc/33268/status:Mems_allowed:	1
/proc/33268/status:Mems_allowed_list:	0
/proc/33268/status:voluntary_ctxt_switches:	3
/proc/33268/status:nonvoluntary_ctxt_switches:	0
/proc/33268/status:x86_Thread_features:	
/proc/33268/status:x86_Thread_features_locked:	
/proc/33268/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026533530]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026533528]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026533430]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026533531]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026533529]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026533529]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026533803]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026533434]
____
33269
/usr/libexec/glycin-loaders/2+/glycin-svg --dbus-fd 25 
/proc/33269/status:Name:	glycin-svg
/proc/33269/status:Umask:	0022
/proc/33269/status:State:	S (sleeping)
/proc/33269/status:Tgid:	33269
/proc/33269/status:Ngid:	0
/proc/33269/status:Pid:	33269
/proc/33269/status:PPid:	33268
/proc/33269/status:TracerPid:	0
/proc/33269/status:Uid:	973	973	973	973
/proc/33269/status:Gid:	971	971	971	971
/proc/33269/status:FDSize:	64
/proc/33269/status:Groups:	971 
/proc/33269/status:NStgid:	33269	2
/proc/33269/status:NSpid:	33269	2
/proc/33269/status:NSpgid:	33169	0
/proc/33269/status:NSsid:	33169	0
/proc/33269/status:Kthread:	0
/proc/33269/status:VmPeak:	  371200 kB
/proc/33269/status:VmSize:	  305664 kB
/proc/33269/status:VmLck:	       0 kB
/proc/33269/status:VmPin:	       0 kB
/proc/33269/status:VmHWM:	   17240 kB
/proc/33269/status:VmRSS:	   17240 kB
/proc/33269/status:RssAnon:	    1976 kB
/proc/33269/status:RssFile:	   15264 kB
/proc/33269/status:RssShmem:	       0 kB
/proc/33269/status:VmData:	    9672 kB
/proc/33269/status:VmStk:	     132 kB
/proc/33269/status:VmExe:	    2076 kB
/proc/33269/status:VmLib:	   21636 kB
/proc/33269/status:VmPTE:	     136 kB
/proc/33269/status:VmSwap:	       0 kB
/proc/33269/status:HugetlbPages:	       0 kB
/proc/33269/status:CoreDumping:	0
/proc/33269/status:THP_enabled:	1
/proc/33269/status:untag_mask:	0xffffffffffffffff
/proc/33269/status:Threads:	4
/proc/33269/status:SigQ:	0/255486
/proc/33269/status:SigPnd:	0000000000000000
/proc/33269/status:ShdPnd:	0000000000000000
/proc/33269/status:SigBlk:	0000000000000000
/proc/33269/status:SigIgn:	0000000000001001
/proc/33269/status:SigCgt:	0000000100000440
/proc/33269/status:CapInh:	0000000000000000
/proc/33269/status:CapPrm:	0000000000000000
/proc/33269/status:CapEff:	0000000000000000
/proc/33269/status:CapBnd:	0000000000000000
/proc/33269/status:CapAmb:	0000000000000000
/proc/33269/status:NoNewPrivs:	1
/proc/33269/status:Seccomp:	2
/proc/33269/status:Seccomp_filters:	1
/proc/33269/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33269/status:SpeculationIndirectBranch:	conditional enabled
/proc/33269/status:Cpus_allowed:	ffffffff
/proc/33269/status:Cpus_allowed_list:	0-31
/proc/33269/status:Mems_allowed:	1
/proc/33269/status:Mems_allowed_list:	0
/proc/33269/status:voluntary_ctxt_switches:	3
/proc/33269/status:nonvoluntary_ctxt_switches:	0
/proc/33269/status:x86_Thread_features:	
/proc/33269/status:x86_Thread_features_locked:	
/proc/33269/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026533530]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026533528]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026533430]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026533531]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026533529]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026533529]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026533803]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026533434]
____
33306
/usr/libexec/gvfsd-metadata 
/proc/33306/status:Name:	gvfsd-metadata
/proc/33306/status:Umask:	0022
/proc/33306/status:State:	S (sleeping)
/proc/33306/status:Tgid:	33306
/proc/33306/status:Ngid:	0
/proc/33306/status:Pid:	33306
/proc/33306/status:PPid:	33138
/proc/33306/status:TracerPid:	0
/proc/33306/status:Uid:	973	973	973	973
/proc/33306/status:Gid:	971	971	971	971
/proc/33306/status:FDSize:	64
/proc/33306/status:Groups:	971 
/proc/33306/status:NStgid:	33306
/proc/33306/status:NSpid:	33306
/proc/33306/status:NSpgid:	33306
/proc/33306/status:NSsid:	33306
/proc/33306/status:Kthread:	0
/proc/33306/status:VmPeak:	  459812 kB
/proc/33306/status:VmSize:	  394444 kB
/proc/33306/status:VmLck:	       0 kB
/proc/33306/status:VmPin:	       0 kB
/proc/33306/status:VmHWM:	    7548 kB
/proc/33306/status:VmRSS:	    7548 kB
/proc/33306/status:RssAnon:	     588 kB
/proc/33306/status:RssFile:	    6960 kB
/proc/33306/status:RssShmem:	       0 kB
/proc/33306/status:VmData:	   25304 kB
/proc/33306/status:VmStk:	     132 kB
/proc/33306/status:VmExe:	      32 kB
/proc/33306/status:VmLib:	    6424 kB
/proc/33306/status:VmPTE:	     104 kB
/proc/33306/status:VmSwap:	       0 kB
/proc/33306/status:HugetlbPages:	       0 kB
/proc/33306/status:CoreDumping:	0
/proc/33306/status:THP_enabled:	1
/proc/33306/status:untag_mask:	0xffffffffffffffff
/proc/33306/status:Threads:	4
/proc/33306/status:SigQ:	0/255486
/proc/33306/status:SigPnd:	0000000000000000
/proc/33306/status:ShdPnd:	0000000000000000
/proc/33306/status:SigBlk:	0000000000000000
/proc/33306/status:SigIgn:	0000000000001000
/proc/33306/status:SigCgt:	0000000100000000
/proc/33306/status:CapInh:	0000000000000000
/proc/33306/status:CapPrm:	0000000000000000
/proc/33306/status:CapEff:	0000000000000000
/proc/33306/status:CapBnd:	000001ffffffffff
/proc/33306/status:CapAmb:	0000000000000000
/proc/33306/status:NoNewPrivs:	0
/proc/33306/status:Seccomp:	0
/proc/33306/status:Seccomp_filters:	0
/proc/33306/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33306/status:SpeculationIndirectBranch:	conditional enabled
/proc/33306/status:Cpus_allowed:	ffffffff
/proc/33306/status:Cpus_allowed_list:	0-31
/proc/33306/status:Mems_allowed:	1
/proc/33306/status:Mems_allowed_list:	0
/proc/33306/status:voluntary_ctxt_switches:	39
/proc/33306/status:nonvoluntary_ctxt_switches:	1
/proc/33306/status:x86_Thread_features:	
/proc/33306/status:x86_Thread_features_locked:	
/proc/33306/attr/current:unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33578
lightdm --session-child 13 20 
/proc/33578/status:Name:	lightdm
/proc/33578/status:Umask:	0022
/proc/33578/status:State:	S (sleeping)
/proc/33578/status:Tgid:	33578
/proc/33578/status:Ngid:	0
/proc/33578/status:Pid:	33578
/proc/33578/status:PPid:	33068
/proc/33578/status:TracerPid:	0
/proc/33578/status:Uid:	0	0	0	0
/proc/33578/status:Gid:	0	0	0	0
/proc/33578/status:FDSize:	64
/proc/33578/status:Groups:	 
/proc/33578/status:NStgid:	33578
/proc/33578/status:NSpid:	33578
/proc/33578/status:NSpgid:	33068
/proc/33578/status:NSsid:	33068
/proc/33578/status:Kthread:	0
/proc/33578/status:VmPeak:	   25120 kB
/proc/33578/status:VmSize:	   25116 kB
/proc/33578/status:VmLck:	       0 kB
/proc/33578/status:VmPin:	       0 kB
/proc/33578/status:VmHWM:	   10680 kB
/proc/33578/status:VmRSS:	   10680 kB
/proc/33578/status:RssAnon:	    1612 kB
/proc/33578/status:RssFile:	    9068 kB
/proc/33578/status:RssShmem:	       0 kB
/proc/33578/status:VmData:	     880 kB
/proc/33578/status:VmStk:	     132 kB
/proc/33578/status:VmExe:	     180 kB
/proc/33578/status:VmLib:	   15500 kB
/proc/33578/status:VmPTE:	      84 kB
/proc/33578/status:VmSwap:	       0 kB
/proc/33578/status:HugetlbPages:	       0 kB
/proc/33578/status:CoreDumping:	0
/proc/33578/status:THP_enabled:	1
/proc/33578/status:untag_mask:	0xffffffffffffffff
/proc/33578/status:Threads:	1
/proc/33578/status:SigQ:	2/255486
/proc/33578/status:SigPnd:	0000000000000000
/proc/33578/status:ShdPnd:	0000000000000000
/proc/33578/status:SigBlk:	0000000000000000
/proc/33578/status:SigIgn:	0000000000001001
/proc/33578/status:SigCgt:	0000000000000000
/proc/33578/status:CapInh:	0000000000000000
/proc/33578/status:CapPrm:	000001ffffffffff
/proc/33578/status:CapEff:	000001ffffffffff
/proc/33578/status:CapBnd:	000001ffffffffff
/proc/33578/status:CapAmb:	0000000000000000
/proc/33578/status:NoNewPrivs:	0
/proc/33578/status:Seccomp:	0
/proc/33578/status:Seccomp_filters:	0
/proc/33578/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33578/status:SpeculationIndirectBranch:	conditional enabled
/proc/33578/status:Cpus_allowed:	ffffffff
/proc/33578/status:Cpus_allowed_list:	0-31
/proc/33578/status:Mems_allowed:	1
/proc/33578/status:Mems_allowed_list:	0
/proc/33578/status:voluntary_ctxt_switches:	3
/proc/33578/status:nonvoluntary_ctxt_switches:	0
/proc/33578/status:x86_Thread_features:	
/proc/33578/status:x86_Thread_features_locked:	
/proc/33578/attr/current:system_u:system_r:xdm_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 root root 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33580
/usr/libexec/at-spi2-registryd --use-gnome-session 
/proc/33580/status:Name:	at-spi2-registr
/proc/33580/status:Umask:	0022
/proc/33580/status:State:	S (sleeping)
/proc/33580/status:Tgid:	33580
/proc/33580/status:Ngid:	0
/proc/33580/status:Pid:	33580
/proc/33580/status:PPid:	33138
/proc/33580/status:TracerPid:	0
/proc/33580/status:Uid:	973	973	973	973
/proc/33580/status:Gid:	971	971	971	971
/proc/33580/status:FDSize:	64
/proc/33580/status:Groups:	971 
/proc/33580/status:NStgid:	33580
/proc/33580/status:NSpid:	33580
/proc/33580/status:NSpgid:	33580
/proc/33580/status:NSsid:	33580
/proc/33580/status:Kthread:	0
/proc/33580/status:VmPeak:	  233728 kB
/proc/33580/status:VmSize:	  168192 kB
/proc/33580/status:VmLck:	       0 kB
/proc/33580/status:VmPin:	       0 kB
/proc/33580/status:VmHWM:	    7752 kB
/proc/33580/status:VmRSS:	    7752 kB
/proc/33580/status:RssAnon:	     628 kB
/proc/33580/status:RssFile:	    7124 kB
/proc/33580/status:RssShmem:	       0 kB
/proc/33580/status:VmData:	   25344 kB
/proc/33580/status:VmStk:	     132 kB
/proc/33580/status:VmExe:	      44 kB
/proc/33580/status:VmLib:	    7296 kB
/proc/33580/status:VmPTE:	      80 kB
/proc/33580/status:VmSwap:	       0 kB
/proc/33580/status:HugetlbPages:	       0 kB
/proc/33580/status:CoreDumping:	0
/proc/33580/status:THP_enabled:	1
/proc/33580/status:untag_mask:	0xffffffffffffffff
/proc/33580/status:Threads:	4
/proc/33580/status:SigQ:	0/255486
/proc/33580/status:SigPnd:	0000000000000000
/proc/33580/status:ShdPnd:	0000000000000000
/proc/33580/status:SigBlk:	0000000000000000
/proc/33580/status:SigIgn:	0000000000001000
/proc/33580/status:SigCgt:	0000000100000000
/proc/33580/status:CapInh:	0000000000000000
/proc/33580/status:CapPrm:	0000000000000000
/proc/33580/status:CapEff:	0000000000000000
/proc/33580/status:CapBnd:	000001ffffffffff
/proc/33580/status:CapAmb:	0000000000000000
/proc/33580/status:NoNewPrivs:	0
/proc/33580/status:Seccomp:	0
/proc/33580/status:Seccomp_filters:	0
/proc/33580/status:Speculation_Store_Bypass:	thread vulnerable
/proc/33580/status:SpeculationIndirectBranch:	conditional enabled
/proc/33580/status:Cpus_allowed:	ffffffff
/proc/33580/status:Cpus_allowed_list:	0-31
/proc/33580/status:Mems_allowed:	1
/proc/33580/status:Mems_allowed_list:	0
/proc/33580/status:voluntary_ctxt_switches:	21
/proc/33580/status:nonvoluntary_ctxt_switches:	2
/proc/33580/status:x86_Thread_features:	
/proc/33580/status:x86_Thread_features_locked:	
/proc/33580/attr/current:unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 
total 0
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 cgroup -> cgroup:[4026531835]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 ipc -> ipc:[4026531839]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 mnt -> mnt:[4026531832]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 net -> net:[4026531833]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 pid_for_children -> pid:[4026531836]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 time_for_children -> time:[4026531834]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 user -> user:[4026531837]
lrwxrwxrwx. 1 lightdm lightdm 0 Dec 24 16:54 uts -> uts:[4026531838]
____
33722

__END___

> > Dave
> > 
> > > userns: only ask LSMs about CAP_SETFCAP the creator actually has
> > > 
> > > security_capable() in create_user_ns() runs for every creator,
> > > including unprivileged ones with no CAP_SETFCAP to snapshot.
> > > That turns a snapshot into a real capability check against
> > > LSM policy for domains that never held the cap, e.g. a greeter
> > > or audio service creating a sandbox namespace, and the denial
> > > then poisons parent_could_setfcap for the uid_map write.
> > > 
> > > Short circuit on cap_raised() first. Creators without the cap
> > > snapshot false exactly as before, no LSM check. Creators with
> > > it still get the LSM denial Mickael wanted.
> > > 
> > > The broken commit introduced a regression in userspace, breaking
> > > lightdm-gtk-gre / audio.
> > > 
> > > Reported-by: Dr. David Alan Gilbert <linux@treblig.org>
> > > Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
> > > Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> > > ---
> > >  kernel/user_namespace.c | 3 ++-
> > >  1 file changed, 2 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> > > --- a/kernel/user_namespace.c
> > > +++ b/kernel/user_namespace.c
> > > @@ -128,13 +128,14 @@ int create_user_ns(struct cred *new)
> > >  	if (ns)
> > >  		goto fail_dec;
> > >  
> > >  	/*
> > >  	 * verify_root_map() relies on this once the creator only has
> > >  	 * capabilities in the new namespace. Let LSMs deny it, but do not
> > >  	 * audit: the creator may never map uid 0.
> > >  	 */
> > > -	ns->parent_could_setfcap =
> > > +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP) &&
> > >  		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
> > >  
> > >  	ret = ns_common_init(ns);
> > >  	if (ret)
> > > 
> > > >
> > > >which seems weird, but there we are.
> > > >
> > > >I checked straight 7.4.0 works fine.
> > > >So giving some other random information:
> > > >
> > > >  a) Fedora 45 x86-64
> > > >  b) The core I'm seeing is in the lightdm-gtk-greeter - it's 100% reliable
> > > >     crash
> > > >  c) It's running X on a Radeon 550
> > > >
> > > >journal output:
> > > >Dec 23 17:55:34 dalek systemd[1]: Started lightdm.service - Light Display
> > > >Manager.
> > > >Dec 23 17:55:34 dalek audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295
> > > >ses=4294967295 subj=system_u:system_r:init_t:s0 msg='unit=lightdm
> > > >comm="systemd" exe="/usr/lib/systemd/systemd" hostname=? addr=? terminal=?
> > > >res=success'
> > > >Dec 23 17:55:35 dalek audit[2800]: CRED_ACQ pid=2800 uid=0 auid=4294967295
> > > >ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
> > > >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > > >Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
> > > >session opened for user lightdm(uid=973) by (uid=0)
> > > >Dec 23 17:55:35 dalek systemd-logind[1734]: New session 'c5' of user
> > > >'lightdm' with class 'greeter' and type 'x11'.
> > > >Dec 23 17:55:35 dalek systemd[1]: Started session-c5.scope - Session c5 of
> > > >User lightdm.
> > > >Dec 23 17:55:35 dalek audit[2800]: USER_START pid=2800 uid=0
> > > >auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >msg='op=PAM:session_open grantors=pam_unix,pam_systemd acct="lightdm"
> > > >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > > >Dec 23 17:55:35 dalek audit[2804]: ANOM_ABEND auid=4294967295 uid=973
> > > >gid=971 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >pid=2804 comm="lightdm-gtk-gre" exe="/usr/bin/lightdm-gtk-greeter" sig=6
> > > >res=1
> > > >Dec 23 17:55:35 dalek systemd-coredump[2852]: Process 2804
> > > >(lightdm-gtk-gre) of user 973 terminated abnormally with signal 6/ABRT,
> > > >processing...
> > > >Dec 23 17:55:35 dalek systemd-coredump[2853]: Process 2804
> > > >(lightdm-gtk-gre) of user 973 dumped core.
> > > >                                              Module liblightdm-gobject-1.so.0 from rpm lightdm-1.33.1-7.fc45.x86_64
> > > >                                              Module lightdm-gtk-greeter from rpm lightdm-gtk-2.0.8-17.fc45.x86_64
> > > >                                              #46 0x0000562c2a954bd8 greeter_background_set_active_monitor (lightdm-gtk-greeter + 0x1abd8)
> > > >                                              #47 0x0000562c2a956c0f greeter_background_connect (lightdm-gtk-greeter + 0x1cc0f)
> > > >                                              #48 0x0000562c2a9506be main (lightdm-gtk-greeter + 0x166be)
> > > >                                              #51 0x0000562c2a951925 _start (lightdm-gtk-greeter + 0x17925)
> > > >Dec 23 17:55:35 dalek lightdm[2800]: pam_unix(lightdm-greeter:session):
> > > >session closed for user lightdm
> > > >Dec 23 17:55:35 dalek audit[2800]: USER_END pid=2800 uid=0 auid=4294967295
> > > >ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >msg='op=PAM:session_close grantors=pam_unix,pam_systemd acct="lightdm"
> > > >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > > >Dec 23 17:55:35 dalek audit[2800]: CRED_DISP pid=2800 uid=0
> > > >auid=4294967295 ses=4294967295 subj=system_u:system_r:xdm_t:s0-s0:c0.c1023
> > > >msg='op=PAM:setcred grantors=pam_env,pam_permit acct="lightdm"
> > > >exe="/usr/bin/lightdm" hostname=? addr=? terminal=:0 res=success'
> > > >
> > > >Dave
> > > >
> > > >>   (Whether a is due to b I'm not sure).
> > > >> 
> > > >> 09:00.0 VGA compatible controller: Advanced Micro Devices, Inc.
> > > >[AMD/ATI] Lexa PRO [Radeon 540/540X/550/550X / RX 540X/550/550X] (rev c7)
> > > >> on Ryzen 9 3950X, Fedora 45.
> > > >> 
> > > >> (Note this machine has run upstream kernels plenty before).
> > > >> I'm using Fedora45's .config as my starting point.
> > > >> 
> > > >> The lightdm crash ends in :
> > > >> #5  0x00007fbe2a29aa32 in g_assertion_message_error
> > > >>     (domain=0x7fbe2a6722b4 "Gtk", file=0x7fbe2a682a2f
> > > >"../gtk/gtkiconhelper.c", line=495, func=0x7fbe2a6db410
> > > ><__func__.4.lto_priv.88> "ensure_surface_for_gicon", expr=<optimized out>,
> > > >error=0x562214a9b060, error_domain=0, error_code=0)
> > > >>     at ../glib/gtestutils.c:3648
> > > >> #6  0x00007fbe2aaa8f89 in ensure_surface_for_gicon
> > > >(self=self@entry=0x562214c69740 [GtkIconHelper], style=0x562214c8f070
> > > >[GtkCssStaticStyle], dir=dir@entry=GTK_TEXT_DIR_LTR, scale=scale@entry=1,
> > > >gicon=gicon@entry=0x562214c8e9c0)
> > > >>     at ../gtk/gtkiconhelper.c:495
> > > >> #7  0x00007fbe2aaa9346 in gtk_icon_helper_load_surface
> > > >(self=self@entry=0x562214c69740 [GtkIconHelper], scale=1) at
> > > >../gtk/gtkiconhelper.c:567
> > > >> 
> > > >> For alsa differences on the working one I see:
> > > >>
> > > >---------------------------------------------------------------------------
> > > >> Node 0x02 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> > > >>   Converter: stream=0, channel=0
> > > >>   Digital: Enabled
> > > >>   Digital category: 0x0
> > > >>   IEC Coding Type: 0x0
> > > >> Node 0x03 [Pin Complex] wcaps 0x400381: Stereo Digital
> > > >>   Pincap 0x00000094: OUT Detect HDMI
> > > >>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
> > > >>     Conn = Digital, Color = Unknown
> > > >>     DefAssociation = 0xf, Sequence = 0x0
> > > >>   Pin-ctls: 0x40: OUT
> > > >>   Unsolicited: tag=00, enabled=0
> > > >>   Connection: 1
> > > >>      0x02
> > > >> Node 0x04 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> > > >>   Converter: stream=0, channel=0
> > > >>   Digital: Enabled
> > > >>   Digital category: 0x0
> > > >>   IEC Coding Type: 0x0
> > > >> Node 0x05 [Pin Complex] wcaps 0x400381: Stereo Digital
> > > >>   Pincap 0x00000094: OUT Detect HDMI
> > > >>   Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
> > > >>     Conn = Digital, Color = Unknown
> > > >>     DefAssociation = 0xf, Sequence = 0x0
> > > >>   Pin-ctls: 0x40: OUT
> > > >>   Unsolicited: tag=00, enabled=0
> > > >>   Connection: 1
> > > >>      0x04
> > > >> Node 0x06 [Audio Output] wcaps 0x221: Stereo Digital Stripe
> > > >>   Device: name="HDMI 2", type="HDMI", device=8
> > > >>   Converter: stream=1, channel=0
> > > >>   Digital: Enabled GenLevel
> > > >>   Digital category: 0x2
> > > >> 
> > > >>
> > > >---------------------------------------------------------------------------
> > > >> 
> > > >> but the broken one has both 'Digital:' without the enabled.
> > > >> Also on the broken one it's showing 'Subdevices: 1/1' on the monitor I
> > > >feed
> > > >> audio to, but 0/1 on the working kernel.
> > > >> 
> > > >> Shrug.
> > > >> I'll bisect.
> > > >> 
> > > >> Dave
> > > >> 
> > > >> -- 
> > > >>  -----Open up your eyes, open up your mind, open up your code -------   
> > > >> / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
> > > >> \        dave @ treblig.org |                               | In Hex /
> > > >>  \ _________________________|_____ http://www.treblig.org   |_______/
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
