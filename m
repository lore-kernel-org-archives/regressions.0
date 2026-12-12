Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095042;
	b=J9K/23AH2e7XoTsk25N+NRKYy+FyoZM4M2t8ut6cIZ6cZ4p975XfKLRdwKMP4aWkZXpl
	 vHXPSA6F9AZoH72VEhlrDqigluQo6PHiawDKLiak7kZJoMHvjfA5vvI6XpgC5FFj9i5mo
	 /LXS5VcLVE5bSFQfEpzE8HCIJSxbIPwWBl/Cc2XdazVAiLcpk8gb+wQYqPf2WWQ9fXc14
	 gYZxANuswCjuln7pX+tfpSITCRhLfKMKRzxUIk+GIx3MzFF8vB1a8jVd7v2Hv2XHcb31s
	 Jn7fLukmXZcIHycNg7JS+vr26inyG025C1dKCoezm+JVHlTLKdjtKoTSQPA4al3L2PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
	b=w/RuF9BGFtn8IEIfkkxMyRYLQkoSg6LmRa7fgQDxmNMHFo8LxDAE7EGUBxz/f1RMZJB5
	 PK0ps6lsFXSb9XO2lTrWlRgAD/8vNksTVEGu67zPwQulIfdXRkaNJEZD0fyPMJmzO962O
	 LmT0Vi0Cdly/y+DyK+CMiXl/GrjHtcbT5OZvB2ZIOIyiicE5leGOPhfkhVzBrx2+07eOj
	 ioLXGqvhTlMOztZvo2K99ns7FbMrSevJjIiX217CjbG2fY5sbOK61+e8jCXEZ2kZ2FdiP
	 YF+loQXvZNOeLrVCsEY3kTE3HfBiLVaSub4lPE7JH3FZFIO2Q+gkSLLUeH56/2Y12Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l945dLPD;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D840606A325
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 17:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D840606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l945dLPD
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1237125f8f.0
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 09:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095041; x=1797699841; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
        b=l945dLPD5ZfUuv+T3Fz1zvc/qVuqWW1DLGbPoEcNJjm4Zf5FStlvvDSGNC3+1QTzaS
         V9TK4/mjvOW0EhgEylGE1PQ4sZqG5qgCg4JLFacOHi6CEzTUvgz3erY00dD8825HclFG
         aeCCq9W6ebLVTy9L+CH5X3prX5gDCsFSvd6eHqXUxxk5Fqyc+b3XQy8tySoxmwZ8Jo46
         X4MTOgyypsPunowbrrms/aWUvxfgghZy8s3CoVVA09W3cfNVUaVXrGEsdR35pAAg5LEM
         n5asvJGwJbHDKDwf53pxLvpKIdl03vHc149Ov0xgzECLIHXjoPXXmgHAoRaA1YAPGsR4
         uXYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095041; x=1797699841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
        b=F7PLYv0dK2/jsPAbESQgkZ5m6DsePxK2Z/OR7IASi1msKR9foWdirYfu0XWPNO89Ms
         yWf08I9SXbEwq6Sk12v7Fct/tP4fHM0NwVJVWR4ole3db6YlsanxYzYsPFxl0xPLM3cJ
         J1VB2VlBu3oukdAfQNy8xBL/w3f5WSNkoGASpQFqxx9LbFHFSoUEzDCiFU0Z7swW2pYQ
         vSRJ4lzn06Du/p8UI+Tme8766y4pOiEgcJ9ciYbbkOHMt3c5hAkvFnpjvbU4eTYRHR/U
         iVnM+eaVGQiBla62oHiBhmab0GYjQHidatAMN8IDon3DJsJWqkhdz5zvoGU9/nf7f0mf
         cBYw==
X-Forwarded-Encrypted: i=1; AL+hErFRnMq9ge8WeXycTB5Sy/xVQsKkhnkhA87TyI+wF2m/NJ+S4qOpOZst1Ty8/RFl63FT4aCjY90tU0n+FQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVQFPngzFxPFmfdfrrbxsxa24mBwR119eDMA3lUzmqfQMFMlf/
	WMdoaCIBf1MbY5fG6lYtIhKTE7jFwm5Zpc+4uRql1jslBlBBOHLq0wIQ
X-Gm-Gg: AZFdTZd5Dx6t+KMgzkx+tk5yaZiyjYr/CnoR8oggE0Rfl0nK/5V6DWb7HoBYhnmigRY
	MtmQ31V26TMLTIv1sQAqQZIyvPiNXXPaq7oZXhF8u/IIU9l4UD2Oq2q8Gv/x0g33rhcXsenau/0
	ZjBv6vhIgYTieSkRI83MGV3zZu/GNB5qXzctZeHKOOXZw2q+FPPX3cFuB7lFK5Vd2J29lvdn2/7
	ypqbRjyJvdr8mS5ChfS6JhTl0gADCKBU9oRtbfvkHcbKT/z3KLHlhVYp2UtnGy8eb9da07XvCFH
	3tFBBeU7vfhUBJetQp0ezttsoDlkZ9n3ug9MGYTmT01hZm4O6HGKOmflR0FTLiyWRor9z5JOyiV
	Oo7nM4G3OrnOG7Slk3UXgYLvFnRBocn0Bwxk3ReoFDDamtIKbkIP/0Il7tZDay2vGKntuIMoSAW
	KiJ/uZPvP3zaS9GAVdlutzy98OdbZVNUHXjrgYGjA/AdXhhfL74eC5GMiaRQsivis2mBKqU6Rth
	A1ItXx6dDWVcuHNP5ryQt2sTf0acjR4/u3O5F5rlkO7uYaUtxjlgTrSl78BPn30/4KQYcWEW7uE
	0aiM3vlnBx2UCePD36FYaXCwANCM+3aorUMovdfKApnt71epMiGRo4jUA6Wx3A==
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e4b56192c9mr4105014f8f.17.1797095040778;
        Sat, 12 Dec 2026 09:04:00 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm13869243f8f.9.2026.12.12.09.03.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:04:00 -0800 (PST)
Message-ID: <4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
Date: Sat, 12 Dec 2026 22:03:57 +0500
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
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
To: Greg KH <gregkh@linuxfoundation.org>
Cc: dennis@dsine.de, mathias.nyman@linux.intel.com, patches@lists.linux.dev,
 sashal@kernel.org, stable@kernel.org, stable@vger.kernel.org,
 yiyu@yiyuzhou.io, linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 michal.pecio@gmail.com
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
 <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
 <2026121226-rifling-princess-ba0b@gregkh>
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <2026121226-rifling-princess-ba0b@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 9:09 PM, Greg KH wrote:
> On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:
>> Adding linux-usb, the regressions list, and Michal Pecio, who I
>> missed on the original report. The full report is here:
>>
>> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/
> 
> Always properly quote emails, otherwise we know this is just a
> LLM-generated report :(

I am sorry and I'll be transparent about the report being LLM generated
(this email however, isn't) but not properly quoting the email was my
mistake as I used the mailto link without knowing that I was supposed
to quote because this is my first time using this system.

I read the whole report before sending it myself and did the testing
(switching between both versions) manually too. This regression
definitely exists and I have currently worked around it by downgrading
to 7.3.7.

Thanks for all the hard-work you're doing. I'll be writing every single
email in this thread myself from now on and make sure to read the
guidelines more thoroughly.
