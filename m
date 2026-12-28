Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485899;
	b=BiwwuroWH1TaHPXxtiGPiA4YTpIiaTt8WZpifOgRV/zUVXSBCwdgBOeotgUOdcPK0zg3
	 HGZMXXRndZCBPQeXJbPayfTpYROvLa90h9d/OhnRKYZFOMmzzcTuk0sbrAnU/L2syuXIa
	 WBdkwQOhKGGvegmU8D27NDJfJZJRNN0/tr+bmci/+HKi1quOviZxM9W3kNXj1yH5L2eGH
	 qCRJhuAoDvDMDjdQfyPjwxT33lLPMFS2j1SUoK2wj6gGNhNG2QxZaeRtKXLzbHeK/zG0O
	 cnLuo7jfpDOc7+wIkWfEBIUs70rClPOdG/XG8MV0m96+yNeqHSN4750kpJHi4s88gwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
	b=w8MvIOvHHuUAam5uG2CQn3xqNeWPsE5qhgrnAZ5k6jySqhWWxD0renYLL5pf23jZvcm7
	 7qmSffgL8MTImDbzfvd0a94JvpZJ5B5uhPQQaWpol8Op4xQLKaqKsxPqyM1zpeGueu4wK
	 OTO86ZlD8mW1dPFQ9HnLkZi4zGE8qJm2UqMGWTI3ZBlkfea4wMahA/bmlAqjPkxVjJWJm
	 pW5KMMKioLRhjXWRqfM7rG1ZHHOlIq0tVoRlGsgM8J8pi662xOm6KIgsGfFLVFC1viG+R
	 mhnxT+KhJM0yjE6iSJPc5Q+aOFwqL5dcwYZp92nL1kFvpliC0+E2QtDFCiz8MT6YcJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPjNdcvZ;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E2F606A683
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 19:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E2F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPjNdcvZ
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86649c36fa0so5146726a34.0
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 11:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485897; x=1799090697; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
        b=lPjNdcvZZIZSTIU3EgZVIfXm6AlHPj+S/1MAPTWP08RRprMh52tdQANSmJ619vfi7O
         UDauDNrgEbbFIjMtuiGS6U7TntcJmlcZ1/JqfxrZ6VPnDUyDlDxIinUoWlhzn/BPaREh
         ys/HjNz0gZxwwuX7qfW22MY47AqJmdgRvlDIpdGKLm9BrW4rlGCUos0Z6/dXbfji7y+0
         6QeMTTfPyC0JgwsW9mmq4aowBRxaEnYubvYSBE89lA/X40sXTxDMHBjqV5nUZKtRoDwN
         8A/UhvIXwniC6fftcccvnbDGfpEENdodtMR2CnB02uFnTQ1gcmefRTKLX6T8hC24OsxG
         sAnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485897; x=1799090697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
        b=Iyl47LjvJKxEYTWEZ4CskXkhXdseVDSr15jpn137WnTi6HT4EGiT7hDV+hHDYjSFyo
         p5Oe310icrXKRLfA0pAKGnOoNHSyPugs29tgnTbBTSiu7soRjmSLLTLDnjLza11fiRuU
         F3XEElKhpM8Qhe5iAGNxz9t7p2nxTnhxNhvf/MQqxnbdx2d3gQUsIO0F0RcvSYA49CDi
         BEcyaPtHu32z+YbaJE1TsUZNM4CHjh9P4HBcsYctxp6AM/XJAhZkNSUO2telBDL6eqOI
         xyAWqbwAXrEf3xlW0ZiCJn8OQXJmnTJ6eGCdIrnkIFV6+pql35cAFCfsEtThMdHxbY0V
         FbbQ==
X-Forwarded-Encrypted: i=1; AL+hErE6xlJk/o/u/3TfrQjLYFuOX28NBh8GBx0tSwsUGBp/RdcKoXiEs9CKb7neG5Xh5RV5uZjloT0nYSIOkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEQAQSzmapuP/87xqRKJT8HAdRNt6eD+3v0d3B7zoN3zVmkAclE
	hpoO86wFPCIlZeO02rlvek+W9d41b8a0NTyv6CrZ7qwgdzIyY9Kkr58O
