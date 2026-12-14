Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254758;
	b=fLjJGoDK3tmvVZHHL7hJmPTgLO3eELNRDrH9LNYo8yVKR/PoSqAZPUFu9i9ELUyBapwh
	 7WeeDGZKng31e/gd1W8p6HYXGkrHSygwSF0xHMPBxOoClbHmsxwJeuLz5OrdVC0WG8Q6Z
	 YhJL6T/tyz5xUHe54HBpRoFhklP5O6r/B4F0n7bHF0ha5Xv1DwtNY5fd3SX9lRxc3oi1Y
	 QGz4qSzha+M3Fk8pJs7NxZYcwa84/DLgHpI1IAtqKQ0PvqVGw3z0iD1/DG4zVekNAw6bA
	 PBGVJSpklZFY2T9NboJFCqvIdQtN+FLDQCbB4WdfMSGwXisAodMyaIwF/Xu3WFdTjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254758;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=U4aeiKp8CdrNLLmhMqfgSQTPAGETIEr28P4DTLonui8=;
	b=NQAarcGyX1QJXjvUxNQu5FCT3kh2cbuzidHNdZCjzMmRYAGSTZiSblhTTlif78ar0nMg
	 oHe1HjoHgh5mFLZiFc8H42Qt6o+P56qOcUiBHtT+IsV53dicyoxO+0O4exm64QbaTp5YY
	 XSJfMjD3C43UCZg1FJCKnilZVrcwuueppYUZZ2KBKfd6IC1gYXpGFXAgEFtdYO1A1KBrW
	 ZHirqC6j5qjzP9E61y3pbzUdtLiA6HZUxvMSNzgpAkbcYqU0mbxfC0zs+nlMNN+D4ZkRC
	 qGH5I+fowyRSvg2+tCMghzb37JkS/GApZjgH3uDgXqgNWo7ELTFkoYA8jHyi7pm7OIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=CJoL31Ke;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDFE606A31D
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 13:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=CJoL31Ke
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=U4aeiKp8CdrNLLmhMqfgSQTPAGETIEr28P4DTLonui8=; t=1797254756; x=2112614756; 
	b=CJoL31KeR8Qh7h4x9BnFbwVNUGIFnsF9jbq4E/Ujr37Imr7EN94YiNRy7obNPmrop1q5O1ndikB
	+eivlxblVjsy2reFZQI0X07jf92omhanwb2gQomGUMrTJVYjKdtVSZSuHYmxDPSSO6EWZsebOjB3l
	c5LoqpLZ4X5p2a5RCnqUBDLPcCnwbYznNt+rYh523Mka9yaKA/nEBPrKeRJNLUL3Y+xMfz/WDtCta
	4APGKRyDucnSCTId/dwOnIeBjLevgO5RaIJEA4pawSBZDP7KhRRimnXTGYdfzR1VW8oeHAfjyaFY9
	vuSZKubbkEbvgJT+6VeGCK28d1a0weh7/vEg==;
Received: from [179.105.94.163] (helo=[192.168.0.4])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xd63p-00000005suD-2Gyo;
	Mon, 14 Dec 2026 14:25:49 +0100
Message-ID: <794fb425-48de-477b-9914-e1b6f8761f33@igalia.com>
Date: Mon, 14 Dec 2026 10:25:43 -0300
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
Subject: Re: [PATCH 1/1] drm: use dmaengine API instead of raw function
 pointers
To: Frank Li <Frank.li@oss.nxp.com>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 "open list:DRM DRIVERS FOR TI OMAP" <dri-devel@lists.freedesktop.org>,
 open list <linux-kernel@vger.kernel.org>
Cc: vkoul@kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
References: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
 <axbafntxBDNxOrM6@lizhi-Precision-Tower-5810>
