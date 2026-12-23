Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=95.168.196.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992101;
	b=fYJ+bOiIuQ8HSJVpuuUEeEMPjlapkj8EaUEAvWeGc0BJvJuHO2dcY2RdXMhFcIk/KNxo
	 BuGXloj63MBU/LY0vN7fIKcqn2t6XOtZwRmY5swATZFKWiFW3KkVYtu5vif/9Onmw4NyO
	 GsKik44KjzY9H9YVc0JHAOz0+N9AOW0r/SlKtmuD0X89roSKr5/2rwF1jy5nlRRbDWb7D
	 U7bYh/lvp7DfoyMSfhd6MTN3RJns5xi56Em22F21qKzp3TTOaNy4EJgfVupQjo47ssd4b
	 ihbO4YsoR85F7HIUqNY4xC2TxBcOaA84+3wSc3kXqSkv1Q6GjWxryeH/0v4jWD7cpIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992101;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CTCH;
	bh=i4lJGzx3WUPk0LOlJangb/R20k+IVW/GjX9L7xPHN0Y=;
	b=vHdZAVqN92ckZDnCsGygAvTPrbUzdXMD9oXkHWG+KEJ7wWcLBUAYIN/DxsMP5xDlDl25
	 gnDlCtJ0gfjS1IQ/SS8W2VA4hMRggwvDpMR6v7jal7LugUQXnvYsqXB37+HOEOmdoSpI9
	 v1JjAKg5/512zh1uHMtOwSMY7SzsSfvAj7DbpxlPeuAy2Fe7LSjtpR11NtoPVfren58Qt
	 WwXNV7SUSsbPdQHKuqY+ipnO5XQZaV30QH/J0qXnoHrCleTzB1HLMotLXy2REgpNlxEMN
	 kXuKVcbYLKFjVM/rv/o0FGlkBta5z4GP1zT7r7r+lWPqY+kZsc79KbjBAwyvDbLyVWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cdn77.com;
	spf=pass smtp.mailfrom=cdn77.com;
	dkim=pass header.d=cdn77.com header.i=@cdn77.com header.a=rsa-sha256 header.s=dkim2019 header.b=SAbaV1kh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=95.168.196.40
