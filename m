Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797380909;
	b=t8/N2i6hxIRHwDCGFhhPYsgUmhMs8fI2srwH9pCfOstl5ofj+H+vp9NvIt72utaurzS0
	 CNdHCk1R5Lid1LJ0JNkKNOivDkNtQ9GjrPyPJaclEzovDeNiDc1CH64xDXKAxrfO15wKQ
	 GWetg6e2NWSc1Xx0Do82DA8Qn/ucL9EJQ2OiqrTHWlO27qd8qZusbatFDJuEIogY2aOtc
	 2zwuxKanledUhhyroT2evCUnySmA2AY+CZ4Pmrxfw0ico6vvU+R4KQZkjRaVnl9ZJM6yd
	 BkRLcx/SOUUnr4IBf6SDWybl93bg4xUTAFyzvIq6gXPKcuYj3vvQUCfNVYTgjTk+YNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=caGMaZLRNxC2lFoAhuSU7MPm00YR/5/90KvWGykDqU0=;
	b=v+5/db7EHIoHrh6CRruu0CNPcYoFWMLfC/LM+bNxEWzdCnQKOOOW9MiLIKfJXLw8rI3w
	 a7FbDODepONdsW1mwkSUgwbFHBHNyv2NQ0Les5pqUUh6YB2kLW9rO1YbpeQtQoDsempS4
	 yQBvRPV0p5sArI5AJJyhXMAfcUR9jBo8su7SNILTSvcckaFmr/MEOGmUuPq1LzPFSJWhm
	 XVQaW5QupkdHCjtxqAl7G2ji/AwqJt73qGxe3KwLEYyzLOhkvTsIno61vgdYwJYL2rgFx
	 /ghbA4eiFJ9mLkHlcLyzDwWIwYgQWvwCBIbFYuElaEac4CwMWCMLdG5L56yf2k3NLTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWyFC299;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00A1606A32C
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 00:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00A1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWyFC299
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921cf98f9e4so7360436d6.3
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 16:28:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797380908; cv=none;
        d=google.com; s=arc-20260327;
        b=TpTdOHl/g2HTf84sUcxE0CvWM7GP+XYGjxOqYIsTFY+/j6efjfYvjdRH5vVIs+OpbR
         pqSRZUUyrn5hpp7mgP0QcyfPpZkZUr2oQ+CETvG+d7NLNiQQPyIFxkfeC7qWqkpfMOOX
         mZwPrB3tsTAkhfYFCSHCR7rWj18TmyLq5MaNvHwyvhfYofNJUT8F0fiN0xUSc3tbirB4
         nDvtiWITP394JXKhF0lrXdx5tnpeGuJLULZnbeP3KWTMXE/KTGOIsKmZwNLNmWSaEUbU
         jWJaGnzTyFLonRsbQKTfQhKlC4hJrgBi4/9TttYJvSvd1za1atlGL5F19foPI/hBEzqx
         lgew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=caGMaZLRNxC2lFoAhuSU7MPm00YR/5/90KvWGykDqU0=;
        fh=LqaLcsKgvDx8+sN7aL4SxOsM/GhyxzglZPd7h3uKmKE=;
        b=Lf1hiQ+6HdU1p5jOEYp0ssXQJMX41wCy+mpzqFUM+1+2mCQSztE20GZ/etFVKbNaUj
         vRYCUSYXk04YomEFv1wzfjWM2hWju19fet5q6J8Eyub5kSVl/Yksa4GF+snA+M/Lb1i0
         iT7YkFBUzqexmJXZNUkiipXcCt646yXQgIbwdqQAwKHOQ7kpv3+bDGCeXqpoSHz4q0xL
         M7F8oso0l58VThtuX8QUDCG5QkxGkJQBodKEf3hIHqOtvFcmjzSlSqpMoW2sbH1zhtdd
         qI5HUxyWrIFpZuzfer4w5CgOvPXxLw8enALOCWNPjMO4NtQAfPzyeQbqnggSS3p59an8
         8gmg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797380908; x=1797985708; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=caGMaZLRNxC2lFoAhuSU7MPm00YR/5/90KvWGykDqU0=;
        b=iWyFC299VjR1utwdxwd9+armB/+LeJSijSW+50XNRqGWWw5Hw3Y+CRIDPDn+WlJC9G
         ppDjZHTpJBKnUcGRuBXsvXo2qPIT3W6+s2vwyrVkduXb4a8nEb/zrAGksVLF6/16iY8y
         rNgs8PvleEF2fJiqjEVLacqjihfCDfM2fhV7UAAQlsfPLiq9Q0l3MVUlJ1fPdW/HT0Al
         0Gd25KHgM3jzsg2uUxvMOKU/iIXRmzPCOtW+5+IrKwY6C9CDEddxj3SUZVmOwKM/hU81
         WO+4QImRPl7JEdr7t+1hRhcWIdMTm6HGW2soAtg8oT3ptdeaqPphMw+A6VZy7jh1O6aN
         jF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380908; x=1797985708;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=caGMaZLRNxC2lFoAhuSU7MPm00YR/5/90KvWGykDqU0=;
        b=wwHH43vrPTaej5GArecxG3RXExslh9zlFuxegAT0hHA3rPkG1ZrYO6rp5X87/iKApW
         nPKFwpocX6kKm5jCoPP0joKvubyzfytxtT7HEdMIMNKG2M50FfqIVzD7wH89HcwYo7bo
         Jy8QkrkG0hq3Wz6kIXFEkKJHxu54BYzhfGmS+Yr70EhTxnPlzQeDSH2AsrrFkKc6Ytac
         YpKDOwrsN9STUS2+CJzZh2M1+zlFbt+dHt5IlPJx6wGe22dYQG+pH5I6V6+fBMqCMFTE
         AcHC77OgevQ91iBW3pqf4f+w+DARj6mUO8DCfPrdr9RAKdGx0ISoAkK9RMquyLYcfGjZ
         gdoQ==
