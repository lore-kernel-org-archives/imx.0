Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109746;
	b=oZwsw3ZngyohBgZiOhNrI1xvoMUsreOJOQii+YGvYVE6xFZW5MPIfj8B2MveS55OCqeq
	 iYCx3/TZrA58Em+KKxFTfi5xil+ZNDCzUp13J0TdacMGCUTS0mQ2ta5mL3ukew/707KAu
	 MrRyayTu38Ie23Uiz1+7WcAlQx2IwzCfUWsH0WktzSSyCqETp0zgTM41r4l5h91zITBWQ
	 Cvj4nAM5DWIUHRP4oPiFgBYKE9wPBAPSnEuZBryUIZQ2SL4jUWsgz4jMEzWNQGCHxTM1N
	 XdaXAEk7WLcCsZ8uBkMZ6KudIghSI2pnhGSy8NIWRcS6z9cCUw4MSUev3kqWi+YnHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109746;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=uTROE2cPYyhVnjstIBVtjrJoSv35dnq/G6MZpBYb0Ig=;
	b=WlndUJWo/R68+rhrROmi85Nt4/swxBzY4O/0NUl7KbhUHKtECBZv9MAW39xZ6yMWYxPD
	 gmlxgwLAWEtgd7z/vYG2V+LDUyAPMyNx5+73CpftWui195bFVsQEtSdPlna1q70+lsyuC
	 EVftiiOBPiGNMTmi4FC/qp1fmPZFuETIpUq0tNrnZMAV71q05lsImSMOVwJO+ZcCa6oMU
	 QiGfXccVVfV9V4w6VHBiITb2I0hZ/o6K+k5NG4yEQwNO18m8e9tZqRF7jDzzaKNWvm9BL
	 8q7CLlLe9ibrB+TIqHvmJZFsMkfPjjdZbtdrsAeyLeKqs5uQ4SHvcz4XNczAglkcnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=oKKrMb5x;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C091D606A33B;
	Tue,  1 Dec 2026 07:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C091D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=oKKrMb5x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=uTROE2cPYyhVnjstIBVtjrJoSv35dnq/G6MZpBYb0Ig=; b=oKKrMb5xok1JY8FKk/kzPtJhBx
	G+iJypZXLWUaoYok25jIyo+tfofBrVAe3dTEl5xfFKUUL5R7VEV/YvDQ63SD6GOKlkYpJxKVq5khO
	g48SAj2B/kmw1fG2/lwoLlahwM1MTe+GnvY+QibME9nXgLqlcHbBYtnKmRM3zyCpeTrsbxJMjZrMf
	XcO7siArRe0ICIu8wZX0RQx6l8pii5+zP3fQGuZrFNTHskphIMsjqlyjgRkkDgemje88c5UyFzVtu
	Ex54t3l7guGMBCdDsSeoEzWfWFObtbCkQupMk0tma+dCxPhJjWQ3fvKUunyOTckRDZJyK9dC3g5sm
	NrPlNIsA==;
Received: from sslproxy04.your-server.de ([78.46.152.42])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <max.merchel@ew.tq-group.com>)
	id 1xYIBr-000NsK-2q;
	Tue, 01 Dec 2026 08:22:15 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy04.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <max.merchel@ew.tq-group.com>)
	id 1xYIBr-0005YT-1Z;
	Tue, 01 Dec 2026 08:22:15 +0100
Message-ID: <dda9054b-95c5-4979-a6f2-8b4df6bcef5d@ew.tq-group.com>
Date: Tue, 1 Dec 2026 08:22:14 +0100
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
Subject: Re: [PATCH] ARM: dts: imx6qdl-mba6: Add EEPROM nvmem cell for all
 board information
To: Frank Li <Frank.li@oss.nxp.com>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, linux@ew.tq-group.com
References: <20261119102531.2995127-1-Max.Merchel@ew.tq-group.com>
 <sashiko-outbox-222965@kernel.org>
 <327196f2-9063-4164-a556-3093a649b5e0@ew.tq-group.com>
 <awSrS1rX359EgDZu@lizhi-Precision-Tower-5810>
Content-Language: en-US
From: Max Merchel <max.merchel@ew.tq-group.com>
In-Reply-To: <awSrS1rX359EgDZu@lizhi-Precision-Tower-5810>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.6/28198/Tue Dec  1 07:26:42 2026)


