Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057887;
	b=1zoUsBA0whU6Oh+NZfsb4M5wGlMddzWCE/gJ6bPcvTvoWcjAnjGPewdm4kPtrwJvSQg1
	 2G9PgB5sBznKaXHYJTlmQwY5XKHUxvT6SWzljj7VuRubeII64O1TOPux8hY211qUKN0EE
	 Z+l/cIQgZc9OdS9yCIErO1Az8SkNQ/sRaj4ZDHCedV7lNu9bM6ZnwYrNbz5Z+LJiEVPqE
	 vSlJmxar8oISrXjGuXnireBEOge0cmk/fycd6KKqTb3N67wXMjLHjyi6dvAl6e+lzn1LJ
	 XC4mCxbiwyViRJRDlxvQ8a+malwPRi4MGbwtX6jv4WW+2nciJWOaaS+XHzOjTw7FL9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057887;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t+BbyumH+TMnlMNTXxgA86Ym6scQhfuwrNAWTJDItH0=;
	b=tf+3OCt8V5uJM9M8GvonM7ZP/TgpVHT1lr1la0Pg2esLYsXgiIsTnINEAS8eVWzoqs+u
	 Pi1AFEkWEZxDJ/Uo/i3pxkgcv/fzzaLKxPnfsvg/kiW2o3WuabLSP0/AyNa0VGcoIyFQ/
	 aeaHbXos5zoGwkH2D7xqYix/gPkZBBBJa55wNixS9D0wNoUgzGfy9b+plKsPLBDtPGOY+
	 V2fLsTfSrYGQOatsNJuw5GUuWjQBrN4dDAqFOv5KwNZAvOfMWXSeIUDm3NPpQK4Eeyikf
	 89jR0ptQZkp42phfeMTQ0YtZBklUPbcE6AGgMbrUcZhQ/RhfU4s06xsxVfoRZgbZlpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDfYIyV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3298606A329
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 16:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDfYIyV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211E81F0089B;
	Mon, 30 Nov 2026 16:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057886;
	bh=t+BbyumH+TMnlMNTXxgA86Ym6scQhfuwrNAWTJDItH0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VDfYIyV3Fok22qfg8NJC1tKCNQgFzo576ZrgHt8/1iuE+YeJGRV6jLIX1fCaUd5cX
	 k/5K2e52GOWeVjzOyfeLKfvNTEDynXeItNQO4abV6C4+owdStVFkQ3dvwjWkid3ESx
	 sJ3b8gNujPhKeovNU8vQ2c5d7cP0Tg2ixiUy9ms3XVaa88IORoU3Aga/0ekHIrfTqO
	 tFoPnVlY+ARBQ5o0U9gGzW02v5Sdn6qHlNabVYxL0jvoQTMUZ2EqoFLLF8L8/zv/fb
	 Ikwxo/Z5QdFbe0QD6oHPQuSJxSCtkSCafovLAnHLA0pcSUnAp4tUTJn7KEFzbXcS2e
	 pEeIiySo76nRQ==
Date: Mon, 30 Nov 2026 17:58:01 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	"open list:NVM EXPRESS TARGET DRIVER" <linux-nvme@lists.infradead.org>,
	imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH v2 1/1] nvmet: replace chan->device->dev with
 dmaengine_get_provider_device()
Message-ID: <aw2rGXDTWCaWAsBp@ryzen>
References: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>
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
In-Reply-To: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>

On Mon, Nov 30, 2026 at 11:54:01AM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Use the dmaengine_get_provider_device() API instead of directly
> accessing chan->device->dev to get the DMA provider device.
> 
> No functional change intended. Prepare to make struct dma_device private
> to the DMA engine.
> 
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
> Change in v2
> - correct tag nvmet
> - change to prepare to make ...
> - remove Assisted-by: LLM
> ---
>  drivers/nvme/target/pci-epf.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index 4199fead04ff3..ffb42244cc233 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -281,7 +281,7 @@ static bool nvmet_pci_epf_dma_filter(struct dma_chan *chan, void *arg)
>  	memset(&caps, 0, sizeof(caps));
>  	dma_get_slave_caps(chan, &caps);
>  
> -	return chan->device->dev == filter->dev &&
> +	return dmaengine_get_provider_device(chan) == filter->dev &&
>  		(filter->dma_mask & caps.directions);
>  }
>  
> -- 
> 2.43.0
> 

Reviewed-by: Niklas Cassel <cassel@kernel.org>
