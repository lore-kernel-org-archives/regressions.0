Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690219;
	b=aHCTmjr41VkSVJFDyRyHema6kqBvu+Un3xYTMOWcoLO+U0t2ctPPyC0k8RVYLTBA+6gA
	 Nt1hnz+p2m0IU+l/Na3vvCMAXrluhM8BKn+8NFa+1ASnjQX0fwaD28AMnNfAnna1UMepV
	 29/f8BymY1m19tH+EZ8+sYnQIkNLSGiMRvhklOl8ntVEjgXx9YTtw3ejzeHyZ6a7qCdHN
	 dvPiIw4RL/vw8YgOxAdRAC3492OtCsrXdhpzFKaOjGTpCEEfz+C3qBZE+T5AKzbwJHSnv
	 eVenk7rbzG/NKZl5ruYZPWt4Z1LOlu/pv0HXE1eePdr5natke2HOskwX2hlvuFasosw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Content-Language:
	 To:Cc:Reply-To:From:Subject;
	bh=rHag1BD7gGBy3jPgg4Jxe1+4XXISdLpGKS6bFNudp/E=;
	b=M4t0lnXKJ5MvkXnEtYXboCg8xknsspIoDrnR7zGGQ2u8EQeGlObl7wThwafc+7Nf9GlE
	 dGoyLocn8qjE1QFyuBT30Ru3dkzftkRv3PH9xAPJWMbgx+YxOdS7maNYes8kEK+BifhDA
	 iRIGY3J6EcQgPeVQA1jLuUgYztU0xri1SdQhhPgBMUY6zL6hRDc0EP7slyLDjzE4XA0kK
	 m/khk+yTE4rUuCTKqg4fY+4E6BF7VNB1umzEVU9Iti/EY6ssuqkA//OM1D68XA/ArOxDw
	 FpYZLMqvfSmoMv/UkO3yppaPP+3F3z2NNARwv1CWVImPN3/Sn3z/mzGJnErD8BIFqmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOoCXKOp;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740D9606A332
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 14:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740D9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOoCXKOp
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so968642f8f.2
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 06:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690218; x=1798295018; darn=lists.linux.dev;
        h=subject:from:reply-to:cc:to:content-language:user-agent
         :mime-version:date:message-id:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHag1BD7gGBy3jPgg4Jxe1+4XXISdLpGKS6bFNudp/E=;
        b=qOoCXKOpZZ0JydBX4hsuNM2Y2XPmh83hysZ44ynd2YtX/71xe0sz+Tpsk8fuJjs+JT
         Zx3/sQ4x+WZiFa/ngbHO87y6SMP9twhfwavILfo8u55GWJMFJd/myMygrzx0NYjTOGTF
         oH/OJG7q9KTX5y0KC8UfsATSpcRgs4avtTPWTzsCaSoQ6gDI5Q1QKVhamAx+8BILOTE+
         OnUHmCsIbMgUvmgBMsceEWFRfYFWF0EUNuHytRA+iBjhbjdT734Op1QnvbS8OmUhh5P0
         6WkM+Aq1c1y3QSG40BPNU7Ll9J69Ot+PUS0YPYSmStrB8uqQDYB5ldM4MpzEmUaZVx9t
         9uug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690218; x=1798295018;
        h=subject:from:reply-to:cc:to:content-language:user-agent
         :mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHag1BD7gGBy3jPgg4Jxe1+4XXISdLpGKS6bFNudp/E=;
        b=O01xikTQJAzmy9vFf1oSG3mcBma6wijJJDAxfpJaJg3hyfH6mRtUGzp+KwbS3ldb9O
         2TW+KRvD1DapmbLZ0kA+e9g96cEQ7yG/LFFVYypF6DTHwGwPVH6BpGG83qKPiZ8NgNbS
         PrX4NQiyEPN6KXvqp17Di5l+FiSPgVXguNA4tdsFI+0wM2TxVVowxqjhNtnp7lJRTVr7
         ezKPMvzKzqb/JfmyTWC3q8cQlK7Y+regfKuajWCykVZN0Gi/UHrGIWio75TAlebioMOl
         XBh6MII9DwvJ22icCBWdRkHgyGBJYdUd+M+FgT0uS25l8yYbgGL9zIEbUUIQzulg1EOL
         Mf8g==