Received: from mail-internal.sh.cz (mail-internal.sh.cz [95.168.196.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952EC606A336
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 02:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952EC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cdn77.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cdn77.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cdn77.com header.i=@cdn77.com header.a=rsa-sha256 header.s=dkim2019 header.b=SAbaV1kh
ARC-Seal: i=1; a=rsa-sha256; t=1797992095; cv=none; d=cdn77.com; s=dkim2019;
   b=oZtx0wP1k4YWgyRkHyOfBsdNRnXgVhnSVmFGQZ58txjd9OAeJhkQyRxrXRVuODZ5rb3L2ZhCtVenDntzpXfCrbjFilbq5N6rxc01kpxs2Ho6aBKhnfHoIgbW1oZP3CRtgY6L8/dgodzGi3PDOpD6ez1jOFpAF6Mu7Xc+e0KLSPE=
ARC-Message-Signature: i=1; a=rsa-sha256; s=dkim2019; d=cdn77.com; c=relaxed/relaxed; bh=i4lJGzx3WUPk0LOlJangb/R20k+IVW/GjX9L7xPHN0Y=; h=to:from:subject:message-id:date:mime-version:dkim-signature;
   b=V8/IQTFhUGQ1WTnvNF6WGDJx4rywxDHhcJ3G0o2a/2By1w+d9CObokQjllxMP6m3PWDEgTFZVH99EKcTETQKNtEhpPfUkQUcc0WuebvP8plDIBatsIbom2+ckl8t+dpvMKV7p1m7PIAMcvx5YF0Yb4rVexwOjcxfg3YwE2qcuu0=
ARC-Authentication-Results: i=1; mail.sh.cz; arc=none
DKIM-Signature: v=1; a=rsa-sha256; t=1797992095; x=1798596895; s=dkim2019; d=cdn77.com; c=relaxed/relaxed; bh=i4lJGzx3WUPk0LOlJangb/R20k+IVW/GjX9L7xPHN0Y=; h=From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Transfer-Encoding:In-Reply-To:References;
   b=SAbaV1khZv6nFHPSQqrsoRjPUK1rI5aR3EY3OggPPzFg6alDRwsEDTMFBo0tTM4A6kKYI791/Kx8a8ie5SzEO8U0KwQVTyQCO9QlElgC9cNX0eOv+u5/iHrsXaENeLguNqfUlHgEscyTjvfnvsZE2dEJAuuap3iLvtQD0kj3fHc=
Received: from thunkpad ([78.44.198.142])
        by mail.sh.cz (14.3.0 build 16 ) with ASMTP (SSL) id 202612230314543318;
        Wed, 23 Dec 2026 03:14:54 +0100
From: Matyas Hurtik <matyas.hurtik@cdn77.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 2/2] io_uring: announce the local task_work that a run leaves behind
Date: Wed, 23 Dec 2026 03:14:34 +0100
Message-ID: <95665138e3a5246b81b7cca6362c5ffb51367296.1797991871.git.matyas.hurtik@cdn77.com>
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
X-CTCH: RefID="str=0001.0A2A0F1F.6B2B2E9E.008C,ss=1,re=0.000,recu=0.000,reip=0.000,cl=1,cld=1,fgs=0";
 Spam="Unknown"; VOD="Unknown"

On a DEFER_TASKRUN ring, io_uring_enter() with min_complete == 0
runs at most 20 local task_work entries per run. They may post no
CQE or even complete nothing. Producers signal the eventfd and wake
ring pollers only on an empty queue, so a task waiting for either
can sleep with work queued.

For example, 21 nops complete through task_work, the first 20 with
IOSQE_CQE_SKIP_SUCCESS. The task reads the one eventfd signal and enters
the kernel without waiting: 20 entries run, no CQE is posted, and the
eventfd stays silent with one request queued.

The limit is from commit f46b9cdb22f7 ("io_uring: limit local tw done").
Since commit d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
what a run leaves stays on the list producers add to, so the next add is
silent too.

When a run stops short of the end of the list, signal the eventfd and
wake the ring's pollers, as a producer does for a first entry. Such a
run makes up to two more calls.

Fixes: f46b9cdb22f7 ("io_uring: limit local tw done")
Fixes: d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
Cc: stable@vger.kernel.org # 7.2+
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Matyas Hurtik <matyas.hurtik@cdn77.com>
Link: https://lore.kernel.org/r/20261223020859.321849-1-matyas.hurtik@cdn77.com
---
Cost, measured with batches of 64 task_work nops run 20 at a time, in a
VM: the median of seven runs, in ns per nop without and with this patch,
was 38.9 and 38.9 with no eventfd, 41.2 and 41.7 with one registered,
and 42.6 and 44.0 with it also in an epoll set; another set of runs
gave 42.5 and 44.2 for the last. The epoll median was higher in both
sets; the size of the effect is uncertain. Nothing reads the eventfd or
waits in epoll in that benchmark.

The test for this patch is capped-run.c, below, indented by four spaces.
It needs liburing:

    gcc -O2 -Wall -o capped-run capped-run.c -luring
    ./capped-run; echo $?

Without this patch it prints "left behind: one request queued, eventfd
silent" and ends with status 1. With it, it prints "ok: the eventfd
announced the request that was left" and ends with status 0.

    // SPDX-License-Identifier: MIT
    /*
     * On a ring with IORING_SETUP_DEFER_TASKRUN, each get-events-only call in
     * this test runs at most 20 entries of the work list.
     * Is the owner told when such a run leaves a request behind?
     *
     * Exit status: 0 it is, 1 it is not, 2 anything else.
     */
    #include <err.h>
    #include <errno.h>
    #include <liburing.h>
    #include <poll.h>
    #include <stdint.h>
    #include <stdio.h>
    #include <string.h>
    #include <sys/eventfd.h>
    #include <unistd.h>

    #ifndef IORING_NOP_TW
    #define IORING_NOP_TW	(1U << 4)
    #endif

    #define CAP	20

    /* For calls that return a negative error number. */
    static void check(int ret, const char *what)
    {
    	if (ret < 0)
    		errx(2, "%s: %s", what, strerror(-ret));
    }

    int main(void)
    {
    	struct pollfd pfd = { .events = POLLIN };
    	struct io_uring_sqe *sqe;
    	struct io_uring_cqe *cqe;
    	struct io_uring ring;
    	uint64_t count = 0;
    	int ret, i, told;

    	check(io_uring_queue_init(64, &ring, IORING_SETUP_SINGLE_ISSUER |
    				  IORING_SETUP_DEFER_TASKRUN |
    				  IORING_SETUP_TASKRUN_FLAG),
    	      "io_uring_queue_init");
    	pfd.fd = eventfd(0, EFD_NONBLOCK);
    	if (pfd.fd < 0)
    		err(2, "eventfd");
    	check(io_uring_register_eventfd(&ring, pfd.fd), "register_eventfd");

    	/*
    	 * The first CAP requests post no CQE: a CQE signals the eventfd as
    	 * well, and that would hide whether the request left was announced.
    	 */
    	for (i = 0; i <= CAP; i++) {
    		sqe = io_uring_get_sqe(&ring);
    		io_uring_prep_nop(sqe);
    		sqe->nop_flags = IORING_NOP_TW;
    		if (i < CAP)
    			sqe->flags |= IOSQE_CQE_SKIP_SUCCESS;
    	}
    	/* IORING_SQ_TASKRUN is clear: this does not ask for completions. */
    	ret = io_uring_submit(&ring);
    	if (ret != CAP + 1)
    		errx(2, "io_uring_submit: %d", ret);

    	/* The first request signaled the eventfd. Take that and enter once. */
    	if (read(pfd.fd, &count, sizeof(count)) < 0 && errno != EAGAIN)
    		err(2, "read");
    	if (count != 1)
    		errx(2, "eventfd count %d after the submit, not 1", (int)count);
    	check(io_uring_get_events(&ring), "io_uring_enter");
    	if (io_uring_cq_ready(&ring))
    		errx(2, "a CQE after the first enter, the run was not capped");

    	told = poll(&pfd, 1, 1000);
    	if (told < 0 || (told && pfd.revents != POLLIN))
    		errx(2, "poll: %d, revents %#x", told, pfd.revents);

    	/* Told or not, the last request must be there and complete now. */
    	check(io_uring_get_events(&ring), "io_uring_enter");
    	if (io_uring_cq_ready(&ring) != 1)
    		errx(2, "%u CQEs at the end, not 1", io_uring_cq_ready(&ring));
    	check(io_uring_peek_cqe(&ring, &cqe), "io_uring_peek_cqe");
    	check(cqe->res, "IORING_OP_NOP");

    	puts(told ? "ok: the eventfd announced the request that was left" :
    		    "left behind: one request queued, eventfd silent");
    	return !told;
    }

 io_uring/tw.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/tw.c b/io_uring/tw.c
index a0a8eeca0220..c9fe8c4850f0 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -368,6 +368,13 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
 	io_submit_flush_completions(ctx);
 	if (io_run_local_work_continue(ctx, ret, min_events))
 		goto again;
+	/* Producers only notify on an empty queue. Reannounce pending work. */
+	if (!mpscq_pop_emptied(&ctx->work_list, ctx->work_head)) {
+		if (ctx->int_flags & IO_RING_F_HAS_EVFD)
+			io_eventfd_signal(ctx, false, false);
+		if (ctx->int_flags & IO_RING_F_POLL_ACTIVATED)
+			io_poll_wq_wake(ctx);
+	}
 
 	trace_io_uring_local_work_run(ctx, ret, loops);
 	return ret;