X-Forwarded-Encrypted: i=1; AL+hErFDuRBI9ZfJ4+K0R1MoIciXN/ysHaUxdsNOHYjGCTlDge+EYqbMQ5U/uUjibhOaEfRM6YKTITgmnX6dJw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGcuozYRKoWSZC+1zXqkmHEw0Qf6Qi/oyvT3zfWusLwEawfTNGj
	tz0p/LFVUFuqZatx/MGxOxUiFYptgJ4y5kX4tKpSCw0iOcInmYMg0QYQUaVR5IXiu46dHM6+Aoy
	l368/a7r7e3xN012ortpANnON9UYFdVc=
X-Gm-Gg: AZFdTZeC/yOx77ntGh7c+fmqQfB/LLUPzAvs7xv3/wGQ57qpbyOqy+Az52tAKOeiPMb
	s1SaRc6LURxwZ0sm0Cwus/GouIbchMz/fpq3+ER7mVoVk91fHXojtpQs3fVLhRvBtysOcpsAJBY
	BcaP6SUwjJ0qV5ZarrHJWf05hZZy4H7rHSk+GUrEwMOgFxuJbk6Nr6GqaOx31H+IqSEcpHo5iUn
	rVxlmgBHZF/2l3RPvMjvXTTZDeveMxOzsd+6bSyOjWuUNbuOIxmPtwxzvBQ9ht4YfUxILCT8qvw
	vtGCO1OrlEUo9AaGX3q9+apIk6D/s9bGKt6rDe9hPmrXKZgHpYGqIFpEng/lvSRLu8AwIvl4q54
	qZBjGvl9bG/wve9UyRH0GmRMvpc3tChBhyzofZ/1+U1zxcE5G+Sz+kTs+76Sw+V3xZ1Tp8z7fQR
	83/ZbhQTxKLYtVTmZ7czEOzs6AO/OLquUg/PCDRp10FxRv6vfYLM0EtCO2JO7/xxUITRRMAMcRM
	O+e
X-Received: by 2002:a05:6214:5f05:b0:923:f2d9:bdc3 with SMTP id
 6a1803df08f44-924366c3194mr14760126d6.40.1797380907268; Tue, 15 Dec 2026
 16:28:27 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Pierre Fur <piero.fur@gmail.com>
Date: Tue, 15 Dec 2026 18:28:15 -0600
X-Gm-Features: Aa3M54q50p43R3ZD9Pj6EpusCVUo-lNaRtktu1qBQi1RXdnwe8JB6GCzZkqJjaE
Message-ID: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
Subject: [BUG] misc: fastrpc: use-after-free of compute-cb struct device in
 dma_buf attachments and buffers across fastrpc_rpmsg_remove()
To: srini@kernel.org, ekansh.gupta@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, loic.minier@oss.qualcomm.com, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Srinivas, Ekansh, Lo=C3=AFc,

