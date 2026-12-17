Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473363;
	b=Tqv7ucg7sPJEIl6MXOJOoplLTtza44L1kj9KmEvzfvGV+49t0WHycy/M9tzMmU9XKHz2
	 S89WJghV5+6YMBOTWuOwh3Cq5QL+U7KGKKC7eeHVZx83mW69qmiZm304tP57OkjiUmG7U
	 plgMv+IKCFPuegnHvt5Rqwrf6yGB7+st6c9DYItbwoR7bhdsTMjdVhWJSrMUuyB/xXVlh
	 hSJIrm+y/y4I34KxQyadrLw2uTKal/zOTzBSKtZf+gkWL9B7Zs4m/G+/DJMyAsFC/6c6x
	 vAZ2BfZ5uE84huYNwD9/pllBcOgz2W2hKopsewntTTSkRchs8FJjBopGayz9C3sWKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473363;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=NSQkhB48PGtpGPLSDrdE6PkY9Gos+jMezcJ2kiYFm6A=;
	b=4o+L12MOub2RSyZSEA0LPwBkMwqIOUHumw/0K4YfLuz8VB4ZdgNydNAcuwMNoMGHi7Dv
	 +hHXKgRMCACLRnbhjW9rMnO17jTQnsS8rmsm8ZqiOAj/FmS5lpMoSokfXpcnAQ/CBpnMk
	 JUrq40LNDIzSuE6gK/Z5dcTTIVqvaTxC7iRrCXAiOVtKp9kATuIn8B8J64UiV4TG6PLG/
	 jNDoXJQcCO8oqqW5wwM5iSZWfmRct0xU2r+fK4ZpoUJP6A9np5sSWRRZMGgIMV4+mqyRJ
	 fHfrLC19YV5XjEQI3Kxdu+J06E1CMkburbyQ4QZjIsokXSWYQ+iDvUyEoI+2B/cYlZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RihKh2Fw;
	arc=none smtp.remote-ip=160.236.53.68
Received: from mail-m1602365368.xmail.ntesmail.com (mail-m1602365368.xmail.ntesmail.com [160.236.53.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CE8606A320
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 02:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CE8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RihKh2Fw
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 713962ff6;
	Thu, 17 Dec 2026 10:09:10 +0800 (GMT+08:00)
Message-ID: <a1886f88-1cba-48c2-923e-8576f7f9df6e@rock-chips.com>
Date: Thu, 17 Dec 2026 10:09:09 +0800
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
Cc: shawn.lin@rock-chips.com, Bjorn Helgaas <bhelgaas@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
To: Bjorn Helgaas <helgaas@kernel.org>
References: <20261216220523.GA2712664@bhelgaas>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261216220523.GA2712664@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa281c2b19a03a4kunm9f13638d5c9d6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk1IVhhCHk5NGUJKT0JKGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=RihKh2FwJ3Dwkjg73nfDoaD1/SU3SXzUbMx/UYVSjWyoTT/GBvLkRdfh+2l17+SMs2xfCI+2tmjWAWXdmw9i1VuidzjP5XDOE4JkdrcGtv5zoF5K882mg0mtmuL9M3TnHXGifwgcgWHGqeYkWrlb7jvSx6YgNz53xKJtkzDxDAI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=NSQkhB48PGtpGPLSDrdE6PkY9Gos+jMezcJ2kiYFm6A=;
	h=date:mime-version:subject:message-id:from;

Hi Bjorn

在 2026/12/17 星期四 6:05, Bjorn Helgaas 写道:
> On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
>> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
>> callback but ignores its result, so a platform that fails to send
>> PME_Turn_Off still has the link brought down as if the handshake had
>> completed.
>>
>> Turn the callback into an int returning function and propagate its
>> error from dw_pcie_suspend_noirq(), matching how the generic
>> dw_pcie_pme_turn_off() path is already handled.
>> ...
> 
> I think these can be simplified slightly:
> 

Sure, will improve it later on top based on your suggestion.

Thanks.

>> +static int ls_pcie_send_turnoff_msg(struct dw_pcie_rp *pp)
>> ...
>> -	if (ret)
>> +	if (ret) {
>>   		dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
>> +		return ret;
>> +	}
>> +
>> +	return 0;
>>   }
> 
>    if (ret)
>      dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> 
>    return ret;
> 
>> +static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
>>   {
>> ...
>> -	if (ret)
>> +	if (ret) {
>>   		dev_err(dev, "Failed to get ready to enter L23 message\n");
>> +		ret = 0;
>> +	}
>> +
>> +	return ret;
>>   }
> 
>    if (ret)
>      dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> 
>    return ret;
> 