From: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Content-Language: en-US
Autocrypt: addr=mcanal@igalia.com; keydata=
 xsBNBGcCwywBCADgTji02Sv9zjHo26LXKdCaumcSWglfnJ93rwOCNkHfPIBll85LL9G0J7H8
 /PmEL9y0LPo9/B3fhIpbD8VhSy9Sqz8qVl1oeqSe/rh3M+GceZbFUPpMSk5pNY9wr5raZ63d
 gJc1cs8XBhuj1EzeE8qbP6JAmsL+NMEmtkkNPfjhX14yqzHDVSqmAFEsh4Vmw6oaTMXvwQ40
 SkFjtl3sr20y07cJMDe++tFet2fsfKqQNxwiGBZJsjEMO2T+mW7DuV2pKHr9aifWjABY5EPw
 G7qbrh+hXgfT+njAVg5+BcLz7w9Ju/7iwDMiIY1hx64Ogrpwykj9bXav35GKobicCAwHABEB
 AAHNIE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+wsCRBBMBCAA7FiEE+ORdfQEW
 dwcppnfRP/MOinaI+qoFAmcCwywCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ
 P/MOinaI+qoUBQgAqz2gzUP7K3EBI24+a5FwFlruQGtim85GAJZXToBtzsfGLLVUSCL3aF/5
 O335Bh6ViSBgxmowIwVJlS/e+L95CkTGzIIMHgyUZfNefR2L3aZA6cgc9z8cfow62Wu8eXnq
 GM/+WWvrFQb/dBKKuohfBlpThqDWXxhozazCcJYYHradIuOM8zyMtCLDYwPW7Vqmewa+w994
 7Lo4CgOhUXVI2jJSBq3sgHEPxiUBOGxvOt1YBg7H9C37BeZYZxFmU8vh7fbOsvhx7Aqu5xV7
 FG+1ZMfDkv+PixCuGtR5yPPaqU2XdjDC/9mlRWWQTPzg74RLEw5sz/tIHQPPm6ROCACFls7A
 TQRnAsMsAQgAxTU8dnqzK6vgODTCW2A6SAzcvKztxae4YjRwN1SuGhJR2isJgQHoOH6oCItW
 Xc1CGAWnci6doh1DJvbbB7uvkQlbeNxeIz0OzHSiB+pb1ssuT31Hz6QZFbX4q+crregPIhr+
 0xeDi6Mtu+paYprI7USGFFjDUvJUf36kK0yuF2XUOBlF0beCQ7Jhc+UoI9Akmvl4sHUrZJzX
 LMeajARnSBXTcig6h6/NFVkr1mi1uuZfIRNCkxCE8QRYebZLSWxBVr3h7dtOUkq2CzL2kRCK
 T2rKkmYrvBJTqSvfK3Ba7QrDg3szEe+fENpL3gHtH6h/XQF92EOulm5S5o0I+ceREwARAQAB
 wsB2BBgBCAAgFiEE+ORdfQEWdwcppnfRP/MOinaI+qoFAmcCwywCGwwACgkQP/MOinaI+qpI
 zQf+NAcNDBXWHGA3lgvYvOU31+ik9bb30xZ7IqK9MIi6TpZqL7cxNwZ+FAK2GbUWhy+/gPkX
 it2gCAJsjo/QEKJi7Zh8IgHN+jfim942QZOkU+p/YEcvqBvXa0zqW0sYfyAxkrf/OZfTnNNE
 Tr+uBKNaQGO2vkn5AX5l8zMl9LCH3/Ieaboni35qEhoD/aM0Kpf93PhCvJGbD4n1DnRhrxm1
 uEdQ6HUjWghEjC+Jh9xUvJco2tUTepw4OwuPxOvtuPTUa1kgixYyG1Jck/67reJzMigeuYFt
 raV3P8t/6cmtawVjurhnCDuURyhUrjpRhgFp+lW8OGr6pepHol/WFIOQEg==
In-Reply-To: <axbafntxBDNxOrM6@lizhi-Precision-Tower-5810>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 07/12/26 13:10, Frank Li wrote:
> On Fri, Oct 02, 2026 at 04:06:19PM -0400, Frank.Li@oss.nxp.com wrote:
>> From: Frank Li <Frank.Li@nxp.com>
>>
>> Replace direct calls through dma_async_tx_descriptor and
>> dma_device function pointers with the proper dmaengine API
>> wrappers in vc4_dsi and omap_dmm_tiler.
>>
>> Assisted-by: LLM
>> Signed-off-by: Frank Li <Frank.Li@nxp.com>
>> ---
> 
> Anyone take care this patch, which impact the whole dmaengine cleanup
> work.

If someone from the OMAP folks acks the patch, I can push it to drm-
misc-next.

Best regards,
- Maíra

> 
> Frank
> 
>>   drivers/gpu/drm/omapdrm/omap_dmm_tiler.c | 2 +-
>>   drivers/gpu/drm/vc4/vc4_dsi.c            | 8 +++-----
>>   2 files changed, 4 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c b/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
>> index a2c702b831a7c..c5dd350f937f4 100644
>> --- a/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
>> +++ b/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
>> @@ -87,7 +87,7 @@ static int dmm_dma_copy(struct dmm *dmm, dma_addr_t src, dma_addr_t dst)
>>   		return -EIO;
>>   	}
>>
>> -	cookie = tx->tx_submit(tx);
>> +	cookie = dmaengine_submit(tx);
>>   	if (dma_submit_error(cookie)) {
>>   		dev_err(dmm->dev, "Failed to do DMA tx_submit\n");
>>   		return -EIO;
>> diff --git a/drivers/gpu/drm/vc4/vc4_dsi.c b/drivers/gpu/drm/vc4/vc4_dsi.c
>> index 0148f2befed14..b1626c2d3a582 100644
>> --- a/drivers/gpu/drm/vc4/vc4_dsi.c
>> +++ b/drivers/gpu/drm/vc4/vc4_dsi.c
>> @@ -628,16 +628,14 @@ dsi_dma_workaround_write(struct vc4_dsi *dsi, u32 offset, u32 val)
>>
>>   	*dsi->reg_dma_mem = val;
>>
>> -	tx = chan->device->device_prep_dma_memcpy(chan,
>> -						  dsi->reg_paddr + offset,
>> -						  dsi->reg_dma_paddr,
>> -						  4, 0);
>> +	tx = dmaengine_prep_dma_memcpy(chan, dsi->reg_paddr + offset,
>> +				       dsi->reg_dma_paddr, 4, 0);
>>   	if (!tx) {
>>   		drm_err(drm, "Failed to set up DMA register write\n");
>>   		return;
>>   	}
>>
>> -	cookie = tx->tx_submit(tx);
>> +	cookie = dmaengine_submit(tx);
>>   	ret = dma_submit_error(cookie);
>>   	if (ret) {
>>   		drm_err(drm, "Failed to submit DMA: %d\n", ret);
>> --
>> 2.43.0
>>

