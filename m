Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375828;
	b=PH6XiUluPrGgUJ+nVMzm2zhGXTvXXsAhIkgg42NpX5A9ys/Iy/AKb8nnbfh3jp6peySu
	 g3pvTIwE7xyTb5IXFsdBcMPVhfcc3XgUI8ngEfDhI89OWWf+7Q0p+UUYZOnAUXMNxF0Da
	 Q1HBETFRhRix54ZyYWDQa8G2ukfGhemz29pqapysBeZF4KVD7N9KX5rT1DpbzOewBWLhO
	 wJgNidv5pGvjNIGfezVdcCrVNJjtAJUP3jic6eQpPQUSCMSXfaxbCSbvRDmwl6fHor8Mt
	 cWcqIfih1UC/D6dGpDWzGXsJGmCQ/EHMUnaP6GncojhcP0syAa7c3tdJNy/16ruuBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375828;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=kqs+4rBOpDatyiU5874yi4nm+Bq9rHr3PlD+4R7XVSw=;
	b=ciRUqS0z6JClesV8S6zHm0zZEQDiIy6hWY38lIFeRd27tY/8YNSyceVU/ncdOf4Q7xJn
	 IJE92nmZ3AumUluKWROYpPTYyFd2Bo14N11x2ewJgHK8wCyB1tQ7rchA1t4c3xytKGHMw
	 HvhPfDR6aQLwJMEi2MkJQBy+y6aJwMr4+djIE8e70FLL51by8xjKUIo32oJsCTeezdSgK
	 bZOHjvAqBza+cCgKfyiHYWs2bySdU7vFcOhpnJec1XiiGvWktQykzFAXGiPcbZJGisEcZ
	 z1cy0z6lMJ/LFubaFUTRtY+9Rd0xEZXD1ZZKudxTZPZP/HiKJLevU/RRr1prJODNy1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=m2CsGlhB;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C63606A32D;
	Fri,  4 Dec 2026 09:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C63606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=m2CsGlhB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=kqs+4rBOpDatyiU5874yi4nm+Bq9rHr3PlD+4R7XVSw=; b=m2CsGlhB3J4aihLlXcVTd79rmI
	lHI4pSYt94Z9tDmw1rVMX9KnCtB+Q+Jt4UpzE+yOMaHcYnFo+7mc2hb5+y2/qzcdNxzE41+A6YsjW
	3VVtWQCXoXimwHMk1szk2vBoPWRpBRoa1nVvk0FaRSVeypKFeJXCqkdm3uEFd3fBrmaM6tim4yA0H
	5NbDQyOIsw6QU9wMbLRxrtHYd9y9g9IV0b3JZwrLKfNiUn6dfBPoa7kLfUiqhVqtVtV4TRu0XH9IT
	eX3ADDsYz9gtCX1+XsDmv4V2Dkx1GvTVgJQfD4nSyukQVPQM5ZUXa7fpJCNf8qhqkSnoUeoA/VXDW
	BSavoBqg==;
Received: from 77-38-14-103.dynamic.telemach.net ([77.38.14.103]:57968 helo=[192.168.1.16])
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xZPPe-0000000CTOP-09U2;
	Fri, 04 Dec 2026 10:17:06 +0100
Message-ID: <61f21ca3-e554-4ac9-b1c1-6fae783e79c0@norik.com>
Date: Fri, 4 Dec 2026 10:17:05 +0100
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
Subject: Re: [PATCH] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered
 in suspend
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org
References: <20261203130049.2041041-1-andrej.picej@norik.com>
 <sashiko-outbox-247841@kernel.org>
Content-Language: en-GB
From: Andrej Picej <andrej.picej@norik.com>
In-Reply-To: <sashiko-outbox-247841@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 



On 3. 12. 26 14:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: usdhc1 keep-power-in-suspend conflicts with
>    reg_nvcc_sd1 off
> --
> 
> commit a1cd3759ba1984cab2e31a4a69fc9fbe91d3b37c
> Author: Andrej Picej <andrej.picej@norik.com>
> 
> arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
> 
> This commit adds keep-power-in-suspend to the usdhc1 node so the WLAN card
> is kept powered across suspend.
> 
>> diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
>> index 6043e7d163069..e3e99485fae3e 100644
>> --- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
>> +++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
>> @@ -304,6 +304,7 @@ &usdhc1 {
>>   	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
>>   	assigned-clock-rates = <200000000>;
>>   	bus-width = <4>;
>> +	keep-power-in-suspend;
>>   	mmc-pwrseq = <&usdhc1_pwrseq>;
>>   	non-removable;
>>   	no-1-8-v;
> 
> [Severity: Medium]
> Does keep-power-in-suspend on usdhc1 conflict with reg_nvcc_sd1 being turned
> off during suspend-to-RAM?
> 
> imx8mm-phycore-som.dtsi configures reg_nvcc_sd1 (ldo1) with
> regulator-off-in-suspend under regulator-state-mem, and this board file does
> not override it.  During suspend-to-RAM, regulator_suspend() calls
> pf8x00_suspend_disable() and powers down the NVCC_SD1 I/O rail.
> 
> Both the usdhc1 SDIO pins (pinctrl_usdhc1) and the usdhc1_pwrseq reset GPIO
> (SD1_DATA5 in pinctrl_wlan) sit in the NVCC_SD1 bank.  Dropping NVCC_SD1
> either resets the WLAN card, causing -110 on resume when reinitialization is
> skipped, or leaves 3.3V SDIO pins driving unpowered SoC pads.
> 
> Should reg_nvcc_sd1 be overridden with regulator-on-in-suspend here, or
> should usdhc1 set cap-power-off-card so brcmfmac powers the card off via
> usdhc1_pwrseq instead?
> 

LDO1 is indeed configured off in standby (STBY_EN cleared), but on the
board NVCC_SD1 does not drop in suspend-to-RAM. Measured on a
phyBOARD-Polis (PCB 1532.1, phyCORE 1518.3a) during a 90 s deep suspend:

   NVCC_SD1               3.284 V running, 3.284 V suspended
   WL_REG_ON (SD1_DATA5)  3.282 V running, 3.284 V suspended

The WLAN card keeps its state and Wi-Fi works after resume.

As the card is kept powered, NVCC_SD1 has to stay on, so I will add the
reg_nvcc_sd1 override with regulator-on-in-suspend in v2.
cap-power-off-card would reload the firmware on every resume and rule
out WoWLAN, so I'd keep keep-power-in-suspend.

BR,
Andrej
