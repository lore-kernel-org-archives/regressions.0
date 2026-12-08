Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734713;
	b=CpoB2xdvIkcZYoMP9yK+NGNg2JLj0Dr/T3pjzUXNl2ppJVhIqMUtOeWSXYJtTh2CH65U
	 jpNGKG26v7pWFj72OWTgK/AasjMJciwxsQy2WxMbRmaWKx/gyfN9AaN6URJv3bJ4Jb7kI
	 eNI1QoNdloZlMoGbEXMcarAXJZ7NT73qLZk3ZN8iTC7jIi7IR8oWp7NPOD1nz9HtkclQ9
	 qP9NeV6qOkZuI+5kcORG8ROFOkvFq1bLHJxn/EymbIahKP8zgxXdycZruytj89MJCrh8D
	 0vgGw8WyW/1krwpB1pfK9gKfoXljhM95Sf07M1cuL7kZcJm5FSD+imf/Llw+ujM+/8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
	b=PJLwReqnAmi+AqJq7My026PhO61VaBB0PeOHmETmdKxbuKgRh0IAghqtmKUHmh4lVFUb
	 WY4RcBCEknNEfNWSv1Hcz/mQmxj3Yrb9otNLnRb9/PntM2Z5PV+u+C/Hhsblt3NxdIzpM
	 GDDeQTa+ph6j/J9puGBNUlmYaGrBZZdZ94JOTe2q6GLBqyA4fTWTPNmcXcerHbhueuucl
	 SLQDIoXnVbRolSiWgUn0UpAPK/kToo9O0L5MphuDAgrPyR2dljzoeXi5Y9iEKJbxmIZ4U
	 qZoQ7SRmBJT6MI98QD5OQy5gB4bgafrXF3cLZYqcPxNTIFRaxoJGygpqlIuSiVO6BeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ognk5YfH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F38606A330
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 12:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F38606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ognk5YfH
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1279974e87.3
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 04:58:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796734711; cv=none;
        d=google.com; s=arc-20260327;
        b=ZKvu3TblVWfErnlvXuhw7WwyaFmDjaWx4mgy4hZc7JJ9Njl4uGNngI9zgY/k7pFrI7
         SIcKtuqpZQvMPsWh5lwBSFj+3afTKrjBE+9ThG+tR2fM6OVB/62JhJLipcS+Pnpw69Xp
         YdQLCelTaJSNnkXvrIh6OXMmZE08UK9G11knPfaWFXooSmckp432Fhx0NQiZIaa6jihk
         QR86nfvg+/7OLpCj6eUJDmcMOHWDdCR1sTJA4XR7fZSIpenIXT/FD6Bii7KX5UovITZ/
         r0ju0fMjxb84QNvTL3DVEqmVZrevsn5btCUIAWqcFNZPokxA1di74pYxqH2AZURsPEhU
         SrFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        fh=nQGApZ+O46/IR+s1tKOhPBW407AqDSZt3dYBHf32EFU=;
        b=h0tie6Bu438rZWrVu/3OQeIxtiBDzzAqf17bFx5SAQoHc16+hVSdG4+rAQJQDEcgCa
         ESmjIT3feJz6QRkNsoZcP5Z/49/AxDQyyEHQq1jOwWa/G6aiz9xyBOXIO9ev73ykYPCF
         4CnLNak7hMBYY9cPbQ4p9gkV8aplIXTWXlodCSYv6awTim4xp4+8LF9LVT6nVr50JxjU
         LrfBN+O2REQ3wYA1JFT0RME7Mjy9vx/xC/RUIS1aKLNqDxGh07WE43OGot3zt95tZCCH
         S+vxLC7mH9tTd0uQBCnQ8CP4Wr9XrUPcJhzo7u41KoEXEeRA6X0HITeafpWcmxMNV2TB
         uZNg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734711; x=1797339511; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        b=Ognk5YfH62gXQY+2pyDACBWyefeSt6++oWXjbBJHakJqcPXAEDoaOC74Toqq2T9UVa
         bPn6W1WCMv2Jgx42XRVmLbnw0RozdUfWN71r+3UUZgZ5b1bl1y3mIwQLojlxN42/ejRk
         IyAJ7LWWOrkSaOeHDIIXEY1q3xra83mwp7OttwFncovcvGfQvmio9rd0x2jFt0s/4jBG
         eugGrLlVUCXHg7PvlEFAIAWhEvjg5vjQz6gVANT4NVTktk01fUNuGdtc3FPMIANwLIjr
         HZrpVhftzNjCe2zc8M2y5NhhrpELNNlBCldWlg1GZlnOvtkXnwBruWbJEM8YUSZ4SCwn
         p0Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        b=hVVJHdpxXa2P8YjaWX3Um42aNxyBJ03o9pHrcBGGlgmonoWryw2kXu4tdxoZzPbQMA
         8h/OT6tYqzNn+jkNK3M6m4TOVyxccWQPI4b8i9XbwTsm3KvJsx6rJmVpyVpSX/sKaWtt
         jxyz6DJCTOmWtA9MC6YeDcsJdNUK0CTd1x7/4VyLSLJGaQEB7mdbAyXtuztGheNjNh7D
         kqq26rByXA1IUQmPRRROTi7Iul7+yX9RwYoHMFS4EN1oQQZzoPgN5C22WKAGWhgZe/oQ
         PiJ539VN6MJFiuLCkkSJxbOiH+759kq6YFNT8UUR5t8RzmIoGcgZ3GeiBGGrIFYmjGrp
         as4g==