On 11/23/26 22:08, Frank Li wrote:
> On Thu, Nov 19, 2026 at 01:13:05PM +0100, Max Merchel wrote:
>> On 11/19/26 11:37, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue to consider:
>>> - [Low] ARM: dts: imx6qdl-mba6: duplicate @20 unit-address in
>>>     nvmem-layout
>>> --
>>>
>>> commit b5a0ac272fe3356ca3f0ff5cbf739f7f5d760dab
>>> Author: Max Merchel <Max.Merchel@ew.tq-group.com>
>>>
>>> ARM: dts: imx6qdl-mba6: Add EEPROM nvmem cell for all board information
>>>
>>> This commit adds an EEPROM fixed-layout nvmem cell at offset 0x20 covering
>>> board information on MBa6a and MBa6b carrier boards.
>>>
>>>> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6a.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6a.dtsi
>>>> index aca320ee8f476..9b199b277c220 100644
>>>> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6a.dtsi
>>>> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6a.dtsi
>>>> @@ -29,6 +29,10 @@ nvmem-layout {
>>>>    			#address-cells = <1>;
>>>>    			#size-cells = <1>;
>>>> +			board_info: board-info@20 {
>>>> +				reg = <0x20 0x60>;
>>>> +			};
>>>> +
>>>>    			mba_mac_address: mac-address@20 {
>>>>    				reg = <0x20 0x6>;
>>>>    			};
>>>> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6b.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6b.dtsi
>>>> index c7bbd6195fef1..517913abbc66d 100644
>>>> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6b.dtsi
>>>> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-mba6b.dtsi
>>>> @@ -39,6 +39,10 @@ nvmem-layout {
>>>>    			#address-cells = <1>;
>>>>    			#size-cells = <1>;
>>>> +			board_info: board-info@20 {
>>>> +				reg = <0x20 0x60>;
>>>> +			};
>>>> +
>>>>    			mba_mac_address: mac-address@20 {
>>>>    				reg = <0x20 0x6>;
>>>>    			};
>>> [Severity: Low]
>>> Does adding board-info@20 alongside mac-address@20 under the same
>>> nvmem-layout parent in both dtsi files cause duplicate unit-address dtc
>>> warnings?
>>>
>>> Because both enabled sibling nodes share the @20 unit-address and overlap
>>> at offset 0x20, building the MBa6x DTBs with W=1 or W=2 triggers
>>> unique_unit_address_if_enabled and unique_unit_address warnings.  Could the
>>> fields be defined as non-overlapping cells at their respective offsets, or
>>> exposed through a dedicated nvmem layout?
>>>
>> Hello,
>>
>> the MAC address is the first part of the TQ-EEPROM structure for
>> module/board data (MAC, serial number, type).
>>
>> The function “nvmem_get_mac_address” in “net/ethernet/eth.c” retrieves an
>> nvmem cell containing the MAC address and compares its length to ETH_ALEN.
> Can you create patch to >= ETH_ALEN? Adding new warning is not good. and it
> also doesn't make sense to use overlap range.
>
> Frank
We have discussed this internally. In our view, weakening the length 
check in "net/ethernet/eth.c" is the wrong approach.
>> Therefore, it is not possible to use the same nvmem layout.
>>
>> Consequently, two nvmem layouts are required, both starting at the same
>> offset.
>>
>> I have not found a way to use only the first part of an “nvmem layout” or to
>> create sub layouts for sections of an existing layout.
>>
>>
>> --
>> Best regards,
>> Max
>>
>> TQ-Systems GmbH | Mühlstraße 2, Gut Delling | 82229 Seefeld, Germany
>> Amtsgericht München, HRB 105018
>> Geschäftsführer: Detlef Schneider, Rüdiger Stahl, Stefan Schneider
>> http://www.tq-group.com/
>>
-- 
Best regards,
Max

TQ-Systems GmbH | Mühlstraße 2, Gut Delling | 82229 Seefeld, Germany
Amtsgericht München, HRB 105018
Geschäftsführer: Detlef Schneider, Rüdiger Stahl, Stefan Schneider
http://www.tq-group.com/

