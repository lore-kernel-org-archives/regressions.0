Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405796;
	b=DlFhI7uMGgfiPcRxWcz6Eo4luIC1zc5tGbIN+ZjL7s2VNASjA2LBdLOmmsNYI4POFRij
	 9NYVE4zvjD/J3BwSFZTul17xED1c+bqTg4XpPUahR6i9HqQQwMvZQrDwmcX1WkxxSV6V/
	 UnLrlVrN4zPowMcJN9DeRUIsgjcItFjAaChhZFQVEANn5RJDP57zyureao3tbcspYqpUi
	 cpxxm+7VS3SUdpnMqnWnMuGO/dGU2bVj1WD6N9EbzBPJU8wqmTCiJ33rrCxlVjzpj6Og/
	 eUXJAGYZ8a6D5s6+eN+3IsxF+j6Kd2SSaZoawUsCZ4KvQNce1JtuPg2cfuWODqbavpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
	b=EX78T0m54kORVEKsl/9i/D0WPSopucyreaAHDg9s++ewF8YjYOIc1IcO3V2r63uC62MS
	 yuYN7yACF0pLqaKEq7ntSlCbuXHDx/oeGHU3AMjVRMAkY4GP0uQ8+JhQOvN0/0QnL3tUS
	 ppQ6Qv9MwP8GFq7r+izQhf8RSIAuKZe2HymZywczsR9/rhoIFtp18Ti6C2Qd1nODC+6gT
	 RRgMrFk22NvE7dq+yxZT8RldNtq5fv3hf/Eb6h/wchKjhF3kAVIawkHimJKSnDC59WNme
	 6DPp3QMRaSIE9ZoICZCyL6sZrN9tsU9WVwd+1EWBZfwrW3OYcvAS431J2blPhxYZ7wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nu9SNYLL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E544F606A32C
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 17:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E544F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nu9SNYLL
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55be673e029so319651cf.1
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 09:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405795; cv=none;
        d=google.com; s=arc-20260327;
        b=f6EN8zTmcnBUE4xpQaqMXmXm9Q0pzz18S7+bpUu1Un98Qtigjhvrf9Jj48RlJxdbxP
         pyZQQWfDv0b2F7QpL5DAI+NHtNmoPHIePji8+mfzz2XCv9s2Dj+re51gpHuDs+3t1XEh
         wc3gNSrGJPe0ZAOBlpOUNbhSpY0FuYwiHeZm0KhJ2hAYojUBVMYoUmYyzW1zYc2F1/np
         2jcFhGpt3vDk0L6BOH+lhDBo+wvbZHek4wa/NVE17Lze/6Du7lY0gwoY23EB24tlNlRu
         KzVBkzX6zMvVql0OSxsIK6GMYtpoVMqjSiv+38cOGsTdOKdYQFXbpXs0ZUG5zVE/Nq6U
         dUxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        fh=ig8Ul3YxYcb/Mfh2ZuvKypRt/mwGQ3B1o5uK5TZIh60=;
        b=DSCPSVQipLeZeocqjUY21GoBZiE4CqE9DOjLskmOIebbO7OsnMSnNmptHJ9BpF0BLa
         DR5vuqpi09B5pmqLTjVUniKkMMyMZCCB2+8XqKI+hqNWkanrV9uS8PvkfQwn827oG609
         dnBcXCw9PAvWmTCCPc7W6YTGPnEZ+1J5gwAtpmoWpzHDDnA2NgNFlSWKrmwYIj2ucP8a
         KuaiQvHVxSv2POaDyKMUTsd3NS/TEGSrITFNYfDGwzc7/OP48vrMF3WisXuWemAA6jfH
         sOMEijCrBPZI0GIFdWgTqjEAPAhC4yfTUtd2fFKjwG5FHN0T1wMLQSvM2U6bZzMsuuh+
         Psaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796405795; x=1797010595; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        b=nu9SNYLLoHHlPF4lacxHDdpNbkDsQBu3rXK0taxR8k6VXMKB/HATXEekZSjaGE2K54
         4QOlB67KXDmgk9z5uQvUGIs0r/F+oHG0fRhF2F0jarpVR+mXmyxg+Fjm7/HU873TIDFb
         3bFmpk/+OqarPWssztPcw2jd5BlaDqZWz8rwSxm/13Qw6QqDbwdBbDhhEhGKNdHGOBsn
         Fd9RRp6j2JUxKT+qoPmKv+u/BQFBwvPjtoGArCNt0pI0LWOJJIf6qAtC6V1wpDwJq1kY
         R4nrVdri74cgCNRf6YX908G1HRRWEHoUPVRW283qLS9Xa7+iP3n2A4c8gu+QOxFrB3iz
         a17w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405795; x=1797010595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        b=XbHUON9vyCCCbJenTaju9DdiiTg9cVqUl6ZrVev1Va0ygpA6oKQyAjUqdFCj09DT5t
         ap5Vnu7FgXcrtheDUEBpPcMc7qVx6G+b1yaVCjV1YQlfukxXeEVzd3pNR+xKL+/1AeRM
         OGWuANYu3NFcE7aZfKKB0VhYN4NcUr4q+ghgiIdlm8S/EiZqD0EB38E7xA0n0RJrBHXY
         kUHiuIakfPR705erFmycFoIdlSmhf3zts0Hqq6QFlQmhPbn/OI+isI1O7PNuTu+A+7DN
         LjBD0RXkWalC0+hy6pD8obclRB+UIr5y+fX+1tcvwQrso0WL9hzJvb6/94oAtdkziRDn
         YiLw==