X-Forwarded-Encrypted: i=1; AL+hErG8D8pX1laHBnve65koQ2pUzRnq/ogl/qonk622fIV7+xzVkhYmVXTPfMuuYk5/on04eaMa20fSeeozQQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFjzmAlVqkl2gllaWIVHcvasDNO5Ir4wLC6aFEPX69/3husnwyS
	msHz3L2pAhU2lSphdDsosJL48KOSSJC0MQiIcTIKX2z69B68ryj+AUu5
X-Gm-Gg: AZFdTZc9UDIaufARtQbJWduxp40/3e7+p2sf2vMyj0B1kfz02H4F2JJ9Fesfs5ejQQZ
	UKzI7MZpRChbOo0+tIjuyt8ornHnd00V20mwYBRzJ0sI+X7oj48JDM+4iayv/zXrRLrg+9ZFzew
	3NK/VuedwOBAF615/lHvU2v8NvoPMP/HCdn6fURGfJ5T1jvQXrjaQgE/G7pMV8whB4syKY8Xel4
	jaVKweO4pk4eowo9hm7eTKtVIyW83UdMSAbmOmcfqo1Wbegx8cMWUbIkVq6osa2NVdlRM9p8ovN
	Dt8dHq9IyjS9GyoQxE4tkDN26B7A3Mtu/+eoBvhk7qaypfiPs23hkIczn02KMQC6NqhkHrBesup
	5dCu5c1jd8UlCEZbU+OLN6JvQTAoQ8h5B60Usv5RaImcTEypk4jIRfr7P1VARf/RVSgF6jsT0oi
	vRFwC5zzznmjsfENWZd2PzkYJHYUYMOv1+E9fDVagc+XDrbPOLV+nTIwKLqP1zqS8JtN4gbUEWU
	QLauQgfVvjfEMRRErSBT5EnQwtmj8XuCP/3jrW2wCgLWJMRIeg85r8wiZ2Z2UcEbys2GW5n44Vm
	Vf7xsHdv1P6GED0aLJcaB3KBe+FB7+saFrr3Iu+ug+A6PggtqHTbesNAsztOvwRjuCpUjymOr8z
	IPGr/UzXQVykWQT6R/uKi34KuLtN2vRIhxv9ikgKsCUz6Rw==
X-Received: by 2002:a05:6000:454c:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4eee300ead6mr2171355f8f.16.1797690217672;
        Sat, 19 Dec 2026 06:23:37 -0800 (PST)
