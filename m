Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807263;
	b=HkyHFLLGrBnYrJzYb8WaxsoLXxxkzUI2+JqGr0XOvZ2Kz6v8FZrAQb23k6hh4mbzoYyw
	 GcXV4yBVdBmzdB0o8y3qHgVvkEq6tpkhEEtIMGIFeyrjb/LJM+30JR1vyJPQJPaOWVg0p
	 wSFxYNSUi3JdjMB27QFc+YdqICZPG/IEFLVwBLZ6hzTK6KPye4OEsmZYJRE2ye7qk0WdR
	 sRqUeJPHfPq3fr4jMS+tPd4QvKTpF1xhF3LYgm20cv5jWtRkimA26QUHeC1H5+nSjOqVt
	 qTnKrRQaz2Vldm065X6KUWvPINJrdV072RepOeF+6H37R9PmwOwlGywJpvGPnEF4orQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807263;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5mZvvOYNfkpm96fJXKD+FV11Fy9f19bWz1NJTJ0Mcp0=;
	b=gJd8KDbP2jxl7vNG3ysRvyqSIESd7bKHqpC9vmC/Cka6KO3uY9kDHoczx64MHhxc+k/A
	 uTvAfW/Nm04U7p+V8x9KrBfnkyUeFj3QxWb0gtuyQJuFZAJgnvU35mg8o8ZcMesidBYHR
	 uDo3lt2O41HDH9S80MBXiISv3v8c795koHRytNd7vmCbwx9P3GqIBlVxLwFfQdv2IfBGq
	 k8PEiFFJJWFHYWrmttXdoaXjEj1CTzD/8AE8RJ1I+Gf0FukgdEB/tgj28LJv0tNjJ867H
	 JHi8HF38U3RdmOMLa5oiCF74qN2XpPqaqgx1HlO5BU8mBTGkzzTpZEzUoyAEbIXOtIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=V4HufmaF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB18606A31D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 09:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=V4HufmaF
ARC-Seal: i=1; a=rsa-sha256; t=1796807210; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IzQUpOhSi75HgUxlWfS3kbcTJwrPhmUDp7+pZtwl8xNubRMhKnA8rv7dT20MrRBzmK9eyMaexGLdtowctfTjuoM3v7WAyY6cyvhMkAZctI0LD5RI9vcx1Xn1+LPRf9odNCkDpWxILp1L00TcyM0KY2pc7vnJcIF1BWoIK7OT8pE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796807210; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5mZvvOYNfkpm96fJXKD+FV11Fy9f19bWz1NJTJ0Mcp0=; 
	b=LPIzBPzCoX6xgr62Ajbo6svAqm+g1VWWTLgiCPp+RzpIraq4wuocc5ggtwjdvxHUDrH+I7JKHTd5RFTVF0D/s1Jblou2baNj16W4gjjn8bZpaJT1CHxNcNy6ae2wdc/8bEhmpDYwR8aHS00azn5IVPadWqRegmfDz/SRcL9AmUY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=V4HufmaF49uEdfQt6gBYaIIOm6lIolpv33azjfgE8+TpbjNjQtXio1NcnT0t1hMC/8sd/K7ECGxyTMpUM4WluHkqB3BvuRbI+NY5vl7F3WxDhRpWqPTokln334FEiy56H9ydV/6fZBY5eu23vJqnwFnANvuZWB62S5CkuMxjcI4=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=5mZvvOYNfkpm96fJXKD+FV11Fy9f19bWz1NJTJ0Mcp0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796807207063256.1217252527555;
	Wed, 9 Dec 2026 01:06:47 -0800 (PST)
Message-ID: <3e61b292-8ec0-4b49-8c38-67122ae89bdc@collabora.com>
Date: Wed, 9 Dec 2026 10:06:41 +0100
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
Subject: Re: [PATCH v1 1/4] media: verisilicon: g1: rework VP8 codec
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.li@oss.nxp.com>
Cc: p.zabel@pengutronix.de, mchehab@kernel.org, Frank.Li@nxp.com,
 s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, kernel@collaboar.com
References: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
 <20261208165810.58657-2-benjamin.gaignard@collabora.com>
 <axhjzQESlCqvTVr-@SMW015318>
 <5d341fa23b85b653efff853f2d241285cfa2f86d.camel@collabora.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <5d341fa23b85b653efff853f2d241285cfa2f86d.camel@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Le 08/12/2026 à 22:16, Nicolas Dufresne a écrit :
> Le mardi 08 décembre 2026 à 14:08 -0600, Frank Li a écrit :
>> On Tue, Dec 08, 2026 at 05:58:07PM +0100, Benjamin Gaignard wrote:
>>> The codecs implemented for G1 hardware do not use the `hantro_reg`
>>> structure to describe registers bitflieds, unlike the codecs
>>> developed later for G2.
>> And empty line between paragraph
>>
>>> This patch changes how hardware bitfields are described to unify
>>> the coding style across the Verisilicon driver.
>>> It also introduces a new way of programming the hardware: all values
>>> are first written to memory and then copied to the hardware in a
>>> single operation.
>> Are you sure that tolerate difference write order to register?
> The ip only tolerate raster order for the register writing, this has been a
> common source of bug, similar to skipping a register, even if not useful
> for the specific codec used in the current operation.

Yes it works very well on the hardware.
I have fully test it on imx8mq.

Benjamin

>
>>> This new approach will be used in the next generation of hardware
>>> to improve performance.
>> why? I suppose should be similar if use writel_relaxed().
> I guess we don't know what we are doing, and the doc says use that only if
> you know what you are doing. But to be fair, for codec we really want to go
> the shadow buffer direction as it open up bunch of optimization, including
> programming the register in ram ahead of the completion IRQ.
>
> Nicolas
>
>> Frank
>>
>> _______________________________________________
>> Linux-rockchip mailing list
>> Linux-rockchip@lists.infradead.org
>> http://lists.infradead.org/mailman/listinfo/linux-rockchip
