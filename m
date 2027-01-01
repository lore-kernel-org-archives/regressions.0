Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792210;
	b=efH/Qa3f3B45EABIAPg0/kN+fuD3VuDBlTuqDF3iK+ZcVjZrVXs/W7rDjTfofJsfMdjF
	 ljsTvJEIuBV/LH/7ztUX0148ghmG9HDTszKGhmInFfHVLfdQo9K1bG7BGVdRgc48cUL4E
	 NwqhdgR8Y2+aKpf/v28jp6zSCoiF0OpxZXYIUxUBszcNBKgQG308LWL4jnptUVrtb8Vyr
	 scTBIJVfC3qlfClVqwnHqcfjvd7P5oDyvufe0fD7BsitLKXK/48IpqD7/J33PBHOkqSWa
	 Yw9wStKZGrn1WXfzxshJIPgjHqigxQqGFrUlctt22OOLgahEc7PvUiydiubZYhHhwtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
	b=TVmOnhmGsy/MPKLAq1Diyo1AS+Xx4yJjeZQSItlzBmJJrMVVhnb3DrAmlrF6iMv+Et/F
	 TAzCgZExXzT8rB3FwD2rgSaWihvDfAUkfIqZ5FC/A1Q4mOfepoGEYrjfjxej09JtOCknP
	 YSFuJte1xkE1lRmL9/iCgi1MYIjTDzoqlMSEg6Wlh+4ziD3uZrxwrxwTh3gcshzuHNq1P
	 pHIqxQaOkZ1YvC/6COrYjlP3jL5/KcMi/35A8BjZVuMP/FEVSa2EZDTXxnpud2fgdc4a7
	 8ZCKON5uroEtZbnZ/FNli59IFel1ysWrxlj4UZ0FUXzyvTfS2Wzl3ooKQf8wCapnuWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0FXjBbS;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D93606A688
	for <regressions@lists.linux.dev>; Fri,  1 Jan 2027 08:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D93606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0FXjBbS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so57898135e9.0
        for <regressions@lists.linux.dev>; Fri, 01 Jan 2027 00:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792208; x=1799397008; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=P0FXjBbSp69OxDMranWaqRSS9yT3EAP0GJ0/mqj8zQkAW0FcaPB+dh8DklMoKD0gCW
         +y3HguTM6raQQPPgXZPXzwRiwzn1aKjEzcEus/OaDcci+8p1DAS6ueOr6tb9rZEhUyW6
         aiQZ9J1PAaCuv6qxj1XnqeALl8IJED58SYLtT5EfY6rQYSDu4lDIV+Yjs8/sM/spy6hv
         rsOO4FgN/K4LMqjHwdmRyEX1tE4/u54BRtkyAFDuxO262+9DS/1gYjvzCla/5pcj5cuf
         6IHsR4O4gg9SGe4OpKKLxJj/zr+ZFbDMbVbPyM2wwyjBIEtErmjuEGBgo+RKmycqZZFp
         yQ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792208; x=1799397008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=x5Lc8YpkZrtKsS+yRDDCF5ULuzwWMXJHwXCfFxzujieHdrCuguHWklIHht3DLErTTC
         8BzKIKWnOSf0qIQmM9D1bQFgG5nkKHQysQkEqsRXA2m/SA3hthTd1FwnmkgNS6AlEP4u
         +IfFIwAGZ6kY5dIVxOff0+xJpX5F3ep4AvhgQGnUMTB/z41CzJIyhPjR3PsNU0z1ScTR
         1zdnXlWzxhZrbe/XFmZ/bE/ig0kgihlwh+NfZL3yVGvxS4E82mVnHFP/r1xkF/4KEdL3
         Uo+kg/TmndDhrIGMpimcy34KH82vrr5vP2lbJGUIcC7UZrJezUS8vsz5255bCmtknA8c
         77Vg==
X-Forwarded-Encrypted: i=1; AL+hErFGxOL2XXQboYyJbyzIjz1/cQgKDy5kNEmF4/3uWXS7/51WS+911bIVQB2ZhjQXKqOwKu2KfTrgIwP5IA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMNeGZZJGtPXFfbEnoO1dhgu3qLD0+QRmM5DVoSTgy1/I1qKmM
	hEvJcTSjL8/LcPMdqYmcj+Y1KeA+NDM0EEKYqeS67ruQCkE1bdYCSMad
