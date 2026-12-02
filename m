Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208056;
	b=AcwVBGvIeAH5FV9JLFjoAJGkUkv3CAiyxJ/XHJ98vQ4VkX+GOyOZr1cWmTL+vQiQYX/i
	 OPg4Gb7GHM5snhEETt+DUKL4f4+1p7CJaUzbUYZFCaaZECIB8uB3I/+09gZUPV0qRI+21
	 R4pnxfXCcer7/ieb8vZcA2DGq2t5XgRwaEV7e79jUhLynN3QHzyaa8MToQ5CwFY55lNDP
	 PMc9RR4USOT95jssee8xXdSKJjmxh97oCjE1DHNfQbRbl6L43Z8yGCl/CVfBJxtBaYZGM
	 /n9WwGKb4SN3TOYAe8KqBjROewTeqZtLWBLVnO5MXq50XhQR0ra5SUzQb8POG/hWcgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
	b=hG3cfAHLNa2B49Hw/BPoMPJA+nkDriKdl1ZaRpgMPbcuie0bt60kn/8aeKVnLjubtjqi
	 whULBWC5dUqqx78MPKjGQrG/frs/uoBAidEq8G/u9kK/ax8fcxFB8Pz11vZF2PNaS8nub
	 QTNFM+8BX2u3j+S5FxYRZluF9HdYTzn3TXu7c4eNlMD7SaU4N9MdbRjlkCQaa3vJRDO+u
	 8+9G93hakW25mvnsvmt+VmAyLrIf0Ytss/2nIbcQSRGNw2ilu8cJvYk7Q7ZpTwwnMOj+E
	 RwX4QodCWKoqtdKqpTVkwCDQd3OJfbNeC6ElepqNJzXaSl0M9ib8rXS2s3qcCZZuSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="tekK/O2R";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F01606A68A
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 10:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F01606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tekK/O2R
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c336eab8so10458098eec.0
        for <regressions@lists.linux.dev>; Wed, 02 Dec 2026 02:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796208055; x=1796812855; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
        b=tekK/O2RhAeDjF/n4rwM4WdJqktV6K9nqE5/xvSEe9+DMZ2VefXnNvgZpL+wINRJcd
         KIMcPG8UdpmlM4ZEQ3x5qXAFMDvCoVJRCReawL6MYdvvZ7QbQQhIr1rHJE2d6Hkv/+gv
         mmPPRoEvEQWDf+pM1xwQYmtdCIsN96+Ri1RHPbb87gikevqWuttjtGeneSrmg2gmtl28
         ah9myhsfDCh/bVfoWjKdmqJVyAxZX8px3Edw8tpHxI0NLoeaFEA+nEUwxG2vz7HS8QhP
         KKAvX2301r01vgDKcc9T84RmdYXyhk2jaqW4l2FzRK7VBQcU9y2WUrIukt7WOh+dVNMP
         5PFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208055; x=1796812855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
        b=nuqMhYy0D6izS/671gqanZHsUJT+VLuW5zGrtAJ90w6iaL956xlUQQRN2ROKSiDE/p
         121vHxlL/sLRzg1+wvby2RReMIqvjuGoGs5u803qbnrycUqGWLN/lh4jUi+/bo9V1seR
         Q5UpyIhsKYDwedPBFY/L1s/2F/T1BgNUhNSJ9NG9M6BeWW45D9oJZn2XYOtZBWNBZxNt
         2Llbun/zfnpO/X2H0WClcAkjsa/YOpv8DepFuOKU9efeSEw/qbqAu9StITtfb6ecqLa3
         J9n1VTsjI6RnnGeS+r2EET5QJe6n38sPP04wA4POQ6j/Qnpg8zAYLZM/YZaHNHvU/gNJ
         Y5fw==
X-Forwarded-Encrypted: i=1; AL+hErFjn+idmer08bxy33IUb3WPmGfQy7KRisJ7kQWhfft8Favd+RxR7KdoWNKqsQVrVXS8DGG8aryTg4kp5A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8NBFvfEa5thDXAvtlxaGusqmMfVSDMwZfgrLQ70o4P4tCDV1qX
	h/4ifoN3xhMk8Mc0ZSrFnAKiK7you07qnVi7fO03hmT56JNSVYK1p3sFiH0nhiVLig==
X-Gm-Gg: AZFdTZe0jCc2vbD59at0sN7J73zQysr9cSbgwHVW+niu8hD8cn8V2hISrL4MlqSeACe
	dUx9IfM1Ee+Z7moiUny/d0p6fSqkfkbymLaa4UTKvSKM5KEtRbwPISLrONcBuAOycgWgOvsOI7z
	ndjcqEilDWB25W9Ohiq/AEGgbnkBDqiaaeIU+3eltYq6PWKNih2meK9kmxDIxli1oh4RLWMaASn
	xpuUUVFqM/GSYym65QgYMyBpqtGbLjztygDaiV8Hj4M6aemHPRDjw0CI/4ZSkunioJ2X2PadnPm
	dtiRsuiSB3tHa0c+H+/vB7QpFk39qYYkpWmBjWCSBQyvJc0KRNm1VXYDVNSn5JsghETypVxeR/H
	Tc6/QZs2KSTffB6vSpxZnX50mRm/7F/fv19ZJek1csEpLMkAx60FqIkxVGDqv9/1Bs9+eUiVVmC
	EB4TZPv9zw1wlxtQvQvxiWqf0+0ASSAGmvgz3j9gwHN6ItBt0Uwr+t3fkK6V73bYiHlMbBi7zJY
	k2jpS+8qEjscA50aqhUDIzP9iBlI/jo8vIHGaLt+bE+fxrU9XsN+fBfQJ0SnpzNtBrsTdh1S4DH
	yYxPbS3sKregSO+mn66C9QM+4Jcx0Pj4P34KSKYnRP1LrzU+6MEP2F2EBBoWkOAMv4ysnxXBTmY
	wJlOzB+fwX9YYn3TbJg==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr55952547eec.5.1796208054778;
        Wed, 02 Dec 2026 02:40:54 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm78720800eec.0.2026.12.02.02.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:40:54 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bastien Nocera <hadess@hadess.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing after the device is configured
Date: Wed,  2 Dec 2026 17:40:49 +0700
Message-ID: <20261202104049.3885787-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
References: <cover.1794018128.git.jjc@jclark.com> <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com> <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info> <2026120143-earplugs-cyclic-e886@gregkh> <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info> <20261201115842.3173386-1-jjc@jclark.com> <2026120147-snuff-praying-afca@gregkh> <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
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

On Wed, Dec 02, 2026 at 11:10:30AM +0100, Thorsten Leemhuis wrote:
> James, given that we get closer to -rc6 and you seem to known how to
> submit patches, could you be so kind to submit such a revert?

Done.

https://lore.kernel.org/all/20261202103853.3885406-1-jjc@jclark.com/

James
