Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713821;
	b=LfaTd3LJLfW0c6b9WuJCYr/jtsF89QX9jueBZvl+UkGR2ArVCj/q+iZSKIeAazlD7/86
	 sCgDjXtPzjOVzRxOCvze4m1LGbH/pTkpTmkQL668m7R0gc490LWdDxO1KRpjkXgMSBalV
	 73/wm2BE723pr6n7YBI4gQKiABBtyS/EjXerXwO9+nhm2G7ezt2uk1bjVzjjdqOv3EeKk
	 VSCkFCbmtCuO7O6GBhCJjZmVvtZW8qvDRj4ysYDEvBe/u0X2toJGbz7PrjHBij2oRVyJS
	 beOIAEpL6kgkUNnw5JMIBpJgdLgQSSv+2pZIb7b67oND166UuAP5vxvzDLJ9crtApyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:Subject:
	 Content-Language:From:Content-Type:Content-Transfer-Encoding;
	bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
	b=b43lDo8NM7kc3kpgXmpjFO798KcOMyqsZtIu17Cu3rByHR9+uQybNzSm1MhUHkJF9ypM
	 NkFUCxG7OovZuEuiS4YwHC3fApT6H91623bbUsb7jxIMaWcOHL+NjgzHiFaJO8eSk36hj
	 d0VXenrV2oPBH3RFlamg/U2OYFuwirh+vGt3fqNkcW022TG89Q+ahhkUjRImIs3A7n5/r
	 Us1yerQLardwZRBVSEd91bxT272ybe1kbUyMyuynnSdSH0SYC74IWgX3g8ZMWCVDbHD7g
	 QNKBeLJEmcNK4WhhaVTnI/s0Na2LOxdHztouhH/V2rrM9eglgfVL8lWLcxj71IQGANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAjBPNHA;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C41606A68E
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 10:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C41606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAjBPNHA
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f45de3b78eso15525765ad.2
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713820; x=1799318620; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=gAjBPNHAb/XnHeIkHLAn3Duvi8TIpkMf+LOoQC1NYmsMi9a88W0fq8UM6byrr7ImGu
         jGIiOFDBEkTTuQfDkYiE3dRNtqTaNFcCDPp95mHdt4w/PMMcjkXGEiS4zLJ6uHAt8of6
         gJDqTW1Ntb6a5hhBHbIb4Q2YNom7egDRi9V1KR/GjGvh6bEgr8RN47AI2W6sQkrvrgba
         ICVkGh9p+TFcbh//p9kPMOpZs8KFVxZ81aO+SYscOlvcAp36GX2/A4SWUkOZyl7XkkAI
         pwetENzsjfrp2ovhd3Q/Ne2FuVsatqXo95k0AoIg8+8qX/hVx9bvh/g2sT3e84NlBiIn
         lzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713820; x=1799318620;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=uflV51ZASMYvqZ9Fj2W5HMNpoO2XD9fkJ1DiC0I/PGwaQqJIPtM0CtSnqmDudIBsyO
         EKV1CKhQBwZzecXCXNmp7rioG6YkIPKXvHCTPMW3sXBnkZUqK70ezG0iOmeE1ZSTq/Nz
         W9VzvrpsX6oSSpjagYBE5EZIeOwiqTl0rZ9VWh5byvG86AICVMpgSQNVvXxAt7hQscUw
         XRtDLqjlJ335KF/NktwZRMERrVx2HKE5vCRWF1A1ajNW+qIcXFauGULJWGtag/A9TJ2a
         YmUGYiGVdws4OeotT0H0Efn/SLU0WhR61ThNgIPhTuTITtnFPA71P6DyVyIrCRK3v59u
         wl0Q==
X-Forwarded-Encrypted: i=1; AL+hErGc/6Mzlb1K57n06w89lNa1DRfHkuLbZGpXYFo/KmSRxF2CFcOkDbsHVFHXODlf0dMIiJUc9TVI0Vxsjw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEFEA+2ZnPvdgWA9a26FCFSohtf4Zag5d16q7ig8/fY7Rcoa3j7
	9BMA5ikNuq5GNvYGhCTfiLiOfCZUiv0xOIBlUwRbjddpVnLt00BAr81Z