We hit a kernel Oops in dma_buf_debug_show() (followed by a permanent
system-wide dma_buf deadlock) on a Snapdragon X Plus (X1P-42-100) laptop
after restarting the CDSP remoteproc while FastRPC clients had active
sessions and dma_buf mappings.

Tracing drivers/misc/fastrpc.c shows two interacting issues:

1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
   linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
   devices via of_platform_depopulate(&rpdev->dev) (or
   fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
   linux-next) while surviving struct fastrpc_user instances, their
   dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
   fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
   dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
   pointers to &pdev->dev (sess->dev).

   Note: This may also relate directly to the active v7.4-rc7 regression
   tracked against 5cb8f2410bee ("misc: fastrpc: drop the DSP-response
   reference on channel removal", Link:
   https://lore.kernel.org/r/axxy2eHhgMi4rvXo@tern/), because scheduling
   ctx->put_work in fastrpc_notify_users() right before
   of_platform_depopulate() makes fastrpc_user_free() / fastrpc_free_map()
   / fastrpc_buf_free() run against the freed/IOMMU-detached compute-cb
   struct device during SSR instead of leaking fl as v7.3.x did.

2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): On v7.3.8,
   in-flight invokes during SSR (fixed by 5cb8f2410bee) and
   signal-interrupted invokes returning -ERESTARTSYS (fixed by
   28b1f55cba43 + d2aa638ce218) leak ctx -> fl -> fl->maps permanently.
   In our session this pinned ~16-17 GiB of leaked dma_buf pages across
   NPU runs/restarts and kept the dangling dma_buf_attachment objects
   alive on dmabuf_list for 5+ hours after CDSP restart until reading
   /sys/kernel/debug/dma_buf/bufinfo triggered the Oops.

Environment
-----------
- Hardware: HP OmniBook 5 Laptop 14-he0xxx (board 8E33, BIOS F.07,
  Qualcomm Snapdragon X Plus X1P-42-100, Hexagon v73 CDSP)
- Kernel observed on: linux-omarchy 7.3.8-12-omarchy (upstream Linux
  7.3.8; drivers/misc/fastrpc.c is completely unpatched vs. v7.3.8;
  x1p42100-hp-omnibook-5.dts is currently out-of-tree)
- Code also verified unfixed on: torvalds/linux master (d2aa638ce218)
  and linux-next (as of 2026-12-15)

Observed Sequence & Kernel Oops
-------------------------------
1. Multiple CDSP FastRPC clients had mapped dma_bufs and blocked in
   fastrpc_internal_invoke() after memory pressure.
2. CDSP was restarted via sysfs:
     echo stop  > /sys/class/remoteproc/remoteproc1/state
     echo start > /sys/class/remoteproc/remoteproc1/state
     systemctl restart cdsprpcd
   This triggered fastrpc_rpmsg_remove() -> of_platform_depopulate(),
   destroying the old 32300000.remoteproc:glink-edge:fastrpc:compute-cb@*
   platform devices while leaked/open fastrpc_user objects still held
   dma_buf_attachments pointing at those struct device instances.
3. Later reading /sys/kernel/debug/dma_buf/bufinfo triggered a fatal
   Oops inside dma_buf_debug_show() while holding dmabuf_list_mutex and
   buf_obj->resv:

Unable to handle kernel paging request at virtual address c7d43db9a13b7ed6
Mem abort info:
  ESR =3D 0x0000000096000004
  EC =3D 0x25: DABT (current EL), IL =3D 32 bits
  SET =3D 0, FnV =3D 0
  EA =3D 0, S1PTW =3D 0
  FSC =3D 0x04: level 0 translation fault
Data abort info:
  ISV =3D 0, ISS =3D 0x00000004, ISS2 =3D 0x00000000
  CM =3D 0, WnR =3D 0, TnD =3D 0, TagAccess =3D 0
  GCS =3D 0, Overlay =3D 0, DirtyBit =3D 0