X-Forwarded-Encrypted: i=1; AL+hErH9mC2/M9Ftyg5eRbTUlUv5beCfr3daiuza7tLPiKA4M0g48mdpMezjtb8X61jE6mdWVHhMiwzDOK7D4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE8Chya5T3F91Sg+t+XEtCFMLjzIVD4ypBUBLL7Pq66iHb2GJFa
	bdiFHEz4dSTWCsftyxOCYsX6GM908MFfHg/LmmZM8qqgNb1LOiFDIQKXsHoPtwD/KrmPE+EKoXp
	osVEjYqsUIUnDlt19QMrgFikczVL2uuA=
X-Gm-Gg: AZFdTZeXdtCS76s7REUOAW4WV6EGdolqO/fmX0GbYnNSN1n95q3M1w3S/820640U+JS
	Iv72Vz18QAVMI9J4hVLkc2MhMwzVBJIFEMV0bio709GO6TuUyl3P8UMMayV22hDjpgR21pzOxSp
	jYgutuTuhXX4r0Pri45ek9JrByngsBBtf65udhAwHZlRdkwWsmgHhUbhCjBGpXWvd88leRfjcgu
	/98A6rNHN5qxC0WQxWosWuvdHYdi44aQ3SOt7Ra2kUxwlHe2avB0Y/C9nxC8wFrzqtJ6Ni0dunF
	sOwoCDluAGi8Ks/iI6UNC70YgkAkL42vDAV4gIvgWmOHmKE56DBebyHBy6hb8b4kwiq6rVpgE06
	1rCXXDV5n8gSj11ZxjG4nXV52gSQ6AZvBDB7oXnCswOtDxvSHuUJXjcIFiyO9dOm8jK1UjujHsx
	tujq1+L0TbHRad3KMeZWDwFt5vpDdxMKH9RD/vZf0PdMEdAtJy
X-Received: by 2002:a05:6512:4024:b0:5c3:9bc4:366e with SMTP id
 2adb3069b0e04-5c39bc43a66mr1686601e87.65.1796734710957; Tue, 08 Dec 2026
 04:58:30 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Matthias Bertschy <matthias.bertschy@gmail.com>
Date: Tue, 8 Dec 2026 13:58:20 +0100
X-Gm-Features: Aa3M54pnmwH7quUVlPdYzPciH5E-hIye1R_QHZc6QL26CwgPh4cmRg6NrmOeq2w
Message-ID: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
Subject: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints only
 run on CPUs with a perf event
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mykyta Yatsenko <yatsenko@meta.com>, linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

