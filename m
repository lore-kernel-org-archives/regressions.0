Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141832;
	b=PM+KvbkIuXhKbyK4Q+Oi6JVfCQxT2Rf1zBPgtPvljAKNfhshkf68rS7UCnP4Qe7e4ln8
	 KT2pjOVipdvzHBRpvaej771x2/aFQ2tfPFbkr8OvMKDVnQtruoz+o/4lxO+8d7o7qyKGa
	 hIKEBZQ8ogEiE/PSo1bjNp8JJRrFvBIqWhKZfiRf5L8eMvzi7kgw+rvXF+tlqmc51SRWL
	 uz8CbWKoP18cNUicBfVCiuZ/G2OTcBvilsDYIVxx9wpE6Qtcf00V7ghXr/XWTaqekGs5K
	 gTdksvqX60qwL6WCnyMAtiDAOmgxnktJyl8El//D/F+T8tQkZolZQSuTIVPVWNyD2fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
	b=wJjaCJy4zTpe7TGAUuxIxlqX1WChuVGCCxqMmnhO8z6iHPQqU49SYUeBtMTeqKRlmItk
	 4VsViGGeJHH2gza10cacqUwDS09MYjgQ3IqNXRYScdCH49y95w+4cWIYWnE1NhxYLO8D+
	 qLTxvHHHoudo7pqYqTKylfOj4GMZ+Yhc6jY+EmFYQw3JhUBcV6Nhs+etkaC708jT+QBq6
	 VJtllkLy5pDGHPPgp0iYsVE7kKImMRRx32h9WXFY4WXDuCQrN4v7iilka4vSSjuiUJ7Qn
	 /4pj0H47oCwTruW6sjMBFIRLv8z4DqjRpjf1faMgxBwUBMOwv8H/SKgVXcKRdj0JmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/l9yuxe";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047BC606A325
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/l9yuxe
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so11528778f8f.2
        for <regressions@lists.linux.dev>; Tue, 01 Dec 2026 08:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141830; x=1796746630; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
        b=s/l9yuxeFwcy5jUUVzOEPBXL5M2OEfnN3XWgoG2J27hS77FMu69zreCBpmWuBGlt3E
         tB4t9YSzAmcEL1alVKzrDcktCDv25MMsS1ctVUhXp5by01x2nFS53rwU6arLKI1saj85
         LROe3U4TT4MAy9sopPn1B9nJjMxgphxI3uFYCAinC3twlPIcOYGWGgMjJpyKQCNRsK92
         TrTRJdq+/g22AB2lOxmWNaHsLlrHDlY1w/5z9Dx678ZFQsKD49ldkbf3VcKkxOj1H+t3
         2XsAPkuFRtXhkpAa/y/K5rq0t0Oq+L7AVpkTd6o49AJ10lcDGOQRmFH+q3HJOoDEvYAY
         rdQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141830; x=1796746630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
        b=EQRD+kvU+IQpRaHxbOoz0EJgHUnda/NdRy5rDb5vsXYSuIrbrUQrmnDSYAso538cqH
         XEc1EQnOgZGaJuCUcQ06AiWNB+vlXkRja5rvqMx7tZ3Z8bDBq3CdVtRjNsW4qecsXhKw
         0yD5tjMvmrXK1eY8q5PsrPqAM4+LAMJ4DgIctC9+g7O5OsROtK4c7fDhzI/GlXuBQ0fy
         wCsFV8A7qjzC0TvbufUwIrnI5y3AbAlp3JdKzDkYWGzPELA2FC26KKWBuZ10GcjelpVV
         73ByGH3C/PSuYdD1GejQzrSeKFQNN/tasma1EDF4g21GYs4POcke/ekFpP83xqwYP993
         Vrhg==
