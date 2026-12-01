Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121870;
	b=U90eYBpr5YvPZzZbfy3pmCH4Esl4T2con71LLwBw3aPMj7YV6MK60ggui9RcoaWVyuaV
	 rFBwZb1rW3/iE/LWKAWb6aS7xqDuZYN9yQlKg1NnsJl0cXJRy/ss4EYt42iy9vDiIed9F
	 GiiKLuqo6Dq5ysSRO67V4S4VYvNoPBgEBqPjIPlVAIsxhb/l2H67scs/c2cINHXrYv4Xn
	 F8r+qiADMXsDVtNEU5r0E80dJ8iuyZhfyXV52kFN0d6FMMgH75VIVzlWUyooNSlsEQb4b
	 sgm7+ylh+onMTDO/4vfVsyYYx/LWMHbeHOQkgGC1L+/vru9lWnzaUZjifflEv0v4ghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121870;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=j3g24WgCQaoWT2/mEnMlVl/1nd4dbV9LUWJlhMx9k/U=;
	b=0rJ1ouhQ+ArNSjvU5VAsKjRezNQ72b0rmuxf1LbsF7pXboqW1A+eDA7Ff3O1LrPGCg/0
	 wjHXW55NWDfWZoyBEm1nE8/8ltvucZzFFyFrSJA83LLi8U46Dk2BCr5GcgHsY8Flv3zsC
	 iLSAeBDGTbhCrJgkMYUg07Er5mzQtQhIAtE3mMXDgwM1VEq98hg3MRkIO1gk6Dnwvytj9
	 NJA+ac/fgb1iIg2PwHs+adfvDGQ5/1tOX/92dmCis1sij6I6DjUYJ5hXqiOU9TyB7D/R4
	 KnfOlufQNpChrr2MhdyUOBomiBf3XfFGvtmaOlWU4EynWVSdRt+6IjGTkZ9j1inQmSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=CgwdmcYC;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE830606A327
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 10:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE830606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=CgwdmcYC
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jdyF10bLCz40JN;
	Tue,  1 Dec 2026 11:44:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796121861;
	bh=p3ABH3Owp+tM6pwzLxkW6RBukM4hKSFAAVUY/5AP9tY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=CgwdmcYCQKkw/IpUG6AU7ILVpetaLSiX7blNk/n8fO8u6Fgjm66IzToJs82GEFw7q
	 pJNNcAy0F06lWAN1bDFpoclR4pCM9h/nBCYY1jWnpEL/aRu9xH9sFU9jNQtJLYPF/o
	 Ulx6r8Y+oWTfi2TppzwmDoNzXH7VnbeT6dwjujvfTjdaNzShmhiIeQGqOAcXUyWuWW
	 UmWwiOLAb0fwu0bQNrkjHqaF1wiiKS24zKIEo4mePK8kbV1WmyZLZNYDE2wY1Fu5sG
	 mu/ApZ541P/pEzQev3WRUpgqFLGVJ6xdXXJzOIJhIp2d08nk9gyaPeS6tO8j46S3rF
	 +bisZEGvRdl8g==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jdyDh1f2yz4BmC;
	Tue,  1 Dec 2026 11:44:04 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jdyDf5dXdz8svZ;
	Tue,  1 Dec 2026 11:44:02 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 7E01E5FAF0;
	Tue,  1 Dec 2026 11:43:37 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info>
Date: Tue, 1 Dec 2026 11:43:35 +0100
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
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing
 after the device is configured
To: James Clark <jjc@jclark.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Alan Stern <stern@rowland.harvard.edu>, Matthias Kaehlcke <mka@chromium.org>
Cc: Johan Hovold <johan@kernel.org>, Bastien Nocera <hadess@hadess.net>,
 Arnd Bergmann <arnd@arndb.de>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Douglas Anderson <dianders@chromium.org>,
 Robert Nelson <robertcnelson@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
References: <cover.1794018128.git.jjc@jclark.com>
 <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179612181808.363945.12894832429781739908@mxe9fb.netcup.net>
X-NC-CID: 6TB+u3O/1Wt0AMcYYvT4XkuCAgb5D7AXBQyl+YUn8KD0+jU5y4M=

