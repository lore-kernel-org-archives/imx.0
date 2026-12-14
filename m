Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264663;
	b=pw5zniIQw8xOXVd/VD/S4xachSEL2w2ME/d7m1uHINoMhT4ZortSXGrstBnhiIFXHfHV
	 Y4wXKDTls3zJZand8si5jMUo8mMvQWwsjkv2aRdiQNSKNKahPcGBXk8Vtqo2A28MGGHDH
	 mGHw0G24ARVZ2qiPWtBBXJJ8+z9lP92IjaXPbbPSilKDr/ww9nlhES2bOilEqqmdhoR/J
	 QsJTnb19w2/nXcviAlNq+VTxH7yuUoOUCTr2F9VVcYBFnB0yj43hhkeO8QdJEhPEGQnSj
	 ZOL77u+jM5R84y04box4/+7qBkWt/OrQbBTdh2ikS/Y+MTGjT+1FW9ZZW66raIMDPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264663;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=1pE0kixJRwE44hPnIKwN8aox1dUsnsOzzlAYcxPLYN8=;
	b=ogeQXGiB6GXf4YeuEnTQQeE+d7qWghJ9cJVvwvBmuOfi+4YhidLT7yJOQOW7jVRa36+h
	 X+aauY9jG+0kQ9Nn4RpSN80kJAMjkGEnjyeNO7SI/LB2ovFEhRzYm8g2sCXfa86iOIsqM
	 kuX+I9U/tb9Zlt6Dt0egWjrmE2D2xChzg6Ltxff8E8ICGSDavEuzdPA4YWa9P2QW0bEZK
	 VfYOs/eRhCfy/0giK8T5wpViZIhxj1FrYEWkOttQ6MetQAV/gWdpJqinLnDm7YtxpHcud
	 ARoIHjohqQSW3+9UwXwduocYsQf/7gA8cVTVjYW5NzO1h7cXK/iA3CpCKHEU1bO0fqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=aghQQNZD;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DA9606A32C
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 16:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DA9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=aghQQNZD
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id cuQ7xxEReX1kwd8dixb4HW; Mon, 14 Dec 2026 16:11:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id d8dhxqZwel0cZd8dix5v6E; Mon, 14 Dec 2026 16:11:02 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b201516
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=8AirrxEcAAAA:8 a=u0zq3j8nFBVBfGzLtFIA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=1pE0kixJRwE44hPnIKwN8aox1dUsnsOzzlAYcxPLYN8=; b=aghQQNZDFYrx
	76mloFmrlW40EOZwIS52X8wLspWvOSLg7NBNVd0asyU3riHco/Hn+vBdaZMHNYfzeDovSbqfos66c
	9O9i6bvcPwXdvlLHr5cHybvOzpm2qvEWhGDvNgURemCfD6e5lAtpd1r1f0z833s0StUlmi2IpVmi8
	XyY4BwSj7NWDlJvr6ll+hLBKUxs8z7pe8zhKd9XWHBfq+1OFgpnrkD46ItZZgT50eFGNj+w9cjJhi
	MWzG14pzNQ6HIa5qILVAetjPEzeulczQHabai0M8uPI13vXO2eSPeUamquaEAFPCTrc0xiuvnBhoa
	rtPumIDoi4cMOQkdri64GA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34652)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xd8dh-00000002BzT-2tJG;
	Mon, 14 Dec 2026 21:41:01 +0530
