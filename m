Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=95.168.196.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992091;
	b=NcGD4fCqTbX6mwLVtduNC/rpJUsCknnZPGQpFT77UmIxm85r2i9lAjG4iirMytgsuMqD
	 O6h1uig/XyECHUBkanb8uG1vyuPyHS84cLBZybuXP3MhAa1dDtQIqU9yl69dHYDWzZH0q
	 7zFCeLWjHZ/M6s7FEQ73Dz1KH2nMqJA6P8fQSm+1amF7t4a+tlYuYxVrDnnQkfQ1xaEu+
	 7FR/jcod5pujIYOI+TGk6UQQK2jO57wLvJ1egWelJ32yNb0LYvFVy2TQJpvqdL7/tyF/q
	 +ReKGpe4ZV3WDDm1dhBDByKrfoBDuGftNfyA8vCnG2jMVotzhNKNTXyWaJ6ZUY9IuFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992091;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CTCH;
	bh=XWXSxO47HMYbBpqPOhRf11CAPPQe14ZeSTHsQriIKxI=;
	b=5D/m2ap6+9599qb59D0ahCsz27Tb8VpQil9OHujwZM9FzxxjJgeyKS2Vt4q4mhBVcQCu
	 1K8LSftFm7c6D63MYkHfnQ5q0yYM+3fNZjJtyq6ZhC4zachyb6Cf7GOwzgkNgYQfBRbQL
	 lhWtXVsM8w8ynWvRAPf8ewFmjl9MAy9gLCIuLE2+8xpEBSf3qKXxZcFk5KywAWRTC8upK
	 UGcl0KVmEu1Gl6jc/XG8WK/c3B3n89SHbjSX5LiKEPVqbKZ7b1HoDlaehcZCxN+iTaGl7
	 YhKmCLEeyHnC34ZQI8M9rv0mh57FGtFELl8tdYejJfK6EbVk6VFL/dlurF5f3+f/vtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cdn77.com;
	spf=pass smtp.mailfrom=cdn77.com;
	dkim=pass header.d=cdn77.com header.i=@cdn77.com header.a=rsa-sha256 header.s=dkim2019 header.b=vOjrSaUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=95.168.196.40