X-Gm-Gg: AZFdTZfLVXlCTkLGrwM+xemELOCqtRcXsyT9TQZwz9bXmlhpmfzClQxzRkQozvC7s4B
	MBiaAinT4nl/f+BfbI4U38awl+lYyPVQxgANhI+MTqeVNNurrxUYJPvKa20rs6GW7nICRv3laV2
	3KsN52jIJrKDc6iNilfbSw60+ujCfWt3HOfkM07JakGZANPvSOfSYbWJW5udqXQW46SXtBfUScO
	5otEnRef4p3XvjQeDsHiuu5Bk6L5zDOs0xDqZxp7+47I4Nn7Vy/V1P+qJnlkwtuEOINr00t8nja
	P4aG00ubtz3cJxculkDlQL7YF9Kk8Qe6caOij6If5q0vlIbgqvOaGNfhuv9XYtO5cr8L3OzYUKF
	3hb1JL3tcZmfbNeSyooYXKsAggGZoa+VyO9fzcFawweAE8N7sz04E0TFZBv7wR/jXvjuBKZTfqb
	tP6eWqom51KLLgmR49XjFXa0ftO5MvLKqJpN2m0hMtSY3rUky6zsyAMJrMYGGuDYQ7CF7KePH5e
	hsyHN+ng5uoMrkh/JnXqYkM/IXYcf+gToGpYNWnQ2JWM7PWkZsRWzes/u3h0jmae0yoYBiAZxPD
	pO0QodSu1Fr1xcw5YdUmYePZLAR3eWWpQ/TXNYATOAMf5wIR+SxGP/mAMHb4jProTzvWchJsRF/
	WkVJ9Xx9qqJvxgsqHrJAJ5rbjU5ey6fjKPmt2speFjZk=
X-Received: by 2002:a17:902:db0a:b0:2f7:202b:1da9 with SMTP id d9443c01a7336-2f7722cff4dmr394937685ad.2.1798713820338;
        Thu, 31 Dec 2026 02:43:40 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm248324675ad.25.2026.12.31.02.43.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
Message-ID: <1090bb48-924d-4582-b090-1d705f69e931@gmail.com>
Date: Thu, 31 Dec 2026 16:13:33 +0530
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
To: sgarzare@osdev.it, edumazet@kernel.org
Cc: stefanha@redhat.com, bobbyeshleman@meta.com, mst@redhat.com,
 pabeni@redhat.com, kuba@kernel.org, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: [REGRESSION] vsock/virtio: SEQPACKET connection closed after 456
 small messages
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 6.18.71 and 7.4, all 456 send() calls succeed, but the first
recv() fails with ENOBUFS. With 455 messages, all 455 arrive.

This is AF_VSOCK/SOCK_SEQPACKET over vsock_loopback with default
buffer sizes. Each message is 100 bytes. The receiver waits one
second before reading.

Ubuntu mainline kernels under QEMU, 456 messages of 100 bytes each:

  kernel     sent    received
  7.0-rc4     456         456
  7.4         456           0  (ENOBUFS)
  6.18.71     456           0  (ENOBUFS)

In a separate run with 2,000 messages of the same size, 6.18.0
received all 2,000 and 6.18.71 received none. I haven't bisected it.

The sender has used only 45,600 of 262,144 bytes of credit, but the
receiver also limits the number of packets to
buf_alloc / SKB_TRUESIZE(0), which is 455 here. From reading the code,
059b7dbd20a6 ("vsock/virtio: fix potential unbounded skb queue") added
that check and a4f0b001782b ("vsock/virtio: reset connection on
receiving queue overflow") resets the connection when it is hit.

2a12c05aef21 ("vsock/virtio: collapse receive queue under memory
pressure") doesn't help here, because it leaves packets marked
VIRTIO_VSOCK_SEQ_EOM alone. That is every packet in this test.

Do you see it the same way?

I can share the test script. AI assistants helped with the analysis,
test and write-up.

Thanks,
Rahul