On 11/7/26 03:36, James Clark wrote:> onboard_usb_dev breaks the rule
that a driver must not return
> -EPROBE_DEFER from its probe after it has registered child devices (see
> commit fbc35b45f9f6 ("Add documentation on meaning of -EPROBE_DEFER")).
> Its USB device driver sets generic_subclass, so the generic probe runs
> first and registers the device's interfaces. onboard_dev_usbdev_probe()
> then returns -EPROBE_DEFER until the platform device for the onboard
> device has probed. On the BeagleY-AI, this results in a probe loop,
> which has broken booting since commit f918e3804498 ("arm64: enable
> HAVE_SHARED_GPIOS for all ARM64 platforms").

Is this patch still in somebody's to-review queue? It fixes a 7.4-rc1
regression (the BeagleY-AI stopped booting for James since
8bc063641cebf9, which was authored by Matthias Kaehlcke), so it would be
good to get this fixed before -rc6, as Linus by then wants all known
regressions to be fixed.

Or is a quick revert a better option? Or was this fixed already, and I
just missed this? Or is everybody busy or afk, so we should ask Linus to
pull this straight from the list?

Ciao, Thorsten
> Call the generic driver's operations from the driver itself instead of
> relying on generic_subclass, so that the probe is deferred before the
> device is configured. The device now stays unconfigured while the probe
> is deferred, including when the platform device never probes. Before, it
> was configured and unconfigured repeatedly until the platform device
> probed.
> 
> Make onboard_dev_usbdev_match() not match a device when neither its
> node nor its peer hub's node has a platform device, so that the generic
> driver binds it instead. If the platform device goes away between match
> and probe, return -ENODEV instead of -EINVAL, so that usb_probe_device()
> falls back to the generic driver.
> 
> Fixes: 8bc063641ceb ("usb: misc: Add onboard_usb_hub driver")
> Suggested-by: Johan Hovold <johan@kernel.org>
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
> Changes in v5:
> - Stopped matching a device when neither its node nor its peer hub's
>   node has a platform device, so that the generic driver binds it
>   (Sashiko)
> - Split the platform device lookup out of _find_onboard_dev() into
>   onboard_dev_find_pdev(), and dropped the "failed to find device node
>   for peer hub" error
> - Commit message: explained the -ENODEV
> 
> Changes in v4:
> - Switched to calling the generic driver's operations instead of
>   setting generic_subclass, replacing pre_probe in the USB core
> 
>  drivers/usb/misc/onboard_usb_dev.c | 67 +++++++++++++++++++++---------
>  1 file changed, 48 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
> index c60406240416..299e39b55e73 100644
> --- a/drivers/usb/misc/onboard_usb_dev.c
> +++ b/drivers/usb/misc/onboard_usb_dev.c
> @@ -576,6 +576,25 @@ static struct platform_driver onboard_dev_driver = {
>  #define VENDOR_ID_VIA		0x2109
>  #define VENDOR_ID_XMOS		0x20B1
>  
> +static struct platform_device *onboard_dev_find_pdev(struct device *dev)
> +{
> +	struct platform_device *pdev;
> +	struct device_node *np;
> +
> +	pdev = of_find_device_by_node(dev->of_node);
> +	if (pdev)
> +		return pdev;
> +
> +	np = of_parse_phandle(dev->of_node, "peer-hub", 0);
> +	if (!np)
> +		return NULL;
> +
> +	pdev = of_find_device_by_node(np);
> +	of_node_put(np);
> +
> +	return pdev;
> +}
> +
>  /*
>   * Returns the onboard_dev platform device that is associated with the USB
>   * device passed as parameter.
> @@ -583,23 +602,11 @@ static struct platform_driver onboard_dev_driver = {
>  static struct onboard_dev *_find_onboard_dev(struct device *dev)
>  {
>  	struct platform_device *pdev;
> -	struct device_node *np;
>  	struct onboard_dev *onboard_dev;
>  
> -	pdev = of_find_device_by_node(dev->of_node);
> -	if (!pdev) {
> -		np = of_parse_phandle(dev->of_node, "peer-hub", 0);
> -		if (!np) {
> -			dev_err(dev, "failed to find device node for peer hub\n");
> -			return ERR_PTR(-EINVAL);
> -		}
> -
> -		pdev = of_find_device_by_node(np);
> -		of_node_put(np);
> -
> -		if (!pdev)
> -			return ERR_PTR(-ENODEV);
> -	}
> +	pdev = onboard_dev_find_pdev(dev);
> +	if (!pdev)
> +		return ERR_PTR(-ENODEV);
>  
>  	onboard_dev = dev_get_drvdata(&pdev->dev);
>  	put_device(&pdev->dev);
> @@ -619,8 +626,22 @@ static struct onboard_dev *_find_onboard_dev(struct device *dev)
>  
>  static bool onboard_dev_usbdev_match(struct usb_device *udev)
>  {
> -	/* Onboard devices using this driver must have a device tree node */
> -	return !!udev->dev.of_node;
> +	struct platform_device *pdev;
> +
> +	/*
> +	 * Onboard devices using this driver must have a device tree node with
> +	 * a platform device, its own or its peer hub's. Leave any other device
> +	 * to the generic driver.
> +	 */
> +	if (!udev->dev.of_node)
> +		return false;
> +
> +	pdev = onboard_dev_find_pdev(&udev->dev);
> +	if (!pdev)
> +		return false;
> +
> +	put_device(&pdev->dev);
> +	return true;
>  }
>  
>  static int onboard_dev_usbdev_probe(struct usb_device *udev)
> @@ -639,7 +660,11 @@ static int onboard_dev_usbdev_probe(struct usb_device *udev)
>  	if (err)
>  		return err;
>  
> -	return 0;
> +	err = usb_generic_driver_probe(udev);
> +	if (err)
> +		onboard_dev_remove_usbdev(onboard_dev, udev);
> +
> +	return err;
>  }
>  
>  static void onboard_dev_usbdev_disconnect(struct usb_device *udev)
> @@ -647,6 +672,7 @@ static void onboard_dev_usbdev_disconnect(struct usb_device *udev)
>  	struct onboard_dev *onboard_dev = dev_get_drvdata(&udev->dev);
>  
>  	onboard_dev_remove_usbdev(onboard_dev, udev);
> +	usb_generic_driver_disconnect(udev);
>  }
>  
>  static const struct usb_device_id onboard_dev_id_table[] = {
> @@ -697,7 +723,10 @@ static struct usb_device_driver onboard_dev_usbdev_driver = {
>  	.match = onboard_dev_usbdev_match,
>  	.probe = onboard_dev_usbdev_probe,
>  	.disconnect = onboard_dev_usbdev_disconnect,
> -	.generic_subclass = 1,
> +#ifdef CONFIG_PM
> +	.suspend = usb_generic_driver_suspend,
> +	.resume = usb_generic_driver_resume,
> +#endif
>  	.supports_autosuspend =	1,
>  	.id_table = onboard_dev_id_table,
>  };