X-Gm-Gg: AZFdTZdgQVt3uvpziVxW6+WF3W+Lv6fgU41ZxDhkWWCv/gp0qywXPhjKHRN+lA5tkHT
	HBCMlEp0JTcp+/yallp7j55spffn6C3J61kmQzEsj1idMjxH+0n4e0tZ6B4xSzDEXpScqdueIJc
	9vJ19PLuKuaJZa4FhANx3B3Bp6EqFVF4/a25u1Gcil67jRJRMZjX5wRomXrP+kWeTP950JpArly
	DeWPK1YqqWsMz65P8uSET5MgLjBffzvZdBMKYRN49NOD+zyRK76HKSqytXQVj/eZ8DGGENZ0ooF
	ZqKz2bm3N/56IFoLO3GxhMqPBcwG8lQjV8yG2M+3HqHxxY1ozGUnE+dlCapsswqfGaoaQrtIwKD
	VzvbAh94FoedMLPKgcHk8q/6yaM+WoVCLRtYgsU68rCaS8fr2bSCKVGz274GTKFm4NDiPvw8b1i
	28ZOWhAu9S5f/jej+tN5oD6y9sjbYqvZplU6401N86ywA8C3AtmS/L9SEVRDQQI5FrCMfnKZ1sd
	bEOkuzJwYuhjebwJdNTstCDakvyS74c0BbNFJJA39jFzhkSfYRznMaPehUWRHTF70RGGJp+0hWj
	mGnsIu7eKKdc6YTbYxDNcEXij1MtMpwxzHG5dpIzvoQiTToCYPxI2zSvxsTu1y9RWV9zfJnWnbc
	69tsWk5PsyLZ8VTU=
X-Received: by 2002:a05:6830:270b:b0:866:21ef:66e0 with SMTP id 46e09a7af769-8667b645be2mr14627921a34.37.1798485897543;
        Mon, 28 Dec 2026 11:24:57 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm27914152a34.4.2026.12.28.11.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:24:57 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: boris@bur.io
Cc: linux-btrfs@vger.kernel.org,
	regressions@lists.linux.dev,
	dsterba@suse.com,
	mason@kernel.org,
	fdmanana@suse.com,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] btrfs: abort the transaction if the system chunk array is full
Date: Mon, 28 Dec 2026 19:24:07 +0000
Message-ID: <20261228192407.618242-3-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
References: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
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

btrfs_chunk_alloc_add_chunk_item() inserts the chunk item into the
chunk tree, sets BLOCK_GROUP_FLAG_CHUNK_ITEM_INSERTED, and for a SYSTEM
chunk it then calls btrfs_add_system_chunk() to copy the item into the
sys_chunk_array of the super block. If the array is full, that fails
with -EFBIG, but the chunk item stays in the tree.

Since commit 79bd37120b14 ("btrfs: rework chunk allocation to avoid
exhaustion of the system chunk array") check_system_chunk(), now
reserve_chunk_space(), calls this for a new SYSTEM block group and
ignores the result. Because of the flag, phase 2 of the allocation
skips the block group too. It is used for the chunk tree, the
transaction commits, and the next mount fails with "failed to read
chunk root": the tree blocks are in a chunk that the super block does
not know.

Abort the transaction at the place of the failure, so that this state
never reaches the disk. In the test of the previous patch, without that
patch, the allocation of the 22nd SYSTEM block group then ends with a
transaction abort, 21 chunks are in the array, the filesystem mounts
and btrfs check finds nothing.

Such a filesystem gets rid of the block groups at the next mount with
the previous patch. If a balance was interrupted, it can need
"-o skip_balance" for that mount: the resumed balance wants another
SYSTEM chunk before anything is removed.

Fixes: 79bd37120b14 ("btrfs: rework chunk allocation to avoid exhaustion of the system chunk array")
CC: stable@vger.kernel.org # 5.15+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---

Notes:
    Refusing the chunk in btrfs_create_chunk() instead was tried in the same
    test. The filesystem then goes on until no byte of SYSTEM space is left,
    and every later mount aborts with -ENOSPC at the first block group
    removal. The abort here stops while the space for one more chunk tree
    update is still free.

 fs/btrfs/volumes.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143f58002..f50988e43ee25 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -6447,8 +6447,16 @@ int btrfs_chunk_alloc_add_chunk_item(struct btrfs_trans_handle *trans,
 
 	if (map->type & BTRFS_BLOCK_GROUP_SYSTEM) {
 		ret = btrfs_add_system_chunk(fs_info, &key, chunk, item_size);
-		if (ret)
+		if (unlikely(ret)) {
+			/*
+			 * The chunk item is in the chunk tree already, and the
+			 * caller in reserve_chunk_space() ignores errors. Tree
+			 * blocks in a chunk that is missing in the array of the
+			 * super block can not be found at mount time.
+			 */
+			btrfs_abort_transaction(trans, ret);
 			goto out;
+		}
 	}
 
 out:
-- 
2.56.1