X-Gm-Gg: AZFdTZfkRzaGHLFxANBNJOWLEuy3KG2WZ9kecJmRd6cwL4sM+EHKhTf+0NTHSh2mBmD
	8j6xPTy2IWIEbi7fKvQf0rzQbxr5d+EmsrSgh//+RxigF3U69b+4i0hl1kgkkeH1EPBD+Vj88XW
	778424rxKdVMUCFH/9BtEpvOUFmwgJwDjRhW/wALSrBukjXEDY9YPemYXay973IzfVqPOCMTCKw
	hCPOJNSnKurSTlvfvwp6KNB/26b+bA6bB52WEEceu89zRagJwdp2sA9MPCGgJrWb+Vsqo43ybQz
	9dtnU5cqtoaHp/loWP3esvPvhwnZ3Yy4mH2IfkDyX5SEm30w8DPFBF7Z8MZVc1X6iTL2wUdsO9b
	1YBP6CkKzQH6lv60euNX9pamHq5rVt/BPQ1ixNdyvfB1C1eY+6TCtytMynitAjFlSqQ9LOn1IgA
	qyrc9uu28EjIYc3HOiXVIU18KK77fadz7aiC5RX2K9Dx4hxe2V+CblSMU0YFaFRZuqu+9hGbugA
	rHRNKKY0AtLliM7FvJMygy5Mp9bwDDp6jOkuxxTEiMXOn5vcyfbKe5lgITr3FNecRv/aS3eHK5v
	oXRweWJIWtKv0YGeaG1VQEeY2DCzrGTd6ki+/t0vRxgSQD0+8LRVTjWx+xQC8Y43rMhifpHv11q
	xfyHno2pyJeo8fsvb0S3C/29XLpr3uxMAntyJWroLS/C5l4Xll9LlsWy+1BR9k5w0aOqnypA5C7
	M=
X-Received: by 2002:a05:600c:1d20:b0:4bd:c375:cc13 with SMTP id 5b1f17b1804b1-4bdcf8b8af8mr483892695e9.27.1798792207533;
        Fri, 01 Jan 2027 00:30:07 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm74480260f8f.38.2027.01.01.00.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:30:05 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	live-patching@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 6.1.y] ftrace: Fix BPF fexit with livepatch
Date: Fri,  1 Jan 2027 10:29:57 +0200
Message-ID: <20270101082957.105780-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Song Liu <song@kernel.org>

commit 56b3c85e153b84f27e6cff39623ba40a1ad299d3 upstream.

When livepatch is attached to the same function as bpf trampoline with
a fexit program, bpf trampoline code calls register_ftrace_direct()
twice. The first time will fail with -EAGAIN, and the second time it
will succeed. This requires register_ftrace_direct() to unregister
the address on the first attempt. Otherwise, the bpf trampoline cannot
attach. Here is an easy way to reproduce this issue:

  insmod samples/livepatch/livepatch-sample.ko
  bpftrace -e 'fexit:cmdline_proc_show {}'
  ERROR: Unable to attach probe: fexit:vmlinux:cmdline_proc_show...

Fix this by cleaning up the hash when register_ftrace_function_nolock hits
errors.

Also, move the code that resets ops->func and ops->trampoline to the error
path of register_ftrace_direct(); and add a helper function reset_direct()
in register_ftrace_direct() and unregister_ftrace_direct().

Fixes: d05cb470663a ("ftrace: Fix modification of direct_function hash while in use")
Cc: stable@vger.kernel.org # v6.6+
Reported-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Closes: https://lore.kernel.org/live-patching/c5058315a39d4615b333e485893345be@crowdstrike.com/
Cc: Steven Rostedt (Google) <rostedt@goodmis.org>
Cc: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Acked-and-tested-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Signed-off-by: Song Liu <song@kernel.org>
Reviewed-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/r/20251027175023.1521602-2-song@kernel.org
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Steven Rostedt (Google) <rostedt@goodmis.org>
[ Backport to 6.1.y: the functions are still called
  register_ftrace_direct_multi() and unregister_ftrace_direct_multi(), and
  the error path already calls remove_direct_functions_hash(). ]
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
Hi Greg and Sasha,

I ran into this while testing live patches on Debian 12, and I think
6.1.y is missing one half of a two-patch series.