[c7d43db9a13b7ed6] address between user and kernel address ranges
Internal error: Oops: 0000000096000004 [#1]  SMP
CPU: 1 UID: 0 PID: 793696 Comm: python3 Tainted: G        W
7.3.8-12-omarchy #1 PREEMPT(full)
Tainted: [W]=3DWARN
Hardware name: HP HP OmniBook 5 Laptop 14-he0xxx/8E33, BIOS F.07 04/16/2026
pstate: 81400005 (Nzcv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=3D--)
pc : string+0x54/0x1e0
lr : vsnprintf+0x1e8/0x620
sp : ffff8000a63a3810
x29: ffff8000a63a3810 x28: 0000000000000004 x27: 0000000000000005
x26: 00000000ffffffd8 x25: ffff8000a63a3960 x24: ffffab01da7b102b
x23: ffff00004a7c0000 x22: 00000000ffffffff x21: ffff00004a7b072d
x20: ffffab01da7b102b x19: 0000000000000405 x18: ffff8000a3915078
x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
x14: 0000000000000000 x13: 0a3a736563697665 x12: 4420646568636174
x11: 0000000000000000 x10: 0000000000000009 x9 : ffffab01d93f2adc
x8 : 0000000000000009 x7 : 0000000000000000 x6 : 00000000ffffffff
x5 : 00000000ffffffff x4 : 0000000000000000 x3 : ffffffffffff0a00
x2 : c7d43db9a13b7ed6 x1 : ffff00004a7c0000 x0 : ffff00004a7b072d
Call trace:
 string+0x54/0x1e0 (P)
 vsnprintf+0x1e8/0x620
 seq_printf+0xec/0x120
 dma_buf_debug_show+0x1d4/0x320
 seq_read_iter+0x14c/0x520
 seq_read+0xf0/0x1b0
 full_proxy_read+0x70/0xd0
 vfs_read+0xd0/0x3c0
 ksys_read+0x70/0x130
 __arm64_sys_read+0x24/0x50
 invoke_syscall.constprop.0+0xb0/0x130
 el0_svc_common.constprop.0+0x114/0x140
 do_el0_svc+0x28/0x58
 el0_svc+0x48/0x310
 el0t_64_sync_handler+0xc0/0x110
 el0t_64_sync+0x1b8/0x1c0
Code: 91000400 eb0600bf 54000900 aa0503e4 (38646845)
---[ end trace 0000000000000000 ]---

Note that x12/x13 (4420646568636174 / 0a3a736563697665) decode in
little-endian ASCII to "tached Devices:\n", matching
drivers/dma-buf/dma-buf.c:1793-1799:

    seq_puts(s, "\tAttached Devices:\n");
    list_for_each_entry(attach_obj, &buf_obj->attachments, node) {
        seq_printf(s, "\t%s\n", dev_name(attach_obj->dev));
        attach_count++;
    }

Because the Oops terminated the reader while holding dmabuf_list_mutex
(and buf_obj->resv), every subsequent dma_buf_export() / dma_buf_release()
system-wide deadlocked, freezing the desktop session.

Root Cause in drivers/misc/fastrpc.c (mainline d2aa638ce218 & linux-next)
-------------------------------------------------------------------------
1. Raw unreferenced struct device * stored in session contexts:
   - fastrpc_cb_probe() (mainline:2487; fastrpc_cb_init() in
     linux-next:2494) stores raw `sess->dev =3D &pdev->dev` with no
     get_device().
   - fastrpc_device_open() (mainline:1893) assigns
     `fl->sctx =3D fastrpc_session_alloc(fl)` without taking a device
     reference.
   - fastrpc_map_attach() (mainline:977, linux-next:986) calls
     `dma_buf_attach(map->buf, sess->dev)`. dma_buf_dynamic_attach()
     (drivers/dma-buf/dma-buf.c:1049) stores raw `attach->dev =3D dev`
     without get_device() and links the attachment onto
     dmabuf->attachments.
   - __fastrpc_buf_alloc() (mainline:502) stores raw `buf->dev =3D dev`
     (i.e. fl->sctx->dev) for fl->init_mem, fl->mmaps, ctx->buf, and
     FASTRPC_IOCTL_ALLOC_DMA_BUFF exported dma_bufs
     (fastrpc_dmabuf_alloc(), mainline:1920).

2. Unconditional destruction of compute-cb platform devices in
   fastrpc_rpmsg_remove():
   - fastrpc_rpmsg_remove() (mainline:2859) calls
     of_platform_depopulate(&rpdev->dev) (and linux-next:3017 calls
     fastrpc_cb_devices_destroy() -> device_for_each_child_reverse(...,
     of_platform_device_destroy)).
   - fastrpc_cb_remove() (mainline:2514) / fastrpc_cb_devices_destroy()
     (linux-next:2510) only clear `cctx->session[i].valid =3D false`.
   - of_platform_device_destroy() calls platform_device_unregister(pdev),
     which both tears down the device's IOMMU/DMA state via device_del()
     and drops the final refcount on &pdev->dev, freeing struct
     platform_device / struct device and dev->kobj.name.
   - This happens immediately while:
     a) Userspace processes still hold open /dev/fastrpc-* fds with
        active fl->maps (dma_buf_attachments reachable via debugfs
        dmabuf_list), fl->mmaps, and fl->init_mem;
     b) ctx->put_work items just scheduled by fastrpc_notify_users()
        (mainline:2675, 2684) are still queued/running asynchronously
        and will subsequently call fastrpc_buf_free(ctx->buf),
        fastrpc_user_free() -> fastrpc_buf_free(fl->init_mem / fl->mmaps)
        (dma_free_coherent(buf->dev, ...)), and fastrpc_free_map()
        (dma_buf_unmap_attachment_unlocked(map->attach, ...));
     c) Exported dma_bufs from FASTRPC_IOCTL_ALLOC_DMA_BUFF are still
        held by userspace (later calling dma_get_sgtable(),
        dma_mmap_coherent(), and dma_free_coherent() on buf->dev).

