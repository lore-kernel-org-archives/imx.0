Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010504;
	b=Y2WSMBrzfyzzPyx2DBK7rVlYaOZ5pMVTLpdiPoJoE9/ilXV+Pj2Zt4apv2zi6Ej2Fe+p
	 Ye9NRDm8k9H4jjl0rAe0xWrwf4IiIsRsQ9djsWuM7twQrVz+EvM8kT7yhxJhqlwr0XywR
	 ox68pFpsOhxWO04f7E5n8DBIV6JETqrAtiY+r9AyuHGvB/pBCNbMrXyygCl7Uha59FYAi
	 S9wdbFhuowPQQNI2cRqUugAd8BRqYIlo/Kpt9PYOLpgrTeWvjt6gPngbGYSZ0/4HlfxO2
	 H437ITfibp7IB/WKr1V+NDBXi1HMLIy981+Vsn0li6Xda2CbtjyTjZf/6PY4pP3FXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010504;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FMThQKrSHKrLCFt9NvuRnP/K9fRF8ohqYZYH3gathvs=;
	b=FXHhrlJqNGD2R7bOP0B0agOmmzAq4zUXJMwWrBRt6oBnxUHuYX+MP57i+H3H3yWDV2FY
	 d1WJsm+wzHQ7+wpYvhyMlStxSLKPLetOSVdCPkE8LzpeRYtw1mHkpfzQG6AoV/C9ThQ9y
	 TilAErKIo3d4lmyW9sO3VzOzJE20fQqvNcQEVW7Q+8z9dJeD/dEiOWBwbG1up6rkP6zzk
	 6ZEf9Ku6M3h1gJMpwZr2ECuDXJqydoru8Wa2fDcN3rTEB1IuGBXAec9y6I9QyZbLKjMUf
	 uxhk1q7BmSyew+0JqKHKzQK+cKlEZnMVSw4ahsOm9/JkKI20rMIxOa2qDXhRoMJfAeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=mR2K21IF;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B3F606A31A;
	Fri, 11 Dec 2026 17:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=mR2K21IF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1797010500;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMThQKrSHKrLCFt9NvuRnP/K9fRF8ohqYZYH3gathvs=;
	b=mR2K21IFSQZhvtMAFkjHIBpMfXWlSOs6THBLplVIHjcp5GFSTk2OHA/a7nNQW+IFMRJRhM
	+wjlR7eiLPiGBKAuC6nVu4gVQ27hyrmgdVSfOSZHNSPFcm95jgBirNoOgvJgHleKNGbk4z
	2PCmDDuJZ7ajRfhDtPlcIPB7PPYw2mM=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id c06f3fd9 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 17:35:00 +0000 (UTC)
Message-ID: <25aff929-bc0a-4f55-89b0-e0f63965257c@kernel-space.org>
Date: Fri, 11 Dec 2026 18:34:59 +0100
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
Subject: Re: [PATCH] dmaengine: edma: update email address
To: Frank Li <Frank.li@oss.nxp.com>, sashiko-reviews@lists.linux.dev
Cc: imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org,
 Frank.Li@kernel.org
References: <20261211-master-v1-1-b489f1181e50@kernel-space.org>
 <sashiko-outbox-264106@kernel.org> <axwzAyJX9DKr1XqL@SMW015318>
Content-Language: en-US, it
From: Angelo Dureghello <angelo@kernel-space.org>
In-Reply-To: <axwzAyJX9DKr1XqL@SMW015318>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 12/11/26 18:29, Frank Li wrote:
> On Fri, Dec 11, 2026 at 05:22:29PM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] dmaengine: edma: original copyright years erased and replaced
>>   with 2026
>> --
>>
>> commit c95857822a20b52636e82a938703c03574cd9470
>> Author: Angelo Dureghello <angelo@kernel-space.org>
>>
>> dmaengine: edma: update email address
>>
>> This commit updates the company name, email address, and copyright year in
>> the file headers of the Freescale/ColdFire eDMA drivers.
>>
>>> diff --git a/drivers/dma/fsl-edma-common.c b/drivers/dma/fsl-edma-common.c
>>> index 513b0f4e5be21..afc330e1561f0 100644
>>> --- a/drivers/dma/fsl-edma-common.c
>>> +++ b/drivers/dma/fsl-edma-common.c
>>> @@ -1,7 +1,7 @@
>>>  // SPDX-License-Identifier: GPL-2.0+
>>>  //
>>>  // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
>>> -// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
>>> +// Copyright (c) 2026 kernelspace, Angelo Dureghello <angelo@kernel-space.org>
> 
> Suppose needn't update years. Do you change big part of code after 2017?
> 

no, i roll back years so on a v2.

> Frank

-- Angelo