Received: from [100.64.0.4] (ip-005-056-224-151.um04.pools.vodafone-ip.de. [5.56.224.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm777175f8f.44.2026.12.19.06.23.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 06:23:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------cU42GeoFRysy013oKy3ywltK"
Message-ID: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
Date: Sat, 19 Dec 2026 15:23:34 +0100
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
Content-Language: en-MW, de-DE
To: linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org, yaoyuan@linux.alibaba.com, me@maltehorst.com
Reply-To: me@maltehorst.com
From: Malte Horst <maltehorst@gmail.com>
Subject: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume on
 ThinkPad T14 Gen 5 AMD

This is a multi-part message in MIME format.
--------------cU42GeoFRysy013oKy3ywltK
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

Since upgrading from Linux 7.3.7 to 7.3.8, the TrackPoint and its three 
physical buttons intermittently stop working after resuming from suspend.

System information:
- Lenovo ThinkPad T14 Gen 5 AMD (BIOS R2LET43W (1.24 ))
- openSUSE Tumbleweed
- Last known good: 7.3.7-1-default
- First known bad: 7.3.8-1-default
- Suspend mode: s2idle
- serio1 firmware_id: PNP: LEN0329 PNP0f13

The TrackPoint identification changed between these kernel versions.

On 7.3.7:

     psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
     input: PS/2 Logitech Mouse

On 7.3.8:

     psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1, 
buttons: 3/3
     input: TPPS/2 JYT_NDT TrackPoint

After an affected resume, the kernel repeatedly reports:

     psmouse serio1: TrackPoint at isa0060/serio1/input0 lost 
synchronization, throwing 2 bytes away.
     psmouse serio1: resync failed, issuing reconnect request

Unbinding and rebinding the device restores full functionality:

     echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
     sleep 1
     echo serio1 > /sys/bus/serio/drivers/psmouse/bind

My journal contains 10+ suspend/resume cycles on 7.3.7 without 
synchronization errors and multiple failures exclusively on 7.3.8.

I suspect commit ce8010f11f3ea ("Input: trackpoint - add new TP JYT_NDT 
device variant id 7"), as the regression coincides with the change in 
device identification. However, I have not tested reverting this commit.

I currently use a systemd service to rebind the device after resume as a 
workaround.

I'm happy to provide additional logs or perform targeted tests.

#regzbot introduced: v7.3.7..v7.3.8

Best regards,
Malte
--------------cU42GeoFRysy013oKy3ywltK
Content-Type: text/plain; charset=UTF-8; name="trackpoint-boot-14.txt"
Content-Disposition: attachment; filename="trackpoint-boot-14.txt"
Content-Transfer-Encoding: base64

RGV6IDEwIDE4OjIwOjUzIHBhcnRpY2xlLTg3MTMtYTNlMyBrZXJuZWw6IExpbnV4IHZlcnNp
b24gNy4zLjctMS1kZWZhdWx0IChnZWVrb0BidWlsZGhvc3QpIChnY2MgKFNVU0UgTGludXgp
IDE2LjIuMSAyMDI2MTEwNiwgR05VIGxkIChHTlUgQmludXRpbHM7IG9wZW5TVVNFIFR1bWJs
ZXdlZWQpIDIuNDcuMC4yMDI2MDkyMS0zKSAjMSBTTVAgUFJFRU1QVF9EWU5BTUlDIE1vbiBO
b3YgMzAgMjA6MDI6NTMgVVRDIDIwMjYgKDUwN2E0NWMpCkRleiAxMCAxODoyMDo1MyBwYXJ0
aWNsZS04NzEzLWEzZTMga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRl
Y3RlZCB1bmtub3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDEwIDE4OjIwOjU0IHBh
cnRpY2xlLTg3MTMtYTNlMyBrZXJuZWw6IGlucHV0OiBQUy8yIExvZ2l0ZWNoIE1vdXNlIGFz
IC9kZXZpY2VzL3BsYXRmb3JtL2k4MDQyL3NlcmlvMS9pbnB1dC9pbnB1dDIKRGV6IDEwIDE4
OjM3OjI1IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6
IDEwIDE4OjU3OjIxIHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTAg
MTg6NTc6MjIgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBE
ZXRlY3RlZCB1bmtub3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDEwIDE5OjE1OjU1
IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6IDEwIDE5
OjQ0OjA5IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTAgMTk6NDQ6
MTAgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRlY3Rl
ZCB1bmtub3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDEwIDIwOjAzOjUyIHRoaW5r
cGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6IDEwIDIwOjA1OjUw
IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTAgMjA6MDU6NTEgdGhp
bmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRlY3RlZCB1bmtu
b3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDEwIDIwOjA5OjM2IHRoaW5rcGFkIGtl
cm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6IDExIDE5OjEzOjM3IHRoaW5r
cGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTEgMTk6MTM6MzcgdGhpbmtwYWQg
a2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRlY3RlZCB1bmtub3duIExv
Z2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDExIDE5OjEzOjM3IHRoaW5rcGFkIGtlcm5lbDog
UE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6IDExIDE5OjEzOjQzIHRoaW5rcGFkIGtl
cm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTEgMTk6MTM6NDMgdGhpbmtwYWQga2VybmVs
OiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRlY3RlZCB1bmtub3duIExvZ2l0ZWNo
IG1vdXNlIG1vZGVsIDQK
--------------cU42GeoFRysy013oKy3ywltK
Content-Type: text/plain; charset=UTF-8; name="trackpoint-boot-7.txt"
Content-Disposition: attachment; filename="trackpoint-boot-7.txt"
Content-Transfer-Encoding: base64

RGV6IDE0IDE4OjE0OjMwIHBhcnRpY2xlLWI1ZGQtMWNkMCBrZXJuZWw6IExpbnV4IHZlcnNp
b24gNy4zLjgtMS1kZWZhdWx0IChnZWVrb0BidWlsZGhvc3QpIChnY2MgKFNVU0UgTGludXgp
IDE2LjIuMSAyMDI2MTEwNiwgR05VIGxkIChHTlUgQmludXRpbHM7IG9wZW5TVVNFIFR1bWJs
ZXdlZWQpIDIuNDcuMC4yMDI2MDkyMS0zKSAjMSBTTVAgUFJFRU1QVF9EWU5BTUlDIE1vbiBE
ZWMgIDcgMDc6NTA6NTUgVVRDIDIwMjYgKDg5NmNmNWYpCkRleiAxNCAxODoxNDozMCBwYXJ0
aWNsZS1iNWRkLTFjZDAga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRl
Y3RlZCB1bmtub3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDE0IDE4OjE0OjMxIHBh
cnRpY2xlLWI1ZGQtMWNkMCBrZXJuZWw6IHBzbW91c2Ugc2VyaW8xOiB0cmFja3BvaW50OiBK
WVRfTkRUIFRyYWNrUG9pbnQgZmlybXdhcmU6IDB4YTEsIGJ1dHRvbnM6IDMvMwpEZXogMTQg
MTg6MTQ6MzEgcGFydGljbGUtYjVkZC0xY2QwIGtlcm5lbDogaW5wdXQ6IFRQUFMvMiBKWVRf
TkRUIFRyYWNrUG9pbnQgYXMgL2RldmljZXMvcGxhdGZvcm0vaTgwNDIvc2VyaW8xL2lucHV0
L2lucHV0MgpEZXogMTQgMjA6MTE6NDYgdGhpbmtwYWQga2VybmVsOiBQTTogc3VzcGVuZCBl
bnRyeSAoczJpZGxlKQpEZXogMTQgMjA6Mjk6MzggdGhpbmtwYWQga2VybmVsOiBQTTogc3Vz
cGVuZCBleGl0CkRleiAxNCAyMDoyOTozOSB0aGlua3BhZCBrZXJuZWw6IHBzbW91c2Ugc2Vy
aW8xOiBGYWlsZWQgdG8gZW5hYmxlIG1vdXNlIG9uIGlzYTAwNjAvc2VyaW8xCkRleiAxNCAy
MDo0NDo1NCB0aGlua3BhZCBrZXJuZWw6IFBNOiBzdXNwZW5kIGVudHJ5IChzMmlkbGUpCkRl
eiAxNCAyMTowMTowNSB0aGlua3BhZCBrZXJuZWw6IFBNOiBzdXNwZW5kIGV4aXQKRGV6IDE0
IDIxOjAxOjI1IHRoaW5rcGFkIGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6IFRyYWNrUG9pbnQg
YXQgaXNhMDA2MC9zZXJpbzEvaW5wdXQwIGxvc3Qgc3luY2hyb25pemF0aW9uLCB0aHJvd2lu
ZyAyIGJ5dGVzIGF3YXkuCkRleiAxNCAyMTowMToyNyB0aGlua3BhZCBrZXJuZWw6IHBzbW91
c2Ugc2VyaW8xOiBUcmFja1BvaW50IGF0IGlzYTAwNjAvc2VyaW8xL2lucHV0MCBsb3N0IHN5
bmNocm9uaXphdGlvbiwgdGhyb3dpbmcgMiBieXRlcyBhd2F5LgpEZXogMTQgMjE6MDE6MzEg
dGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogVHJhY2tQb2ludCBhdCBpc2EwMDYw
L3NlcmlvMS9pbnB1dDAgbG9zdCBzeW5jaHJvbml6YXRpb24sIHRocm93aW5nIDIgYnl0ZXMg
YXdheS4KRGV6IDE0IDIxOjAxOjMzIHRoaW5rcGFkIGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6
IFRyYWNrUG9pbnQgYXQgaXNhMDA2MC9zZXJpbzEvaW5wdXQwIGxvc3Qgc3luY2hyb25pemF0
aW9uLCB0aHJvd2luZyAyIGJ5dGVzIGF3YXkuCkRleiAxNCAyMTowMTozNCB0aGlua3BhZCBr
ZXJuZWw6IHBzbW91c2Ugc2VyaW8xOiBUcmFja1BvaW50IGF0IGlzYTAwNjAvc2VyaW8xL2lu
cHV0MCBsb3N0IHN5bmNocm9uaXphdGlvbiwgdGhyb3dpbmcgMiBieXRlcyBhd2F5LgpEZXog
MTQgMjE6MDE6MzQgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogcmVzeW5jIGZh
aWxlZCwgaXNzdWluZyByZWNvbm5lY3QgcmVxdWVzdApEZXogMTQgMjE6MDE6MzYgdGhpbmtw
YWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogVHJhY2tQb2ludCBhdCBpc2EwMDYwL3Nlcmlv
MS9pbnB1dDAgbG9zdCBzeW5jaHJvbml6YXRpb24sIHRocm93aW5nIDIgYnl0ZXMgYXdheS4K
RGV6IDE0IDIxOjAxOjM5IHRoaW5rcGFkIGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6IFRyYWNr
UG9pbnQgYXQgaXNhMDA2MC9zZXJpbzEvaW5wdXQwIGxvc3Qgc3luY2hyb25pemF0aW9uLCB0
aHJvd2luZyAyIGJ5dGVzIGF3YXkuCkRleiAxNCAyMTowMTo0MyB0aGlua3BhZCBrZXJuZWw6
IHBzbW91c2Ugc2VyaW8xOiBUcmFja1BvaW50IGF0IGlzYTAwNjAvc2VyaW8xL2lucHV0MCBs
b3N0IHN5bmNocm9uaXphdGlvbiwgdGhyb3dpbmcgMiBieXRlcyBhd2F5LgpEZXogMTQgMjE6
MDE6NDMgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogcmVzeW5jIGZhaWxlZCwg
aXNzdWluZyByZWNvbm5lY3QgcmVxdWVzdApEZXogMTQgMjE6MDI6MjIgdGhpbmtwYWQga2Vy
bmVsOiBwc21vdXNlIHNlcmlvMTogVHJhY2tQb2ludCBhdCBpc2EwMDYwL3NlcmlvMS9pbnB1
dDAgbG9zdCBzeW5jaHJvbml6YXRpb24sIHRocm93aW5nIDIgYnl0ZXMgYXdheS4KRGV6IDE0
IDIxOjAyOjIyIHRoaW5rcGFkIGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6IHJlc3luYyBmYWls
ZWQsIGlzc3VpbmcgcmVjb25uZWN0IHJlcXVlc3QKRGV6IDE0IDIxOjAyOjI1IHRoaW5rcGFk
IGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6IFRyYWNrUG9pbnQgYXQgaXNhMDA2MC9zZXJpbzEv
aW5wdXQwIGxvc3Qgc3luY2hyb25pemF0aW9uLCB0aHJvd2luZyAyIGJ5dGVzIGF3YXkuCkRl
eiAxNCAyMTowMjoyNiB0aGlua3BhZCBrZXJuZWw6IHBzbW91c2Ugc2VyaW8xOiBUcmFja1Bv
aW50IGF0IGlzYTAwNjAvc2VyaW8xL2lucHV0MCBsb3N0IHN5bmNocm9uaXphdGlvbiwgdGhy
b3dpbmcgMiBieXRlcyBhd2F5LgpEZXogMTQgMjE6MDI6MjYgdGhpbmtwYWQga2VybmVsOiBw
c21vdXNlIHNlcmlvMTogcmVzeW5jIGZhaWxlZCwgaXNzdWluZyByZWNvbm5lY3QgcmVxdWVz
dApEZXogMTQgMjE6MDI6MzYgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogVHJh
Y2tQb2ludCBhdCBpc2EwMDYwL3NlcmlvMS9pbnB1dDAgbG9zdCBzeW5jaHJvbml6YXRpb24s
IHRocm93aW5nIDIgYnl0ZXMgYXdheS4KRGV6IDE0IDIxOjAyOjM4IHRoaW5rcGFkIGtlcm5l
bDogcHNtb3VzZSBzZXJpbzE6IFRyYWNrUG9pbnQgYXQgaXNhMDA2MC9zZXJpbzEvaW5wdXQw
IGxvc3Qgc3luY2hyb25pemF0aW9uLCB0aHJvd2luZyAyIGJ5dGVzIGF3YXkuCkRleiAxNCAy
MTowMjo0MCB0aGlua3BhZCBrZXJuZWw6IFBNOiBzdXNwZW5kIGVudHJ5IChzMmlkbGUpCkRl
eiAxNCAyMTowMjo0NiB0aGlua3BhZCBrZXJuZWw6IFBNOiBzdXNwZW5kIGV4aXQKRGV6IDE0
IDIxOjQxOjE1IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkK
RGV6IDE0IDIyOjI1OjA4IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXog
MTQgMjI6MzM6MDIgdGhpbmtwYWQga2VybmVsOiBQTTogc3VzcGVuZCBlbnRyeSAoczJpZGxl
KQpEZXogMTQgMjI6NDg6MzYgdGhpbmtwYWQga2VybmVsOiBQTTogc3VzcGVuZCBleGl0Cg==


--------------cU42GeoFRysy013oKy3ywltK--