Since v7.1.6, a BPF program attached to a syscall enter tracepoint
(PERF_TYPE_TRACEPOINT + PERF_EVENT_IOC_SET_BPF) no longer runs for
syscalls on CPUs where that tracepoint has no perf event, when the
syscall's enter event reads user memory (execve, openat, ...).

Tools that attach through perf_event_open(pid=-1, cpu=0), as
cilium/ebpf does for every tracepoint, now see these syscalls only on
CPU 0. The exit tracepoints are not affected.

#regzbot introduced: be94a3a77e7e

Cause
-----

The 7.1.y backport of 2c2b322acdcc ("tracing: perf: Fix stale head for
perf syscall tracing"), be94a3a77e7e, added this to perf_syscall_enter(),
inside the "if (mayfault)" block:

/* The above may have caused a migration */
head = this_cpu_ptr(sys_data->enter_event->perf_events);
if (hlist_empty(head))
return;

In mainline the same check comes after the BPF program has run:
57918341dd19 ("bpf: Add sleepable support for classic tracepoint
programs") had already moved perf_call_bpf_enter() in front of every
hlist_empty() check. linux-7.1.y does not have 57918341dd19, so the
new early return skips perf_call_bpf_enter() whenever the current CPU
has no perf event for the tracepoint, even though a BPF program is
attached (valid_prog_array is true).

perf_syscall_exit() has no such block, so exit programs still run on
every CPU.

I checked perf_syscall_enter() in the published trees:

  mainline, v6.19, v7.0, v7.1               OK
  linux-7.1.y v7.1.1 .. v7.1.5              OK
  linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
  linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)

Reproducer
----------

The attached tp_cpu_repro.c (no libbpf, no clang) loads two tracepoint
programs that each increment a per-CPU counter. It attaches them to
syscalls/sys_enter_execve and syscalls/sys_exit_execve with
perf_event_open(pid=-1, cpu=<C>), runs 50 execve() of /bin/true pinned
to each CPU and prints both counters per CPU.

  $ cc -O2 -Wall -o tp_cpu_repro tp_cpu_repro.c
  $ sudo ./tp_cpu_repro 0 50
  kernel 7.1.13+parrot7-amd64, 24 CPUs, perf event opened on cpu 0, 50
execve per CPU
  cpu      enter     exit
  0           50       50
  1            0       50   <-- enter missed
  2            0       50   <-- enter missed
  [... same for CPUs 3-22 ...]
  23           0       50   <-- enter missed
  BUG: enter program missed execs on 23 of 24 CPUs

With the perf event on CPU 7 instead, the enter program runs on CPU 7
only. CPU 0 also counts in my run, because another tool on that host
holds a perf event on the same tracepoint on CPU 0.

Opening one more perf event on sys_enter_execve, with no BPF program,
on CPU 5 (EXTRA_CPU=5) makes the enter program run on CPU 5 as well:

  $ sudo EXTRA_CPU=5 ./tp_cpu_repro 7 50
  cpu      enter     exit
  0           50       50
  5           50       50
  7           50       50
  (0 on every other CPU)

The expected result, and what I would expect from v7.1.5, is
enter == exit == 50 on every CPU. Note: I have not booted v7.1.5
myself. That comes from reading the source of each tag.

Impact
------

Inspektor Gadget records exec arguments at sys_enter_execve to detect
new containers through its fanotify container hook. On affected kernels
that only works when the runtime's "runc create" happens to run on
CPU 0, so most new containers go undetected, and nothing reports the
loss. Every tool that keeps state from a syscall enter tracepoint (exec
and open tracers, for example) loses events from the other CPUs the
same way.

Possible fixes
--------------

Either drop the early return from the mayfault block in 7.1.y, keeping
the existing "if (!valid_prog_array && hlist_empty(head))" check after
it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.

Thanks,
Matthias Bertschy