X-Forwarded-Encrypted: i=1; AL+hErEQ2Yl8okpA7p8yAvvtqBFBTwxFA8vXchMTj035YsR56JfV48H1eBXKDG/rIeKhVCtwFDDKXbiPkpFJ6w==@lists.linux.dev
X-Gm-Message-State: APuU4Z91CdYVGJ6Z75QxKUH5CNV9GwX4xjbnN2lyHcHBRHCvF66K83Sv
	FfBoqKu4tYPJFpC3kz/IwpGvjCSA2Wodc4s47eHgJVLXVbUPyAy/qM42
X-Gm-Gg: AZFdTZd2o82ltCKGHdxnWAogzq5j0jVRFc31MkIt85lzvG3GopZVHaKH7tEZdIxz+6i
	cqoW4CAymRvGN5L8Rztq+NNhPK4tHwoKGWAtAXANnqzvkoucM2Gd+BV3SlXstI2ABkXDom51KAz
	MLqr1lYTNE3I0px5SOWj61zRMDF8Nl58Hk5oat590mItwk7nPrXhLAC2SZmrcfUwa1qlJoX6eoh
	JgI7+L+DCmoeT7Wxai2WXnsxFG7DCjNW0dw+FtvxFRjNv14MnMKauOcJj0PKFDV6lh5QcnVeyX5
	KGRxysZLWJURAKqO2fddMmxdzeDPzbHVosrvsMtSZMsWBqUbvxac4ZM/KJBx+NaxFHv3MOhEUnT
	1mfww/z0eRfQuVSG3xHK35OvOMr2byWYrbmTRHbfF4vsfUlxIByB5ijpQewflWf9knqba/rR415
	FqISu/RtGvVe2Laqr63c/jbJ590Q0Sy7SJZW/o2u7biCMmzQNJT4aT4t2zgg3iG38Nx4z1pSD5T
	Mnxve0IShFkg1I0MQMkKXXznxU4YIBNblpGHfc58T7AeeHLkzMG3Y2oYq+GGe7pz2Ai9iV92+qS
	ql8GK+Zh50MMy0Yqri8Skrk/5yLmSOHiWUbxJxSQcH2C776rrnpDxBaZfmENOtbJ2dmFhdwLNAj
	KQTJOj9qZOrLzoOGa/66nyFUAm6IkyZyaT/kifDVsWhIa8DkOkBtV6zpPuo9SPFS6/kP3mr5N9i
	GFj1U2jWj9fNxX
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr823087145e9.18.1796141830069;
        Tue, 01 Dec 2026 08:17:10 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm705182455e9.0.2026.12.01.08.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:17:09 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>,
	stable@vger.kernel.org,
	yangqixiao <yangqixiao@inspur.com>
Subject: [PATCH v3] ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans again
Date: Tue,  1 Dec 2026 19:16:58 +0300
Message-Id: <20261201161658.6286-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and
size_t in tool_peer_mw_trans_write") changed the format of the
peer_mw_trans parser from "%lli:%zi" to "%llu:%zu". Unlike %lli, the
kernel's vsscanf() parses %llu in base 10 only, so an address written in
hexadecimal is read as 0, the ':' in the format no longer matches, and
the write fails with -EINVAL.

This breaks the usage documented at the top of ntb_tool.c
("echo 0xADD0BA5E:16384 > $DBG_DIR/peer0/peer_mw_trans0") and the NTB
selftest. tools/testing/selftests/ntb/ntb_test.sh writes back the "DMA
Address" that mw_trans<N> prints with %pad, i.e. in hexadecimal. As the
address format comes from ntb_tool itself, the first memory window test
fails this way independent of the NTB hardware driver:

  Running mw0 tests on: 0000:00:04.0 /  0000:00:05.0
  ntb_test.sh: line 117: echo: write error: Invalid argument

Split the input at the ':' and parse both fields with kstrtou64() and
kstrtoul() in base 0. Both fields again take decimal, 0x-prefixed
hexadecimal and 0-prefixed octal, as they did with "%lli:%zi" before
that commit and as every other number ntb_tool reads does (kstrto*()
with base 0, or %lli). Unlike with "%lli:%zi", a negative value,
whitespace around a number and anything after a number (except the
newline from echo) are rejected; a malformed size no longer reads as 0
and unmaps the window. Document the rule next to the usage example.

