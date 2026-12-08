Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736075;
	b=zxkR6m1EIVBczqWehK1ig13izIHTqvTLBmNCdH48UI9hJKhdnyn//Ylj3++6Tzxi3fAt
	 I4PZAj6CdA2+2vV7k+ukiqQkAiVVn8ByyEbbx92qsKX+vy5iL7CKhgwUbuaHfbtJ+84DN
	 WRj1o4KJdmzWUxWf63k4qwKFFizAabazPri/3z6I/yHbPvf4FrTHtXz9KdEj/Ofye5dn1
	 vTgzegp1WE+4k5GN3nwyyagl/nBstFb/hQWSari16Wq5jbNIJE6Wr+771uBcuPhCTtNq0
	 V4yJe9OGv1VhycrwOauosYLQVAlo/eUNfo4HgkmU2ob/RfzbvP36BQD/jP5UmHPMNEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=IvJ8irSEy9H6JN0FHm9tpOnAijqhSdRMDWROEDEIUOk=;
	b=oawdDW8TyWUoQed7slS3FPiflViKloOhTESdukY2UNZohsy0qd7r4HZ73YZrmB3kgDTZ
	 XGrD8eszV7vN9f5p3MAVLGalTMAbC1Y9+D4RohxDl930AIfpi/Z0aN3m8p5+XDVV7SsTB
	 DS5qqZazB69kkU8aVcubo8olIFTHmIkRbk7QFuiaDE1uatBjTlruSRiHgoKpk4hua824v
	 29CXRl5kaDSG38CAPL5yNjiVpRoKccQSBgxQuO+ZQfiB/dbF5JHad/fYwSeFlhLAOtKnZ
	 xhFhiuROaBtlsStH5dr86WOjlYAcPuJXUyinsj8YLprA1OEqMvcYIUz7JYoTi4x6/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=At0pwiIb;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA81606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 13:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=At0pwiIb
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jkKMd4L2pz95mj;
	Tue,  8 Dec 2026 14:20:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796736013;
	bh=U9Wra+WMLtqTDfAETMlHcAG9wnwmqitiIJjqJ0K4K3Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=At0pwiIbxp/YgzQKYmIEvnRjTqyC3EjYwpHMorsmA+c6xAzpkKwRVf/uGe1goSYCX
	 pXCRg3LkBw4SipgLXGPUhQbuHT+QCuCaHHIEwdl64aUmGXtZpBEfJmWZHHaOnGP/xT
	 s3vk+vZNc6YE//5lhKunwvNJkEJ+aLCrEatRwCqDWp94MUV2YGPHZrkz8yavmmfxJi
	 7YQP3iozMjkaYbJ/pqyVOOFFPmji4j0XWNPqEZhXqBh9zfrqA3EtWfR65wlf1XsDpj
	 9qk90CwkpEVDu2y62i1jnBCAkQ1w2QDFTl4JKgefywGm6kxuGICWw0I5Yi4jjHusCA
	 dGUCegd6PLx6w==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jkKMd3WHmz7x7y;
	Tue,  8 Dec 2026 14:20:13 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jkKMc49wCz8svH;
	Tue,  8 Dec 2026 14:20:12 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 99A905F9F4;
	Tue,  8 Dec 2026 14:20:07 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info>
Date: Tue, 8 Dec 2026 14:20:06 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
To: Matthias Bertschy <matthias.bertschy@gmail.com>, stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mykyta Yatsenko <yatsenko@meta.com>, linux-trace-kernel@vger.kernel.org,
 bpf@vger.kernel.org, regressions@lists.linux.dev
References: 
 <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179673600798.2485745.11957585336496969721@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 99A905F9F4
X-NC-CID: ZCajYs9yp5Xs/Z2o3WMxrFHLaOYpGXOnZf10GM6ve/mgHGN9SKE=