Message-ID: <44d353df-6378-41ff-a504-3534dea570a4@roeck-us.net>
Date: Mon, 14 Dec 2026 08:11:00 -0800
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] watchdog: imx2_wdt: Allow deferred probe
To: sashiko-reviews@lists.linux.dev, Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: linux-watchdog@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
References: <20261214092625.1991339-1-stefan.ghetu@nxp.com>
 <sashiko-outbox-268193@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-268193@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xd8dh-00000002BzT-2tJG
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:34652
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 18
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfM+1YMw1XX691sGgf36YQgyP/gB+NYeO1A2om1qGFBOYYy39/wZrGow4DHfYnut0IAZJpV5yZfdrW6L9f4TevJwzC6qedXWJRpJkota68hX2XY7BVLfX
 OX/1hUXC3OVIapXJ8ZGF98Yk6++4dOsu4kRj3CXOQ3/gPQJdJfZFOeIogTic8VV+MiNifuwIbTu06Z5hyXKFTjvWUv3tvJuj46c=

On 12/14/26 01:37, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] watchdog: imx2_wdt Fixes tag cites wrapper commit 1cb9204cc6e2
> - [Low] watchdog: imx2_wdt_probe() logs spurious dev_err() on
>    -EPROBE_DEFER
> --
> 
> commit b87b92e9e8f4d6fad1c0490c285ef40029374c9e
> Author: Alice Guo <alice.guo@nxp.com>
> 
>> watchdog: imx2_wdt: Allow deferred probe
>>
>> The driver is registered with module_platform_driver_probe(), which
>> tries to probe the device only once at registration time and discards
>> the probe function afterwards. If a resource such as the watchdog
>> clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
>> the device is never probed again.
>>
>> This is seen on i.MX8MQ when the CCM clock driver is probed after the
>> watchdog driver, leaving the system without a watchdog.
>>
>> Switch to module_platform_driver() and drop the __init annotation from
>> the probe function so that deferred probing works.
>>
>> Fixes: 1cb9204cc6e2 ("watchdog: convert drivers/watchdog/* to use module_platform_driver_probe")
>> Signed-off-by: Alice Guo <alice.guo@nxp.com>
>> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> 
> [Severity: Low]
> Should the Fixes tag point to bb2fd8a844d3 ("watchdog: Driver for the
> watchdog timer on Freescale IMX2 (and later) processors.") instead?
> 
> Commit 1cb9204cc6e2 ("watchdog: convert drivers/watchdog/* to use
> module_platform_driver_probe") only replaced manual module_init() and
> module_exit() wrappers around platform_driver_probe().  The __init
> annotation and platform_driver_probe() registration that prevent deferred
> probing were already present from the original driver commit.
> 
>> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
>> index f3655f2a391cc..17444a632df9e 100644
>> --- a/drivers/watchdog/imx2_wdt.c
>> +++ b/drivers/watchdog/imx2_wdt.c
> 
> [ ... ]
> 
>> @@ -475,6 +475,7 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
>>   MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
>>   
>>   static struct platform_driver imx2_wdt_driver = {
>> +	.probe		= imx2_wdt_probe,
>>   	.shutdown	= imx2_wdt_shutdown,
>>   	.driver		= {
>>   		.name	= DRIVER_NAME,
>> @@ -483,7 +484,7 @@ static struct platform_driver imx2_wdt_driver = {
>>   	},
>>   };
>>   
>> -module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
>> +module_platform_driver(imx2_wdt_driver);
> 
> [Severity: Low]
> With deferred probing enabled, will imx2_wdt_probe() now log a spurious
> error whenever devm_clk_get() returns -EPROBE_DEFER?
> 
> drivers/watchdog/imx2_wdt.c:imx2_wdt_probe() {
> 	...
> 	wdev->clk = devm_clk_get(dev, NULL);
> 	if (IS_ERR(wdev->clk)) {
> 		dev_err(dev, "can't get Watchdog clock\n");
> 		return PTR_ERR(wdev->clk);
> 	}
> 	...
> }
> 
> Each deferred probe attempt during a normal boot will print a misleading
> error message and leave the deferral reason out of
> /sys/kernel/debug/devices_deferred.  Using dev_err_probe() here would
> suppress the log on -EPROBE_DEFER and record the deferral reason.
> 
I agree with Sashiko. Please fix.

Thanks,
Guenter