X-Forwarded-Encrypted: i=1; AL+hErHUwlWnRGsgc5UoRwEmEaiVx3vvo/zgFj6b6kOYUxFyt1n5oDouoZS1s5zMDlvrTsnNZ0rGU9+dtmiYxw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9/MkOrUX8nm1WRv3EWlMp3Pnu4mhIxfScNn1OAEk5+do87T+8I
	86rRbwqQ3VYrARhMJ7V/KHajxiWt7KMOmGbZerEbLOHJTg8fkPEyQT+3XXo8XURw7QkjyAsxTsa
	gaBN2uxWKStRSBc2ZO80mBat0o6DV8UTV3dVyWnef
X-Gm-Gg: AZFdTZdwkY7KhFMyvtnYcRAmHNT397ogl1x4dt4mVpUUuEDc2ZediYF3xJcZcvBeMga
	KdbhAJpGfCcXrAgLBAk4fk28wdGA6bdBevdzFpGRdUTsQFcpiSFkd6w1lVUvosmyX+XNZS/0zAC
	zLOkUZ9odPPwAi0DcdjGPjf7zG4VkpEEmS3cRFp7dog86SIha7iE3XA6t4363SkhcEvlWxKdnaQ
	LNALkx+nH0hqSp1zWJ1CshuQhIKxYr7FvsfUAv2XEoy30ltHfcTinmWqPOkPQZfg8o06tDRPjYs
	RUXg+yV1mwVnyDNdKDLJVN+eOaj2ZvezZmsnH+6vxCbhptSFZC5tfhBuaGS/OyRo3RopB/4HrwB
	nQjxW9i8Am6eJ0K65/S0RM/ycqhqW6D4FhpnjrGzT9j5X/UiLT+X/iukGxLOqRqqPfA0=
X-Received: by 2002:a05:622a:2443:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e46e6a1e7mr491891cf.4.1796405794105; Fri, 04 Dec 2026
 09:36:34 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204164752.853673-1-sashal@kernel.org>
In-Reply-To: <20261204164752.853673-1-sashal@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 09:36:22 -0800
X-Gm-Features: Aa3M54rrQVKTVMTayYwAIDEfvh9FDD0w6f6aqGSQC6M43fmlcB3rXdnmtKPe03g
Message-ID: <CAP-5=fWPzxJmROvtadG-hGkHy3pc6gSBGit6nzQRwgfi5HQGjQ@mail.gmail.com>
Subject: Re: [PATCH] perf build: Do not use the mypy cache
To: Sasha Levin <sashal@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> The build runs one mypy process per Python file, in parallel, and since
> commit b3e9c396d0ac ("perf build: Make mypy build test opt-out
> (NO_MYPY=3D1)") it does so whenever mypy is installed. All of them use
> the default cache, .mypy_cache in tools/perf of the source tree.
>
> Since mypy 1.20 that cache is an SQLite database by default. mypy 2.4.1
> sets the journal mode of the database every time it opens it, and that
> fails if another process has the database locked at that moment:
>
>   sqlite3.OperationalError: database is locked
>
> mypy reports this as an internal error and the build fails:
>
>   error: INTERNAL ERROR -- Please try using mypy master on GitHub:
>   [...]
>   make[3]: *** [util/Build:426:
>     /tmp/kci/kernel_build/util/setup.py.mypy_log] Error 1
>
> Which files fail changes from build to build. KernelCI's arm64 perf
> build of mainline, with mypy 2.4.1, has failed this way in 17 of 22
> builds since November 26.
>
> Pass --cache-dir=3D/dev/null so that mypy uses no cache. The build also n=
o
> longer writes .mypy_cache into the source tree.
>
> mypy does not start worker processes without a cache and exits with
> "Cache must be enabled in parallel mode" when MYPY_NUM_WORKERS or
> num_workers in a mypy configuration file asks for them, so set
> MYPY_NUM_WORKERS=3D0 for these runs. Each run checks a single file, so
> workers would not help.
>
> Fixes: b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=
=3D1)")
> Reported-by: kernelci.org bot <bot@kernelci.org>
> Closes: https://lore.kernel.org/all/179589234320.273234.15340882774679334=
017@kernelci.org/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> ---
>
>  tools/perf/Makefile.perf | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
> index 4cc5bb3011da4..142237fc626f4 100644
> --- a/tools/perf/Makefile.perf
> +++ b/tools/perf/Makefile.perf
> @@ -269,6 +269,11 @@ endif
>  # (substituting escaped spaces so multi-word overrides like MYPY=3D"mypy=
 --strict"
>  # are removed as a single token) so child Makefile.build sub-makes inher=
it the
>  # MYPYPATH-wrapped export MYPY environment variable.
> +# One mypy process runs per file and they run in parallel. mypy's cache =
cannot
> +# be shared by concurrent runs (opening its SQLite database fails with
> +# "database is locked"), so turn it off. mypy does not start worker proc=
esses
> +# without a cache, so set MYPY_NUM_WORKERS=3D0, which also overrides num=
_workers
> +# in a mypy configuration file.
>  ifneq ($(force_fixdep),1)
>    MAKEOVERRIDES :=3D $(subst __SPACE__,\ ,$(filter-out MYPY=3D%,$(subst =
\ ,__SPACE__,$(MAKEOVERRIDES))))
>    ifeq ($(NO_MYPY),1)
> @@ -278,7 +283,8 @@ ifneq ($(force_fixdep),1)
>    endif
>
>    ifneq ($(MYPY),)
> -    override MYPY :=3D MYPYPATH=3D$(srctree)/tools/perf/python $(MYPY) -=
-ignore-missing-imports
> +    override MYPY :=3D MYPYPATH=3D$(srctree)/tools/perf/python MYPY_NUM_=
WORKERS=3D0 $(MYPY) \
> +      --ignore-missing-imports --cache-dir=3D/dev/null
>    endif
>  endif
>
>
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> --
> 2.53.0
>
