Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736386;
	b=t4ZKC9nvqGJaZ+32mOjPkG7iPrhdVfnOTDbqpfrX1uiA6ZAt44f8dDE3urjbKoUDGGKD
	 sTmkowte/B40zRrXNs/sdhBDRTc54HScZ5i4KVuhENLsytk3xP5Nxa5QFbCRV/hHSbSO8
	 8JVgPiOLs0R7swkIhqiolqPZAw60jtZRAmj90/GfonuP+lLJIn/UF6TTquAL3Hi/Hiqoh
	 v64lBj9cvUTUFLB1t1ZtXHyxdUhvzryJbrqRvPTqgk7SEqmh0jO6+nEaI8EWji0l9wNZH
	 cidLSw0yRi6H2/glYbDDCEMnJ0f28DWtV6zlro8JkmSgEdu0TlPd2EWVAax3+BidawA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
	b=ybt5Y/KPh5kptY4qf87PkaMowCfidECkzQjQEnD85u9nj2T1B3nB/hPz1Nk9o9iBMbop
	 zjbABhAkio6R+TIUwFiXSnQlr4a1IrhYYubDWkB34YgMZKdfE4X22QOj9og+O8j03Ormx
	 IiNJADOmFM6MZKrNESyLWMjB3hiBvSHwsCAMp+o36rmOTPThNU8nugLj6DKa2+uAdxAPk
	 J1C6oftBI5cI12yjz5TI0EVsVAN0DUEEG3rdNB1gI1wAuOOrbrJem49D0OnzBkczK32wx
	 Yv2/C+Ph7StL6d5ceNR3SUoqOMprJLZfZ0ql1uakc6BUdHH05Ezvt+hrfsgtn+HQbzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P60JIN9m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25923606A32F
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 13:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25923606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P60JIN9m
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so1741452e87.2
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 05:26:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736384; cv=none;
        d=google.com; s=arc-20260327;
        b=YNuczy8AuKUCQCXKOGBUHmYgxexSWOtVkEtek+RbH1tCV+V0unjE431yp8jP0BFeh6
         9CXDW/6X/Vg9a6aaAxx2npHpDXQDyIjn6pInz6WQIqUEX3kuHSObaHesLgR1sSRUXhgW
         GVbPvwCCJ1Ib0wlE+ZKio8YFbhnnfqyFM1EMeRPVmXhPtxgN4eelel+fy8u4AG98Kyuo
         eHnMQSnQqEFw8eN+TmBP5ZZ1cSWekJDCiVYBSwyQ5YDkz1266HbPjBpyG81ZPK1LKBwn
         HTKavRDB+lZlXVVQ+03HfQaOf0o/OFx5pom1/3KQJJdJ+Xscqw2K51/y+YM6A5qKsUco
         U6gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        fh=GOTyeezkny4JyKtY5Q0n6eOMTfVpdBuo6nQzpucM6Ig=;
        b=iK8kG2Uz+1H/CZukhxMOM7ExJgtJMIhJd8JESBOj7zVzMWP4AAwEW6o3+IBbS0Ywwb
         0rsYFsDswn3Y29hhGEy39kPci5kNyOpdbrbnuS3Y8C/v9SFrWUuIol/rg+fu/iYcPb8N
         cB4CqJTnvVB1gp6B8InWV7cF9L2d+8Ma2At6CC0Ip/ne/kj934nCzejY76szj5ZGFl5m
         iNKTU1+DoHXNR8Q1cjVH//JVltfrbcOHr0wsAqnmLUiiU0mmr4ORo+dGrJyv2RRW7OyT
         WBWfklcPM4DmdVnA6zmM/gnk7bbo/LIjIyKfD1xIsmD2VCgJJUnydQkdDttuhvHyaqir
         35DQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736384; x=1797341184; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        b=P60JIN9mBoKrynw+sFR4ur7G/+y6zxfkC31134Zi5Xj6kgRa0XObptbJn6kimDlz2k
         qt6/BEqc3g2upH1Pj7KapKCbFPhHs0ITcL+zhVmLa82AOjWDG9Ir7ZDWP5Uz6FrhX2gM
         OdmCv1eOfYGkv1jYtxr02mluz9ZpgAEEZgaHbYRFE1z7hqjSmZLJ0glHuQHLhn3cTsKm
         fYrNTBkd4i5mgTDXqka12xz5lwbOOTPfD4JmfpKt2dtn3ei3VUnAPwnu/yr0uVcATfQd
         f8WE8nsEQ58cxrYQ1eVQFSdhCpGeN1+g0nz8lIwNbVW9H9M7sKOJ9/5fLGIhKfgm61uD
         hPJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736384; x=1797341184;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        b=mXS/yJDrWSug9UxEgWzwx659SeWGomVnkY6tMDmr18jUmHgqJeAoEBRWTigPoEzNXV
         oPRokayl1qwMSk5mLQZwRu56iesO2faLVQR2C9C+rdzFQ0iKxPo5HjWod5vbNY7rxY/Z
         GRoszB5TLx6He7MsTihs6CnTn3r1YsgbR6EAQZ2ULCcUpWIdtCL3B+EoGrN94Dm9558D
         ynNXiFCGT58LRjgb7gUJg3du8yPff8g8P3f39pAAMdcVXRkaPklMlhiODlHGeWpm8gGC
         HxBFsBISU6jJ3PBE7tGU4b6tquAR6b8Uxd0twE3oRPbiclTRTfu52k1JulAXTNx3MTWQ
         yESQ==
