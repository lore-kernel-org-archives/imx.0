Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057190;
	b=dhM/mpcEFiaUXhdLgysTDayoPbACKY5EJ3rFk6tQAYUhrboJ2V3fqw6oLmNGaaQwNhtH
	 EvYQay+Vxs7Vfk8i+3hUTCl7HN9gWWhFEwSJUaeLAkSV+RcWifWFzetr/e7x3rw2L2Ujg
	 mG2zTkvztLwwqVgPjDyACKhVdAfpQtz1Ve6R2a1nsgtGVEcAlmSLn8YNwvxoswE50xw19
	 Xm+ZhZ82lPQd6lwpiJbpGEHUjTNBhg1nF6a3VbakjOXfYssY0z2/02EQwrAnlZyXnDmvp
	 Uh9JeividzigISpdcEhsbY2hxBLFPlW1Ceguloh0wjNVJBpE9lNYdiQrjzWqNcoiEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057190;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VDZrCP2vWWGJmAJgf7R9jo9azHtFJOSrShSXl0XF60s=;
	b=MKOMaEouVcx3fyK2pVr9dtMe+OO4jARLNdxSdWqpbERVdXlMowMKS0oNrfBRq+XzdOcO
	 95VZQyrqbS/AQpNpJe1O4uimXd55WJDDH9huNwQwUkjDILz5rtgeuyBa3YZCFirkZlaHh
	 2daop1wfOs1d4DEVNxk5iKPYi+JrFKiQ4/5HcUdmSTY8CxOL8A9aVZYKOSSiS1AeN55ET
	 kClUBuTQhrTuQG+ZP8E2TJA4q67XkBkm98zzOsca2NAFX/H3AfhQNzap3FY8+hwtOgxR2
	 Kb4B16ZjBKzHpOrZ/kR9EpAIjDTHUuZhWACooMpu4+EU9iZcWC0J6dhB7Ha4IPtrzwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMuL6pwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E19606A31C;
	Mon, 30 Nov 2026 16:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMuL6pwn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553A91F000C1;
	Mon, 30 Nov 2026 16:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057189;
	bh=VDZrCP2vWWGJmAJgf7R9jo9azHtFJOSrShSXl0XF60s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jMuL6pwniHhWlE6c65UjYZsBqi5d5n5WNierfjsBjE7zbtiUsvUk/nNK4z+rxUits
	 aV6kebjSJpCKsOhoCs8B0BMpz+C4NGJSnjqGPcZqhHp4H01ULDungt8j6p2TM6Ehif
	 wgIOeyz2JUkXkMyH8pK0YbOAAfpm+cljzykvaw+nx9GopRUSKvGY/qFiLWrKapC5IL
	 IdH5gRR4ED+/DTvtxkHgHZtU/Jvl6FKlSYWMIXjNRg0F/VxTszi+EIFQjPqV3B4sOR
	 porlJBcvvoLRuPRgtRDs+FNsV0pfm5TQzIkVfN8GSD1NART6itL22YZilWvUoyDEu4
	 PjbW2TA4W155g==
Date: Mon, 30 Nov 2026 17:46:24 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	"open list:NVM EXPRESS TARGET DRIVER" <linux-nvme@lists.infradead.org>,
	open list <linux-kernel@vger.kernel.org>, imx@lists.linux.dev,
	vkoul@kernel.org, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 1/1] nvme: replace chan->device->dev with
 dmaengine_get_provider_device()
Message-ID: <aw2oYAi26Pc-jgAK@ryzen>
References: <20261103212837.1777874-1-Frank.Li@oss.nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103212837.1777874-1-Frank.Li@oss.nxp.com>

Hello Frank,

The subject for this driver usually has prefix:
'nvmet: pci-epf:' rather than 'nvme:'.


On Tue, Nov 03, 2026 at 04:28:37PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Use the dmaengine_get_provider_device() API instead of directly
> accessing chan->device->dev to get the DMA provider device.
> 
> No functional change intended. Prepare make to struct dma_device private

Nit:
"Prepare to make struct dma_device private ..."

sounds strictly more correct.


> to the DMA engine.
> 
> Assisted-by: LLM

Commit 1e035297ffda ("docs: remove Assisted-by references") dropped this
tag in v7.4-rc1, and checkpatch now reports:

WARNING: Non-standard signature: Assisted-by:
ERROR: Unrecognized email address: 'LLM'


> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
>  drivers/nvme/target/pci-epf.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index a8df176c1a574..4a2def0b7cc3a 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -281,7 +281,7 @@ static bool nvmet_pci_epf_dma_filter(struct dma_chan *chan, void *arg)
>  	memset(&caps, 0, sizeof(caps));
>  	dma_get_slave_caps(chan, &caps);
>  
> -	return chan->device->dev == filter->dev &&
> +	return dmaengine_get_provider_device(chan) == filter->dev &&
>  		(filter->dma_mask & caps.directions);


Code change itself looks good to me though.


Kind regards,
Niklas
