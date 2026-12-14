Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263506;
	b=BOW8nsPHNBfN5ka9hdy7Y78OWiQ1OOn7SdrZ0IBGHGlZpYnblLW/muEeZIwtUvFBTXLo
	 CcPe6v27G7/Tskj7pLC6aUjcgAmZzQpX2RFQg49fYe+61lCm+w5GbaisIboaZUzw9PDAv
	 nUjuxfzuFhxRVcVTEyyXPPSumbhPRfX+WD/fwX+V8NcbOBUFJZREAM1XGFU2GuefjKa/+
	 yNlxjMPSjGXZ1UK7EnZwWUR6BLejYMn3EZltfgb1kWuJn1sWjy8nclCmOfQhndayd/D3X
	 ghiVmP0Z5yj6fsnxtzsy5AsLfr/bp150bbEOfiLXmleQAUvSUGoN37kZZ4FgCU3UjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
	b=zKCv8cQI5vV56n/Huid7pPpq9uaAb6khXZ5V+NiPmLXdbpFlR7rrQUPw02KgTK+B7neQ
	 tQ7DegaipVoLDBz7TKgaS00HlSxFKTfKO90DImISXRQfh4JcVlBKEh8erARIb/uUTbl9g
	 /4jP5JkV6BAP0kec2/+X2JZuS81UM6yNUoaPmudrSrH5fRTWahCRNqi2X128kWUmdQTUH
	 Ao0Goq49mHxHvYRhzYfQZK6ZZ+YFE48d+Hb9dat97xh2ZxkBOTyNXm3gzIvJER1wOshfd
	 EBYNe3yWQ4wZr96bWTPP1Vu0a4cQ56qlz+mv2Y2xNWjw1KCiAG3YOokgNvTOwmt/wPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=H6qOMx2X;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E795606A327
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 15:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E795606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=H6qOMx2X
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35977505e9.2
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 07:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797263504; x=1797868304; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
        b=H6qOMx2XJdwDN0+NUA0Pw7hnborgVB8ziPMAr6MlraRz4TafcqGWq55q61S3WEUM+K
         4BFglsSBq4MrTvsWX9mFNV5I0Hs2O6nKU7ggtQqLevneOb/JiKilai3IzpNW+y2LVikE
         4z82YlnvG0YXzyWEA/bpm/BrUEtI7ZWTZwWro=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263504; x=1797868304;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
        b=XOjBj6K4Tv0SyqmybEk7m61GF3WArwsVJ+YC0YiMMxLnRoHBBPEMt8EnRG1+IUqquc
         ImPTbTx41L7RTc8CMx4c2aAi+Ak0nbRK09LnPW1yzjI/7i4hG9Q3idBSMmltpdUJ0bHs
         OLAOUC40WMjHPnJc93x1xMVC8ky4N0WrQjWYLQE+/Ic8vq6Nx7Z3iW+nNwiFWbgEGHLc
         OGWyi9Ofdqkv7A5C3DGtoepVJPkQsVTX3wGdUyWiPcXbRauugj2WhpN3Hed3W4aF+QWd
         II0qJ366uoUfd82i1PWAYao+y78jhL4c986ZC8wRWQdItME2ysHLTFWo67dF2Jd+Be89
         +k/A==
X-Forwarded-Encrypted: i=1; AL+hErFPYjwORPv4QnrQMsyxVM5nNaP7QpDpyrI1EtG61waAOVzSifz1yxBmPgAVSys0n25z/8D6d+yhLgoHyQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+eCiquTfKUoIgTSEKddMdDZO9XUgA1+E+J3ZwJB6JDLVUG21xN
	8jkXS8x23CAkLdmS5d01ahrceorjqVRcDCPXvKZsw0oZn/W08aJCsIkFgORiBWpDSlI=
X-Gm-Gg: AZFdTZeMUfgyeh1abKYltuC1OmBvmMNseFnM5enmycA2T22jetn7GziA27yc6Bru4Tn
	JTUTY6qlrmVD4IjWzeCWlPx3DU9RIgJXAALCchoie9QkXUaWbwwLudEhle83YEkMdURJLl/1KxK
	SXZbgLorACtc9RxRm7nvzaeTt4y0SR8RUXGHTR67gdVG+51VeQmtB20N5zSTJTFyDeGzYz3jNJA
	nk5emQxx8ql2xQwxWo0h9N1/ck9octi1BH3dWUEjrKI+3cLZiV+IaE22apkjPkSG/rDHdvaY+XL
	1QF1tK3fLKhsOhiKxi8MeFsLYZpPQHJnc0CyJarjWf1w8vGF8wKt66VDKnSRZOQPLu7eLrnu6eB
	z3b6v0mldXZUKnirT/ZmspEFRLFIwgg8Try4c6s0Oa9ln+/hRWZQJFLHyQf1IOyMRga8oY0/V51
	5WsWUHBbQ6om09enekPK+io+VvfxR8lrA+p3c5MtHLaCdtZIrpgXU/GsP3QiTWgows7SLISgKgD
	bOjuZwZ+b+PWP4+0NglYYkyX1YAKD5hpvKAhirlIXKFZRzfLhtA7XPw5iG8wr/6RjIUBKEhvyuF
	f6Vk++ikM3AJBgFuq5wOd/vjVzjdwMNbRt6rqLC9LqAH5yVWsIG5j/0iUB9zywwXVwfaD0esjq7
	ahNfLaCnyMFu2jiP7cQnq8AyJoe0s/gZo2tjGyNZuiaQ=