Found by running the NTB selftest against a virtual NTB device in
QEMU; the fix was tested the same way: the unmodified selftest passes,
hexadecimal addresses and sizes are accepted ("0x1000:0x1000" maps 4096
bytes), and "-1:16384", "0x1000:-1", "0x1000:16384x", "0x1000:",
"0x1000" and ":16384" are rejected.

I directed an AI coding assistant (an LLM), which analysed the
regression, drafted the fix and this changelog, and wrote and ran the
QEMU tests; I reviewed and tested the result.

Fixes: 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and size_t in tool_peer_mw_trans_write")
Cc: stable@vger.kernel.org
Cc: yangqixiao <yangqixiao@inspur.com>
Suggested-by: Koichiro Den <den@valinux.co.jp>
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---

Notes:
    v3:
    - Parse the size with kstrtoul(base 0) as well, so "0x1000:0x1000" maps
      0x1000 bytes instead of reading the size as 0 and unmapping, and
      anything after the size is rejected (Koichiro Den).
    - Both fields now use base 0, as before 21fbdc4d0b1e and as the rest of
      ntb_tool; document that in the usage comment (Koichiro Den, Dave Jiang).
    - Describe the AI assistance in the changelog instead of the tag used
      in v1 and v2, following Documentation/process/generated-content.rst.
    
    v2:
    - Keep rejecting a negative address: split at ':' with strsep() and
      parse the address with kstrtou64(base 0) instead of going back to
      %lli (Koichiro Den).
    
    v2: https://lore.kernel.org/all/20261127154157.3541-1-kaynak.oguzhan0@gmail.com/
    v1: https://lore.kernel.org/all/20261126031506.165973-1-kaynak.oguzhan0@gmail.com/

 drivers/ntb/test/ntb_tool.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/ntb/test/ntb_tool.c b/drivers/ntb/test/ntb_tool.c
index 7a88014..7a0f497 100644
--- a/drivers/ntb/test/ntb_tool.c
+++ b/drivers/ntb/test/ntb_tool.c
@@ -168,6 +168,8 @@
  * root@peer# head -c 7 $DBG_DIR/peer0/mw0
  *
  * # Map outbound memory window/check it settings (on peer device)
+ * # (address:size; like the other numbers here, each may be decimal,
+ * # 0x-prefixed hexadecimal or 0-prefixed octal; a size of 0 unmaps)
  * root@peer# echo 0xADD0BA5E:16384 > $DBG_DIR/peer0/peer_mw_trans0
  * root@peer# cat $DBG_DIR/peer0/peer_mw_trans0
  *
@@ -926,8 +928,10 @@ static ssize_t tool_peer_mw_trans_write(struct file *filep,
 	struct tool_mw *outmw = outmw_wrap->mw;
 	size_t buf_size, wsize;
 	char buf[TOOL_BUF_LEN];
-	int ret, n;
+	char *addr_str, *size_str;
+	unsigned long val;
 	u64 addr;
+	int ret;
 
 	buf_size = min(size, (sizeof(buf) - 1));
 	if (copy_from_user(buf, ubuf, buf_size))
@@ -935,10 +939,20 @@ static ssize_t tool_peer_mw_trans_write(struct file *filep,
 
 	buf[buf_size] = '\0';
 
-	n = sscanf(buf, "%llu:%zu", &addr, &wsize);
-	if (n != 2)
+	size_str = buf;
+	addr_str = strsep(&size_str, ":");
+	if (!size_str)
 		return -EINVAL;
 
+	ret = kstrtou64(addr_str, 0, &addr);
+	if (ret)
+		return ret;
+
+	ret = kstrtoul(size_str, 0, &val);
+	if (ret)
+		return ret;
+	wsize = val;
+
 	tool_free_peer_mw(outmw->tc, outmw->widx);
 	if (wsize) {
 		ret = tool_setup_peer_mw(outmw->tc, outmw_wrap->pidx,
-- 
2.34.1