X-Forwarded-Encrypted: i=1; AL+hErF6W9hhwmBlZJ47/gSQUnfTzJRVtn/qXAMNftyPkbrPeWhCF/kNpoVaHywTzF6roZgbk7Pi34tw8o9E8g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCNIHkELU54MZdiWa1wvFgGTfU2v9sHd+OD+Pt9YyEL8WZz6hv
	meE0CwGGvjHYSyu0vmPbkLQFSzfjMEJ4ZjONEEUv/GXw2+NY3bk0Ac87WVEnTFQPr87YvvkTfq+
	WeQlel6ANJyfSTieZSUxOUDnb/xO/+sQWiNcGgEQ=
X-Gm-Gg: AZFdTZcaSxLS31ke2SsJJHKvUbltkcY/wThkm3hIk4AOHd+cTUPn2fLZU2bztwvDiLB
	h6YRH2/mlXhlpV8eM9ZgJMJ1/OD92VvizInwbXklF3K9JjrV+mcnzuoowfqGvH2/HksIPmLRMIQ
	aTxNpAMnjDN8BIqcnZcUMXzxdsYSgOtsU/shpW0cGQUGvQff2E+3QCncvv+qGHblXvpiaj4nr9G
	+/NHb2At7hODiBjU8wXUowa2wiQ3MoTMGKmltdK2fxQmn9UyTTW2vU6g6BExnig+tiQr5XXtMee
	Sbzc+TqwIpJRxOjcORnhjFCCyH9gV4pfZ4iKu8VzBp6BVLoM9l3gGZ5hj0EFyMUnA95ZOrn24Il
	4BjdpJqBosHogjLdbDyFzKygRVBweN+h7iCoxmZzt+EC7yfdPcqCPAg/cgxDDWwbPQccMngWTvi
	UMPxc4mif+0QiL0CIb6+mngn325FFj61cFNUWKZCEw0bGMNNA7
X-Received: by 2002:a05:6512:3b1f:b0:5c3:a326:5e80 with SMTP id
 2adb3069b0e04-5c3a32660admr1516790e87.4.1796736383904; Tue, 08 Dec 2026
 05:26:23 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
 <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info>
In-Reply-To: <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info>
From: Matthias Bertschy <matthias.bertschy@gmail.com>
Date: Tue, 8 Dec 2026 14:26:12 +0100
X-Gm-Features: Aa3M54rMARFsHDc_WqCl1MIQe1aO5SWD-kmYVLjcsJvnC2qU-ybpG6BNc6nQ-tk
Message-ID: <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: stable@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Mykyta Yatsenko <yatsenko@meta.com>, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You're right, sorry for the noise. I hit this on a distribution kernel
(Parrot, 7.1.13-based) and only checked that 7.1.y upstream carries the
same code, not that 7.1.y is still maintained. Mainline and the
maintained stable/longterm trees order the BPF call before the
hlist_empty() check, so they are not affected.

I'll report it to the distribution instead.

#regzbot resolved: only in EOL 7.1.y; reported to the distribution