3. Related lifetime issue in fastrpc_dmabuf_alloc() (mainline:1910-1949):
   - Exported dma_bufs store raw `buf->fl =3D fl` and `buf->dev =3D fl->sct=
x->dev`
     without calling fastrpc_user_get(fl) or taking a device reference.
   - If userspace closes /dev/fastrpc-* before closing the exported
     dma_buf fd (even without SSR), fastrpc_user_free() frees `fl`, and
     subsequent fastrpc_dma_buf_attach() (line 884), fastrpc_mmap()
     (line 934), or fastrpc_release() -> fastrpc_buf_free() (line 481)
     dereferences freed `buf->fl->cctx`.

Minimal Reproducer (no memory pressure required)
------------------------------------------------
1. Open /dev/fastrpc-cdsp (or /dev/fastrpc-adsp).
2. Allocate a dma_buf (e.g. from /dev/dma_heap/system) and attach/map it
   via FASTRPC_IOCTL_MEM_MAP (or keep an invoke in flight). Keep both
   fds open.
3. Trigger DSP stop / SSR:
     echo stop > /sys/class/remoteproc/remoteproc1/state
4. Either:
   a) Read /sys/kernel/debug/dma_buf/bufinfo -> UAF in
      dma_buf_debug_show() reading dev_name(attach_obj->dev) from the
      freed compute-cb platform_device (KASAN catches this immediately;
      without KASAN it faults once slab memory is reused/poisoned and
      leaves dmabuf_list_mutex permanently held); OR
   b) Close /dev/fastrpc-cdsp -> fastrpc_user_free() calls
      dma_buf_unmap_attachment_unlocked() / dma_buf_detach() and
      dma_free_coherent() on the already-unregistered/freed struct device.

Notes on Fix Direction
----------------------
Simply calling get_device(sess->dev) is not sufficient on its own: while
it prevents struct device / dev_name() memory from being freed under
dma_buf_debug_show(), platform_device_unregister() -> device_del() still
tears down the compute-cb device's IOMMU domain/ops, so later
dma_buf_unmap_attachment_unlocked() and dma_free_coherent() calls on a
del'd device would still run against a detached IOMMU.

Before fastrpc_rpmsg_remove() destroys the compute-cb child devices (or
alternatively, if compute-cb DMA/attachment teardown is synchronized with
channel removal):
- Prevent new ioctl attachments/allocations once rpdev removal begins
  (synchronized with active ioctl callers, not just a lockless rpdev
  check);
- Synchronize/drain any scheduled ctx->put_work items and detach/unmap
  remaining fl->maps (and tear down DSP-only coherent allocations such
  as fl->init_mem / fl->mmaps) while the compute-cb devices and their
  IOMMU domains are still registered; and
- Address exported FASTRPC_IOCTL_ALLOC_DMA_BUFF lifetime (refcounting fl
  and ensuring buf->dev cannot be unregistered/freed while an exported
  dma_buf is still alive).

Happy to test candidate patches on X1P-42-100 (HP OmniBook 5) with KASAN
enabled if helpful.

(Disclosure: Source-code tracing and this report were drafted with AI
assistance and verified against live hardware logs and upstream kernel
sources by the reporter.)