Received: from mail-internal.sh.cz (mail-internal.sh.cz [95.168.196.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0917A606A334
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 02:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0917A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cdn77.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cdn77.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cdn77.com header.i=@cdn77.com header.a=rsa-sha256 header.s=dkim2019 header.b=vOjrSaUP
ARC-Seal: i=1; a=rsa-sha256; t=1797992087; cv=none; d=cdn77.com; s=dkim2019;
   b=m1jvbxyNBB5vpiUhMQJ05F3ViSNZRRN5oPrukFUdujwW71c4+moEdHBQRELFzPnAYNpWaKzHJ0CbDw1KEuLyEbbgxlMAzp4zmrTXcIpsQi18qJPRc7DCqlDdl2XkLz2VTGfiLund0jXeBlAKPqNz0Fwtp/aoLbKEL4S9xHldGHA=
ARC-Message-Signature: i=1; a=rsa-sha256; s=dkim2019; d=cdn77.com; c=relaxed/relaxed; bh=XWXSxO47HMYbBpqPOhRf11CAPPQe14ZeSTHsQriIKxI=; h=to:from:subject:message-id:date:mime-version:dkim-signature;
   b=/8cpsjX/1Go+3wlAhOAxnq1xLLjNKKKhBWRrf1CPlRg8gMXyDLDndzOT+DPrcEX24WEjQWYY5LYA8CKATVg0Z0ucVVS7HGtwIq0eFGIphFWiyI2Yo+pUwophDts16NvoprUZQcyKEBATfpD6DbLaUwvW1/KAalMD9J+dJT2F9/A=
ARC-Authentication-Results: i=1; mail.sh.cz; arc=none
DKIM-Signature: v=1; a=rsa-sha256; t=1797992087; x=1798596887; s=dkim2019; d=cdn77.com; c=relaxed/relaxed; bh=XWXSxO47HMYbBpqPOhRf11CAPPQe14ZeSTHsQriIKxI=; h=From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Transfer-Encoding:In-Reply-To:References;
   b=vOjrSaUPEMjG+jvbh1ZchVvLR/opta0WkonlbGS4FPdwgaJg3hdrA/410gdW2adwwiGdrLVa0uK5BZYdEDrJYRpLfWo2gZBwYJWOliz9urm78BaG3qkXWVYHl3PU9lLjwgl1Cx/fSUOxIoTuEQ8jIhljv6mAlFCcpLqVOI2SLdY=
Received: from thunkpad ([78.44.198.142])
        by mail.sh.cz (14.3.0 build 16 ) with ASMTP (SSL) id 202612230314463292;
        Wed, 23 Dec 2026 03:14:46 +0100
From: Matyas Hurtik <matyas.hurtik@cdn77.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 1/2] io_uring: retry running local task_work when a push gets in the way
Date: Wed, 23 Dec 2026 03:14:33 +0100
Message-ID: <31003f9b0389f1a59a6de0985d66f1925e448879.1797991871.git.matyas.hurtik@cdn77.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223020859.321849-1-matyas.hurtik@cdn77.com>
References: <20261223020859.321849-1-matyas.hurtik@cdn77.com>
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
X-CTCH: RefID="str=0001.0A2A07A7.6B2B2E97.0026,ss=1,re=0.000,recu=0.000,reip=0.000,cl=1,cld=1,fgs=0";
 Spam="Unknown"; VOD="Unknown"

mpscq_pop() returns NULL on an empty queue, and also when a push takes
the tail while the last node is being detached. A run of local task_work
stops popping on that NULL. If it has already run as many entries as it
was asked to wait for, which may be none, it returns with the rest queued:

  submitter                           producer
  // work list: A; eventfd read
  io_uring_enter()  // GETEVENTS, min_complete 0
    mpscq_pop()  // head == A
      READ_ONCE(head->next)  // NULL
                                      io_req_local_work_add(B)
                                        xchg(&q->tail, B)  // A
                                        WRITE_ONCE(A->next, B)
                                        // list not empty: no signal
      try_cmpxchg(&q->tail, &head, &q->stub)  // fails; pop returns NULL
    // nothing ran: no CQE, no eventfd signal
  epoll_wait()  // on the eventfd

On a DEFER_TASKRUN ring, a producer signals the eventfd and wakes
ring pollers only when it adds to an empty queue. A task waiting for
either before calling io_uring_enter() can sleep with work queued.

Check whether the list is empty and retry the pop if it is not, as the
other two mpscq_pop() callers do. Remove the now redundant outer
cond_resched().

Backports need commit 68a95c396889 ("io_uring/mpscq: disable preemption
while pushing").

Fixes: d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Matyas Hurtik <matyas.hurtik@cdn77.com>
Closes: https://lore.kernel.org/r/20261223020859.321849-1-matyas.hurtik@cdn77.com
---
 io_uring/tw.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/io_uring/tw.c b/io_uring/tw.c
index 41b3b9422d41..a0a8eeca0220 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -330,8 +330,13 @@ static int __io_run_local_work_loop(struct io_ring_ctx *ctx,
 		struct llist_node *node = mpscq_pop(&ctx->work_list, &ctx->work_head);
 		struct io_kiocb *req;
 
-		if (!node)
-			break;
+		if (!node) {
+			if (mpscq_empty(&ctx->work_list))
+				break;
+			/* A concurrent push can make a nonempty queue look empty. */
+			cond_resched();
+			continue;
+		}
 		req = container_of(node, struct io_kiocb, io_task_work.node);
 		INDIRECT_CALL_2(req->io_task_work.func,
 				io_poll_task_func, io_req_rw_complete,
@@ -353,14 +358,6 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
 	if (ctx->flags & IORING_SETUP_TASKRUN_FLAG)
 		atomic_andnot(IORING_SQ_TASKRUN, &ctx->rings->sq_flags);
 again:
-	/*
-	 * If the last loop made no progress while work is still pending,
-	 * a producer has published a node but hasn't linked it into the
-	 * queue yet (see mpscq_pop()). Give it a chance to finish rather
-	 * than spinning on the queue.
-	 */
-	if (unlikely(loops && !ret))
-		cond_resched();
 	tw.cancel = io_should_terminate_tw(ctx);
 	min_events -= ret;
 	ret = __io_run_local_work_loop(ctx, tw, max_events);

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