On Tue, Dec 8, 2026 at 2:21=E2=80=AFPM Thorsten Leemhuis
<regressions@leemhuis.info> wrote:
>
> On 12/8/26 13:58, Matthias Bertschy wrote:
> >
> > Since v7.1.6, a BPF program attached to a syscall enter tracepoint
> > (PERF_TYPE_TRACEPOINT + PERF_EVENT_IOC_SET_BPF) no longer runs for
> > syscalls on CPUs where that tracepoint has no perf event, when the
> > syscall's enter event reads user memory (execve, openat, ...).
> >
> > Tools that attach through perf_event_open(pid=3D-1, cpu=3D0), as
> > cilium/ebpf does for every tracepoint, now see these syscalls only on
> > CPU 0. The exit tracepoints are not affected.
> >
> > #regzbot introduced: be94a3a77e7e
> >
> > Cause
> > -----
> >
> > The 7.1.y backport of 2c2b322acdcc ("tracing: perf: Fix stale head for
> > perf syscall tracing"), be94a3a77e7e, added this to perf_syscall_enter(=
),
> > inside the "if (mayfault)" block:
>
> Help me out here please, as I seem to miss something: why do you care
> about 7.1.y? It's EOL upstream for months now. If you are using a
> downstream vendor kernel based on it, you have to report the problem to
> the vendor.
>
> Ciao, Thorsten
>
> > /* The above may have caused a migration */
> > head =3D this_cpu_ptr(sys_data->enter_event->perf_events);
> > if (hlist_empty(head))
> > return;
> >
> > In mainline the same check comes after the BPF program has run:
> > 57918341dd19 ("bpf: Add sleepable support for classic tracepoint
> > programs") had already moved perf_call_bpf_enter() in front of every
> > hlist_empty() check. linux-7.1.y does not have 57918341dd19, so the
> > new early return skips perf_call_bpf_enter() whenever the current CPU
> > has no perf event for the tracepoint, even though a BPF program is
> > attached (valid_prog_array is true).
> >
> > perf_syscall_exit() has no such block, so exit programs still run on
> > every CPU.
> >
> > I checked perf_syscall_enter() in the published trees:
> >
> >   mainline, v6.19, v7.0, v7.1               OK
> >   linux-7.1.y v7.1.1 .. v7.1.5              OK
> >   linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
> >   linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)
> >
> > Reproducer
> > ----------
> >
> > The attached tp_cpu_repro.c (no libbpf, no clang) loads two tracepoint
> > programs that each increment a per-CPU counter. It attaches them to
> > syscalls/sys_enter_execve and syscalls/sys_exit_execve with
> > perf_event_open(pid=3D-1, cpu=3D<C>), runs 50 execve() of /bin/true pin=
ned
> > to each CPU and prints both counters per CPU.
> >
> >   $ cc -O2 -Wall -o tp_cpu_repro tp_cpu_repro.c
> >   $ sudo ./tp_cpu_repro 0 50
> >   kernel 7.1.13+parrot7-amd64, 24 CPUs, perf event opened on cpu 0, 50
> > execve per CPU
> >   cpu      enter     exit
> >   0           50       50
> >   1            0       50   <-- enter missed
> >   2            0       50   <-- enter missed
> >   [... same for CPUs 3-22 ...]
> >   23           0       50   <-- enter missed
> >   BUG: enter program missed execs on 23 of 24 CPUs
> >
> > With the perf event on CPU 7 instead, the enter program runs on CPU 7
> > only. CPU 0 also counts in my run, because another tool on that host
> > holds a perf event on the same tracepoint on CPU 0.
> >
> > Opening one more perf event on sys_enter_execve, with no BPF program,
> > on CPU 5 (EXTRA_CPU=3D5) makes the enter program run on CPU 5 as well:
> >
> >   $ sudo EXTRA_CPU=3D5 ./tp_cpu_repro 7 50
> >   cpu      enter     exit
> >   0           50       50
> >   5           50       50
> >   7           50       50
> >   (0 on every other CPU)
> >
> > The expected result, and what I would expect from v7.1.5, is
> > enter =3D=3D exit =3D=3D 50 on every CPU. Note: I have not booted v7.1.=
5
> > myself. That comes from reading the source of each tag.
> >
> > Impact
> > ------
> >
> > Inspektor Gadget records exec arguments at sys_enter_execve to detect
> > new containers through its fanotify container hook. On affected kernels
> > that only works when the runtime's "runc create" happens to run on
> > CPU 0, so most new containers go undetected, and nothing reports the
> > loss. Every tool that keeps state from a syscall enter tracepoint (exec
> > and open tracers, for example) loses events from the other CPUs the
> > same way.
> >
> > Possible fixes
> > --------------
> >
> > Either drop the early return from the mayfault block in 7.1.y, keeping
> > the existing "if (!valid_prog_array && hlist_empty(head))" check after
> > it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.
> >
> > Thanks,
> > Matthias Bertschy
>
