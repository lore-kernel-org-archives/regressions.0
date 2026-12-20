Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797793910;
	b=UpqNxq8lRtxOdYhY4et7heWad2W5q6RRf+PgH//9lz7qIRnLYHJ5P1Rbmy7pfPLLGpBg
	 mG/c2T2c903ahVvG3kVZdIeWwHPvFgoR5xrzsqiTjIXoXXT/L3/qR25T21Aa2z8t/8/a+
	 4h1dXQ9atwj845YhRIY986GIUC2gFtKUTT1kit70Vsf5WQ+j21Ul18DJuxt1ZSsP3g7wi
	 CALgcGrGbY5mnPZcUteYq4NNUF0MovEk5lUf7aVuENPD25H9A2Ub09E9K1uRIWN65U7sK
	 gsnKZlMUosY7v0YUmg1Dyo9P5kknVuWkT1vee8n62CoPx/T+HTBLUldkjGNftZrSg5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
	b=c3WHUhWj9iiUpSQlowFdeNyT1SCmqX17Pw1jnvuVVbSOhsXAL20rNd5LhIyx4l2/6pkk
	 TUf2ioyChUBrptBuCucurwxanxAZ6Fc2lfkeBIAqP8VGG0h8F4FdYa+z6SRNDbVcR5nEZ
	 nBS1XQvU1rNuiF5e63ErgpgcNvHMZe2DB+pacYRnicCYz6KdC+gkopDHal/F4Ych98CDZ
	 bPBlWFA+ImZzW4dvoex1RiW7cHjlAvYKVrUvQwqJoXQtLxd5VpNpDxLc6POO15AUUjTpC
	 rxziNX2JD4VVz4+xhj+cHfCG6oSYwKIGpigsfggPtsbe5+SvoiLb8v3Gmwehjs7Ma5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gmkki2N/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419EC606A31A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 19:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmkki2N/
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-680b7e35fc3so3125242d50.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 11:11:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797793909; cv=none;
        d=google.com; s=arc-20260327;
        b=SJd5XoB412SFUr76s8zQE1JpUkzr3rCZjqWuvFW4+8uKGejXhXcqy18wRAPIGDbcRE
         +3BoSnlNOijv7BVlaLCpf294juB6SIVhEtncoDfcsY6yZCFeW5Calb2bGpc6IUxrItrL
         nVPwmXz5JOYFMxXavt1gzjZ1tDJP1fm5UpvNQIU6Tq8p4UaA/qHTEgwsaV44bY+RaM9Y
         CzqBQyc/FeKp7G2haKNNHhI0vXiQCN54czbFEDGplOJ3b5BU5TnmZFnkIhXZWMYyPjwL
         iEjsAJf64Ik5ff5NGSUKFFmew1WehRaUTJc/kURtGH4SOByQVgbhgoRncym7Co9JnLIX
         7crg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        fh=Q42b+2yy4TUmB3OE3r49MZrXKs8Yg7f3x2yHvPBZRuQ=;
        b=Fs3TEIiGILBNrIwenCNmwC9ouU0dXUy44Dr1HVMjJrBZbqANinFjx7JaMSorGLcwZa
         YpTrOuEVs24rjln6EvOqKNUFWI6/B3Z1HC8/mQ0Oa2dhcwznAFjqLm0Thq/vSyYlX7hX
         AM71g797lC7c3PlgNftDzDk4wp34BvLDGahbvwEEDRwnMDJgdac4cbH4Is/d+XDnDNA1
         Ulcp7EU8F3Eb78b9axu+Z3xYZWr0nl/j6I1K9jFFsOC6u0xxUsQEl3n8GNqqE46kwViG
         XJldFvKs/7A+0kRRsWmDrpg/PWg+hElczfN7iq8bkKTaNK6fsMLQNhsMYWzISR0LrfG0
         1t5Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793909; x=1798398709; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        b=gmkki2N/bq+VU1AHX0fKfo50MwKFW7DZ0BtJE/IgHdSsbvPJwD5WwM+65FPIvHPmm9
         g21/tc0xtCyBeGTWEI15YaDFSR9+HcvEFequEAdF2UJ4wW4gPPvD4N/ohLU0R428X8Sq
         Q3473op3oyol487BppDYgZt1mmM8YPQKjyHPoIvVHGSCKX5yP2vJPuXIAa9mArtVqSBC
         UT8eMArqy6jrIZhUw3LAe3HhPArdQIFCe4CD8ymO0qdM2fG4fJz0YJ2I4SAbF7YzpXQv
         UmQWdUdWGi0HbM+LDHYIXeOqcRV3R9fqqPZmqJAszXzRFPbpLASArXAGJOJvRXQglY95
         nEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793909; x=1798398709;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        b=s38EwZ3V2Lzc/iCC2HXG9DN96YdDP/eSXevCrKTVL7VMbAy5tc9MgMnK5wxwaUFsBn
         /1UP9H9gdJkB+lkIS4goTHqGLDGmV4gi2atx4S3q1K+cruwNad1twzBBuOR2T42Zpbbp
         Yu6lMHxDCZr3Him49MFHng5qnzggPUreMYhtjhocZ1wbgDtuZbCrK896rTAsRo6XBiJQ
         g31EKxRwOCXry+fnWE0Kmw8/pc8DSc2KI+v9UFI0GXRZsULVB/baSrKUgx9BqyOCUGvD
         BnMxPH6DjYlLIW1KWZCQzzwE2yBR9zxJyVsUCcPXgNADDZmcg1GJ0K0EM+RkR1LTjHsk
         i7ew==