X-Received: by 2002:a05:600c:4f83:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bc368754a5mr113560755e9.5.1797263504159;
        Mon, 14 Dec 2026 07:51:44 -0800 (PST)
Received: from [192.168.1.182] ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm324195495e9.3.2026.12.14.07.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:51:43 -0800 (PST)
Message-ID: <9adf8bde-1dfd-4b5a-9120-2c1efc5ac3ff@method-b.uk>
Date: Mon, 14 Dec 2026 15:51:42 +0000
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
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
To: Dominique Martinet <asmadeus@codewreck.org>,
 David Howells <dhowells@redhat.com>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
 Pierre Barre <pierre@barre.sh>, ericvh@kernel.org, lucho@ionkov.net,
 linux_oss@crudebyte.com, v9fs@lists.linux.dev, linux-kernel@vger.kernel.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
 <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
 <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>
 <axhzQFYqapjVVEUZ@codewreck.org>
Content-Language: en-US
From: Michael Mulqueen <mike@method-b.uk>
In-Reply-To: <axhzQFYqapjVVEUZ@codewreck.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Dominique,

Thanks. The hang reproducer is below.

It runs 16 concurrent O_APPEND writers against one file on a cache=mmap
mount while another thread stats it, and prints "completed without
hang" if it gets through. On unpatched v7.4-rc6 it hangs with all 16
writers in the D state, with one waiting on writeback:

  [<0>] folio_wait_bit_common+0x134/0x360
  [<0>] folio_wait_bit_killable+0x18/0x30
  [<0>] folio_wait_writeback_killable+0x2b/0xa0
  [<0>] netfs_perform_write+0x138/0xaf0 [netfs]
  [<0>] netfs_buffered_write_iter_locked+0xf6/0x120 [netfs]
  [<0>] netfs_file_write_iter+0xd6/0x1a0 [netfs]
  [<0>] v9fs_file_write_iter+0x1b/0x40 [9p]

and the other 15 are queued behind it in netfs_start_io_write().

The requested patches will follow shortly.

--- concurrent-hang-repro.py ---
#!/usr/bin/env python3
# Run as root; needs diod.
import os, shutil, socket, subprocess, tempfile, threading, time

base = tempfile.mkdtemp(prefix="p9h.")
exp = base + "/export"
mnt = base + "/mnt"
os.mkdir(exp)
os.mkdir(mnt)

s = socket.socket()
s.bind(("127.0.0.1", 0))
port = s.getsockname()[1]
s.close()
srv = subprocess.Popen(
    ["diod", "-f", "-n", "-l", f"127.0.0.1:{port}", "-e", exp],
    stderr=subprocess.DEVNULL)
for _ in range(100):
    if srv.poll() is not None:
        raise SystemExit("diod exited")
    try:
        socket.create_connection(("127.0.0.1", port), 0.2).close()
        break
    except OSError:
        time.sleep(0.05)
else:
    srv.terminate()
    raise SystemExit("diod failed to start")

opts = (f"trans=tcp,port={port},version=9p2000.L,msize=524288,cache=mmap,"
        f"aname={exp},uname=root,access=any,ignoreqv")
subprocess.run(["mount", "-t", "9p", "-o", opts, "127.0.0.1", mnt],
               check=True)
log = mnt + "/app.log"


def poll():
    while True:
        try:
            os.stat(log)
        except OSError:
            pass
        time.sleep(0.05)


threading.Thread(target=poll, daemon=True).start()

for _ in range(24):
    try:
        os.unlink(log)
    except FileNotFoundError:
        pass
    open(log, "w").close()
    subprocess.run(
        ["sh", "-c",
         f"seq 1000 | xargs -P16 -I@ sh -c 'echo xxxxxxxx >> {log}'"])

print("completed without hang", flush=True)
subprocess.run(["umount", "-l", mnt], stderr=subprocess.DEVNULL)
srv.terminate()
shutil.rmtree(base, ignore_errors=True)

Cheers,
Mike