6.1.160 picked up 3e9a18e1c3e9 ("ftrace: bpf: Fix IPMODIFY + DIRECT in
modify_ftrace_direct()"), but not the patch before it, which was only
marked for v6.6+. With just the one, attaching a BPF program to a live
patched function can turn ftrace off:

  WARNING: CPU: 1 PID: 577 at kernel/trace/ftrace.c:7660 arch_ftrace_ops_list_func+0x193/0x1d0

After that the live patch no longer does anything until the next reboot,
although sysfs still shows it as enabled.

As far as I can tell, modify_ftrace_direct_multi() can now return
-EAGAIN, and bpf_trampoline_update() then clears tr->fops->func while
the ops is still registered. This patch moves that reset into ftrace, to
the places where the ops really is no longer registered.

It is easy to reproduce with the livepatch selftest module:

  insmod test_klp_livepatch.ko
  bpftrace -e 'fentry:cmdline_proc_show { @a = count(); }' &
  bpftrace -e 'fexit:cmdline_proc_show { @b = count(); }' &
  cat /proc/cmdline       # shows the original text again

I saw it on 4 out of 4 boots with Debian's 6.1.0-59 (6.1.195). One of
them also crashed with a NULL pointer dereference in
bpf_trampoline_update() when I disabled the live patch afterwards.
Without a live patch, the same two programs were fine in 3 boots.

The latest 6.1.197 (Debian's config, cut down to the modules my VM
needs) shows the same: the live patch was lost on 4 out of 4 boots, and 3 of them also hit a NULL pointer
dereference. With this patch on top, 4 out of 4 boots were fine: no
warnings, and the live patch stayed in force the whole time.

Song, Jiri, could you please check that I got the backport right? There
are two small differences: 6.1 still has the _multi names, and it already
removes the hash entries when the registration fails, so that part of the
patch is smaller.

Thanks a lot for your time, and happy new year!

Seke

 kernel/bpf/trampoline.c |  4 ----
 kernel/trace/ftrace.c   | 19 +++++++++++++------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index b509357..bb5af4c 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -496,10 +496,6 @@ again:
 		 * BPF_TRAMP_F_SHARE_IPMODIFY is set, we can generate the
 		 * trampoline again, and retry register.
 		 */
-		/* reset fops->func and fops->trampoline for re-register */
-		tr->fops->func = NULL;
-		tr->fops->trampoline = 0;
-
 		/* reset im->image memory attr for arch_prepare_bpf_trampoline */
 		set_memory_nx((long)im->image, 1);
 		set_memory_rw((long)im->image, 1);
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 2369a91..01fa120 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5668,6 +5668,17 @@ static void remove_direct_functions_hash(struct ftrace_hash *hash, unsigned long
 	}
 }
 
+static void reset_direct(struct ftrace_ops *ops, unsigned long addr)
+{
+	struct ftrace_hash *hash = ops->func_hash->filter_hash;
+
+	remove_direct_functions_hash(hash, addr);
+
+	/* cleanup for possible another register call */
+	ops->func = NULL;
+	ops->trampoline = 0;
+}
+
 /**
  * register_ftrace_direct_multi - Call a custom trampoline directly
  * for multiple functions registered in @ops
@@ -5737,7 +5748,7 @@ int register_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
  out_remove:
 	if (err)
-		remove_direct_functions_hash(hash, addr);
+		reset_direct(ops, addr);
 
  out_unlock:
 	mutex_unlock(&direct_mutex);
@@ -5765,7 +5776,6 @@ EXPORT_SYMBOL_GPL(register_ftrace_direct_multi);
  */
 int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 {
-	struct ftrace_hash *hash = ops->func_hash->filter_hash;
 	int err;
 
 	if (check_direct_multi(ops))
@@ -5775,12 +5785,9 @@ int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
 	mutex_lock(&direct_mutex);
 	err = unregister_ftrace_function(ops);
-	remove_direct_functions_hash(hash, addr);
+	reset_direct(ops, addr);
 	mutex_unlock(&direct_mutex);
 
-	/* cleanup for possible another register call */
-	ops->func = NULL;
-	ops->trampoline = 0;
 	return err;
 }
 EXPORT_SYMBOL_GPL(unregister_ftrace_direct_multi);
-- 
2.51.0.windows.1