X-Forwarded-Encrypted: i=1; AL+hErGVAi1uEJMJL8u1BYxWRAFBXHp+zPPHJI/t3e3EXE0V6JwbHk2G2SKEHv9tS1qTXodZOZtbeI/RN3yUCQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7nW/JfWjc7Z75nHbBbgQwS3uvA/4ihIpD5pG5ZL0eiaRdIX4Y
	SH23QTD2CzsxdHba0021A1QngGcR6sEUUVMoGqoF0ZeOur3Nckcsn9TErWLygCl1GLnt+gEKRGi
	iyBEUQjR2JGWs7a6LQT5XXt+TczgVJdw=
X-Gm-Gg: AZFdTZdEku3PkQntnVPCvt+E0pbPNWjuHcHs9bz8s/joO3SS7JYtEfU+f9D+XEiZrPn
	LvywZP/D5H7roMKd714VWf7N4CVpgsqJ2rPPOvmc+l9soiNHIVM4/KExg0OCYzFobbtTTu9oTWO
	zDHKBnlYrLJDacOFsscKY9YZ9Ckn5Ff6PFlGo7YM5KaRhSW+q51E6acXd5H3DxxI6/SIWp80mGs
	oOyRla+Ub6vR2SnAzEKdSMogd4HSGSzoGoNxt9XXe0iDQA9JMAsWrGXJCXPnu3uyjBWG/JHSWxe
	cq3tzsf16i4j4a55rh73ZyZEtCsr5SGNjJOyMiQM9tamhhE01M3hRJXDuwy4ULtttSqOzPk0l92
	zqUmwL12g88j9SajMofxrg2oKUkuYBUYLzSkNeBj05xb9R1wnyOLUvvbPErOhRcWVb+E4s7yZBP
	YQLu6eXRskSrQltBZ0jnQ/91f0EFaPmYw4WMOzGICbJZ5chBL72Eb2ZI3f
X-Received: by 2002:a05:690e:4386:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-681d9ea7646mr1015782d50.103.1797793909290; Sun, 20 Dec 2026
 11:11:49 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 20:11:48 +0100
In-Reply-To: <awqdYlGwS7SHDiII@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <awqdYlGwS7SHDiII@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: No Thanks <lord.xidious@gmail.com>
Date: Sun, 20 Dec 2026 20:11:48 +0100
X-Gm-Features: Aa3M54r9jSehD48jYtZHii3SeRqzHdrQxsoOWIyAtYRoEmm8cNzJu9_5yr-f4zk
Message-ID: <CAJiLh+3sAdrJoy6f-hJPGN-hLOALiu-wTVJtTNhC2oxbeRLpBw@mail.gmail.com>
Subject: Re: [REGRESSION] ext4: silent data loss when a split at I/O
 completion gets ENOSPC
To: Zhang Yi <yi.zhang@huaweicloud.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Jose Fernandez <jose.fernandez@linux.dev>, guolingxing <guolingxing@tju.edu.cn>, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: multipart/mixed; boundary="0000000000005820c10663158315"

--0000000000005820c10663158315
Content-Type: text/plain; charset="UTF-8"

Hi Yi, Ojaswin,

Follow-up to my build/boot-test report: I built a parameterized fuzzer
around the same near-full ENOSPC-pressure setup (concurrent O_DIRECT
writers plus a background grow/shrink filler churning the allocator)
and ran it across a randomized sweep of file counts, file sizes,
filler counts and filler sizes, on the unpatched v7.4-rc7 tree.

To avoid a false positive, each writer records whether its own write
and fsync calls reported success before the image is remounted and
checked, so a corrupted file can be told apart from the two different
cases:

- "expected" corruption: write or fsync itself returned an error, and
  the data is correspondingly short or wrong. Not interesting, and
  not what this report is about.
- "silent" corruption: write and fsync both reported success, but the
  data still reads back wrong. This is the actual bug.

The fuzzer reliably reproduces heavy "expected" corruption once the
image is pushed into real ENOSPC (for example one trial lost 65 of 80
files outright when writes themselves started failing). It has not
reproduced "silent" corruption in any trial.