On 12/8/26 13:58, Matthias Bertschy wrote:
> 
> Since v7.1.6, a BPF program attached to a syscall enter tracepoint
> (PERF_TYPE_TRACEPOINT + PERF_EVENT_IOC_SET_BPF) no longer runs for
> syscalls on CPUs where that tracepoint has no perf event, when the
> syscall's enter event reads user memory (execve, openat, ...).
> 
> Tools that attach through perf_event_open(pid=-1, cpu=0), as
> cilium/ebpf does for every tracepoint, now see these syscalls only on
> CPU 0. The exit tracepoints are not affected.
> 
> #regzbot introduced: be94a3a77e7e
> 
> Cause
> -----
> 
> The 7.1.y backport of 2c2b322acdcc ("tracing: perf: Fix stale head for
> perf syscall tracing"), be94a3a77e7e, added this to perf_syscall_enter(),
> inside the "if (mayfault)" block:

Help me out here please, as I seem to miss something: why do you care
about 7.1.y? It's EOL upstream for months now. If you are using a
downstream vendor kernel based on it, you have to report the problem to
the vendor.

Ciao, Thorsten

> /* The above may have caused a migration */
> head = this_cpu_ptr(sys_data->enter_event->perf_events);
> if (hlist_empty(head))
> return;
> 
> In mainline the same check comes after the BPF program has run:
> 57918341dd19 ("bpf: Add sleepable support for classic tracepoint
> programs") had already moved perf_call_bpf_enter() in front of every
> hlist_empty() check. linux-7.1.y does not have 57918341dd19, so the
> new early return skips perf_call_bpf_enter() whenever the current CPU
> has no perf event for the tracepoint, even though a BPF program is
> attached (valid_prog_array is true).
> 
> perf_syscall_exit() has no such block, so exit programs still run on
> every CPU.
> 
> I checked perf_syscall_enter() in the published trees:
> 
>   mainline, v6.19, v7.0, v7.1               OK
>   linux-7.1.y v7.1.1 .. v7.1.5              OK
>   linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
>   linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)
> 
> Reproducer
> ----------
> 
> The attached tp_cpu_repro.c (no libbpf, no clang) loads two tracepoint
> programs that each increment a per-CPU counter. It attaches them to
> syscalls/sys_enter_execve and syscalls/sys_exit_execve with
> perf_event_open(pid=-1, cpu=<C>), runs 50 execve() of /bin/true pinned
> to each CPU and prints both counters per CPU.
> 
>   $ cc -O2 -Wall -o tp_cpu_repro tp_cpu_repro.c
>   $ sudo ./tp_cpu_repro 0 50
>   kernel 7.1.13+parrot7-amd64, 24 CPUs, perf event opened on cpu 0, 50
> execve per CPU
>   cpu      enter     exit
>   0           50       50
>   1            0       50   <-- enter missed
>   2            0       50   <-- enter missed
>   [... same for CPUs 3-22 ...]
>   23           0       50   <-- enter missed
>   BUG: enter program missed execs on 23 of 24 CPUs
> 
> With the perf event on CPU 7 instead, the enter program runs on CPU 7
> only. CPU 0 also counts in my run, because another tool on that host
> holds a perf event on the same tracepoint on CPU 0.
> 
> Opening one more perf event on sys_enter_execve, with no BPF program,
> on CPU 5 (EXTRA_CPU=5) makes the enter program run on CPU 5 as well:
> 
>   $ sudo EXTRA_CPU=5 ./tp_cpu_repro 7 50
>   cpu      enter     exit
>   0           50       50
>   5           50       50
>   7           50       50
>   (0 on every other CPU)
> 
> The expected result, and what I would expect from v7.1.5, is
> enter == exit == 50 on every CPU. Note: I have not booted v7.1.5
> myself. That comes from reading the source of each tag.
> 
> Impact
> ------
> 
> Inspektor Gadget records exec arguments at sys_enter_execve to detect
> new containers through its fanotify container hook. On affected kernels
> that only works when the runtime's "runc create" happens to run on
> CPU 0, so most new containers go undetected, and nothing reports the
> loss. Every tool that keeps state from a syscall enter tracepoint (exec
> and open tracers, for example) loses events from the other CPUs the
> same way.
> 
> Possible fixes
> --------------
> 
> Either drop the early return from the mayfault block in 7.1.y, keeping
> the existing "if (!valid_prog_array && hlist_empty(head))" check after
> it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.
> 
> Thanks,
> Matthias Bertschy