I then redesigned the writer to run several threads per file, each
racing interleaved stripes of the same inode, instead of one thread
per file writing sequentially, on the theory that genuine intra-inode
write concurrency is closer to what the fix's retry/commit-coordination
logic is addressing. Across 32 total trials now (17 with one thread
per file, 15 with 2-8 racing threads per file), still zero silent
corruption, with explicit ENOSPC corruption continuing to reproduce
reliably in both designs.

I don't have a theory left that doesn't involve either a reproducer
design I haven't tried, or needing the exact allocation/journal timing
your own report and traces capture. If either of you can share your
actual reproducer or a trace of the race window, I'll run it directly
against both trees.

--0000000000005820c10663158315
Content-Type: text/plain; charset="US-ASCII"; 
	name="0009-reply-ext4-enospc-fuzzing-followup.txt"
Content-Disposition: attachment; 
	filename="0009-reply-ext4-enospc-fuzzing-followup.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 3675527164826220_0.1

U0VORCBUTzogWmhhbmcgWWkgPHlpLnpoYW5nQGh1YXdlaWNsb3VkLmNvbT4sIE9qYXN3aW4gTXVq
b28gPG9qYXN3aW5AbGludXguaWJtLmNvbT4KQ0M6IFRoZW9kb3JlIFRzJ28gPHR5dHNvQG1pdC5l
ZHU+LCBKYW4gS2FyYSA8amFja0BzdXNlLmN6PiwgQmFva3VuIExpIDxsaWJhb2t1bkBsaW51eC5h
bGliYWJhLmNvbT4sIEFuZHJlYXMgRGlsZ2VyIDxhZGlsZ2VyLmtlcm5lbEBkaWxnZXIuY2E+LCBS
aXRlc2ggSGFyamFuaSAoSUJNKSA8cml0ZXNoLmxpc3RAZ21haWwuY29tPiwgSm9zZSBGZXJuYW5k
ZXogKEFudGhyb3BpYykgPGpvc2UuZmVybmFuZGV6QGxpbnV4LmRldj4sIGd1b2xpbmd4aW5nIDxn
dW9saW5neGluZ0B0anUuZWR1LmNuPiwgSm9zZWYgQmFjaWsgPGpvc2VmQHRveGljcGFuZGEuY29t
PiwgQ2hyaXMgTWFzb24gPG1hc29uQGtlcm5lbC5vcmc+LCBsaW51eC1leHQ0QHZnZXIua2VybmVs
Lm9yZywgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lvbnNAbGlzdHMubGlu
dXguZGV2CklOLVJFUExZLVRPOiA8YXdxZFlsR3dTN1NIRGlJSUBsaS1kYzBjMjU0Yy0yNTdjLTEx
YjItYTg1Yy05OGI2YzEzMjI0NDQuaWJtLmNvbT4KU1VCSkVDVCBMSU5FOiBSZTogW1JFR1JFU1NJ
T05dIGV4dDQ6IHNpbGVudCBkYXRhIGxvc3Mgd2hlbiBhIHNwbGl0IGF0IEkvTyBjb21wbGV0aW9u
IGdldHMgRU5PU1BDCgpCT0RZIFNUQVJUCkhpIFlpLCBPamFzd2luLAoKRm9sbG93LXVwIHRvIG15
IGJ1aWxkL2Jvb3QtdGVzdCByZXBvcnQ6IEkgYnVpbHQgYSBwYXJhbWV0ZXJpemVkIGZ1enplcgph
cm91bmQgdGhlIHNhbWUgbmVhci1mdWxsIEVOT1NQQy1wcmVzc3VyZSBzZXR1cCAoY29uY3VycmVu
dCBPX0RJUkVDVAp3cml0ZXJzIHBsdXMgYSBiYWNrZ3JvdW5kIGdyb3cvc2hyaW5rIGZpbGxlciBj
aHVybmluZyB0aGUgYWxsb2NhdG9yKQphbmQgcmFuIGl0IGFjcm9zcyBhIHJhbmRvbWl6ZWQgc3dl
ZXAgb2YgZmlsZSBjb3VudHMsIGZpbGUgc2l6ZXMsCmZpbGxlciBjb3VudHMgYW5kIGZpbGxlciBz
aXplcywgb24gdGhlIHVucGF0Y2hlZCB2Ny40LXJjNyB0cmVlLgoKVG8gYXZvaWQgYSBmYWxzZSBw
b3NpdGl2ZSwgZWFjaCB3cml0ZXIgcmVjb3JkcyB3aGV0aGVyIGl0cyBvd24gd3JpdGUKYW5kIGZz
eW5jIGNhbGxzIHJlcG9ydGVkIHN1Y2Nlc3MgYmVmb3JlIHRoZSBpbWFnZSBpcyByZW1vdW50ZWQg
YW5kCmNoZWNrZWQsIHNvIGEgY29ycnVwdGVkIGZpbGUgY2FuIGJlIHRvbGQgYXBhcnQgZnJvbSB0
aGUgdHdvIGRpZmZlcmVudApjYXNlczoKCi0gImV4cGVjdGVkIiBjb3JydXB0aW9uOiB3cml0ZSBv
ciBmc3luYyBpdHNlbGYgcmV0dXJuZWQgYW4gZXJyb3IsIGFuZAogIHRoZSBkYXRhIGlzIGNvcnJl
c3BvbmRpbmdseSBzaG9ydCBvciB3cm9uZy4gTm90IGludGVyZXN0aW5nLCBhbmQKICBub3Qgd2hh
dCB0aGlzIHJlcG9ydCBpcyBhYm91dC4KLSAic2lsZW50IiBjb3JydXB0aW9uOiB3cml0ZSBhbmQg
ZnN5bmMgYm90aCByZXBvcnRlZCBzdWNjZXNzLCBidXQgdGhlCiAgZGF0YSBzdGlsbCByZWFkcyBi
YWNrIHdyb25nLiBUaGlzIGlzIHRoZSBhY3R1YWwgYnVnLgoKVGhlIGZ1enplciByZWxpYWJseSBy
ZXByb2R1Y2VzIGhlYXZ5ICJleHBlY3RlZCIgY29ycnVwdGlvbiBvbmNlIHRoZQppbWFnZSBpcyBw
dXNoZWQgaW50byByZWFsIEVOT1NQQyAoZm9yIGV4YW1wbGUgb25lIHRyaWFsIGxvc3QgNjUgb2Yg
ODAKZmlsZXMgb3V0cmlnaHQgd2hlbiB3cml0ZXMgdGhlbXNlbHZlcyBzdGFydGVkIGZhaWxpbmcp
LiBJdCBoYXMgbm90CnJlcHJvZHVjZWQgInNpbGVudCIgY29ycnVwdGlvbiBpbiBhbnkgdHJpYWwu
CgpJIHRoZW4gcmVkZXNpZ25lZCB0aGUgd3JpdGVyIHRvIHJ1biBzZXZlcmFsIHRocmVhZHMgcGVy
IGZpbGUsIGVhY2gKcmFjaW5nIGludGVybGVhdmVkIHN0cmlwZXMgb2YgdGhlIHNhbWUgaW5vZGUs
IGluc3RlYWQgb2Ygb25lIHRocmVhZApwZXIgZmlsZSB3cml0aW5nIHNlcXVlbnRpYWxseSwgb24g
dGhlIHRoZW9yeSB0aGF0IGdlbnVpbmUgaW50cmEtaW5vZGUKd3JpdGUgY29uY3VycmVuY3kgaXMg
Y2xvc2VyIHRvIHdoYXQgdGhlIGZpeCdzIHJldHJ5L2NvbW1pdC1jb29yZGluYXRpb24KbG9naWMg
aXMgYWRkcmVzc2luZy4gQWNyb3NzIDMyIHRvdGFsIHRyaWFscyBub3cgKDE3IHdpdGggb25lIHRo
cmVhZApwZXIgZmlsZSwgMTUgd2l0aCAyLTggcmFjaW5nIHRocmVhZHMgcGVyIGZpbGUpLCBzdGls
bCB6ZXJvIHNpbGVudApjb3JydXB0aW9uLCB3aXRoIGV4cGxpY2l0IEVOT1NQQyBjb3JydXB0aW9u
IGNvbnRpbnVpbmcgdG8gcmVwcm9kdWNlCnJlbGlhYmx5IGluIGJvdGggZGVzaWducy4KCkkgZG9u
J3QgaGF2ZSBhIHRoZW9yeSBsZWZ0IHRoYXQgZG9lc24ndCBpbnZvbHZlIGVpdGhlciBhIHJlcHJv
ZHVjZXIKZGVzaWduIEkgaGF2ZW4ndCB0cmllZCwgb3IgbmVlZGluZyB0aGUgZXhhY3QgYWxsb2Nh
dGlvbi9qb3VybmFsIHRpbWluZwp5b3VyIG93biByZXBvcnQgYW5kIHRyYWNlcyBjYXB0dXJlLiBJ
ZiBlaXRoZXIgb2YgeW91IGNhbiBzaGFyZSB5b3VyCmFjdHVhbCByZXByb2R1Y2VyIG9yIGEgdHJh
Y2Ugb2YgdGhlIHJhY2Ugd2luZG93LCBJJ2xsIHJ1biBpdCBkaXJlY3RseQphZ2FpbnN0IGJvdGgg
dHJlZXMuCkJPRFkgRU5ECg==
--0000000000005820c10663158315--
