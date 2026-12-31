Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725546;
	b=TCAS4mYNmxM0JEdW4y/zD6iLlFPvnSZJtzuxOKkJi5C1Ldx16h//szhXODbbYov8AUgl
	 sS7V8ikbzoln/NEIPcO3X38NXIqrYqEIa/HIiWqs2wa7GZKdJnumBiwlxz1or1e/5FdB+
	 5YZPtAE7RHMJhP60RZAMWZHE4FkJw4IZm3LYVlYpHfeuaziFps40Vp5gS46lpFHqEFInn
	 QgyOIXx+n0LDVvhGapQKdvVz7mlHq0AUtnH91GRS8vs4v040JGaQE+bztJesTSqTC7jhH
	 UQDwL63Cgh4ZpztQEKzUfFcbRZfGBaoafwrslzC7W53sF5Jecjgk7S68ayvK8gQdWFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725546;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ZQEqN87lJBFBxQPjXVcY0mPo0mzAglJSXyKLgUr/RIM=;
	b=ojSjwIabzckrA04S6Ic9Ye+MT2btmL2m9IvPBaS+HD6RQW7kkvN6URFqN4nKEzuMzf4G
	 wHeM/8wpbkpVHY224iHyYnnZoSAkI+zVbEClG6wHY+mh96VK3llCYD76/Xuudiw9ABbRP
	 qO5T6Lo4BzOj3Tab2k3MkXbvE+VNkySRKze9AcZosej+1INEATnXHiCWDNsyBLo9FDFMp
	 nnsCZfanjiF8VyuST8e+lLACVkBqhnC6zHoo2g8h1F9JB/OFll3zCMKnX2Yhj2NdE9wbi
	 6a7/5vsTbDkIAQFatCAUt+yfmgDPC6Wqmbg6/+y4Kei/6owmagy27Ic/61lsMxYBMKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=UziuZBye;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09450606A31F
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 13:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09450606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=UziuZBye
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E180F2072;
	Thu, 31 Dec 2026 14:55:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798725354;
	bh=EXIcXnyrOadcd+YdMbmbLvJ0WefozSVesNFLvMZ3/sk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=UziuZByeGjubpnnMrHn305gjOaim8HhR5aZu+I/5ETkbuBos05YZrRMuhBLSOea5+
	 rW62l2uUsi0Wv3Ttw723n8PAy+nRgY5onFEEl4/iuXEIplFHBCtAezWOm04/6bt3ra
	 6tiLnV87D3HLtSysFyU1dR81ZQgonDlFK7djlVHI=
Date: Thu, 31 Dec 2026 15:58:53 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v7 3/6] media: imx8-isi: Select MSB-aligned RAW input
 from pixel link on i.MX95
Message-ID: <20261231135853.GD1950581@killaraus.ideasonboard.com>
References: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
 <20261218-isi_imx952_v6-v7-3-f745c3c4864d@oss.nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-isi_imx952_v6-v7-3-f745c3c4864d@oss.nxp.com>

On Fri, Dec 18, 2026 at 10:00:49AM +0800, Guoniu Zhou wrote:
> The ISI receives RAW data from the Pixel Link, whose alignment is
> determined by the SoC integration. Before i.MX93, the Pixel Link
> provides LSB-aligned RAW data to the ISI. Starting with i.MX93, both
> LSB and MSB alignment are supported and can be selected via
> CHNL_CTRL_RAW_IN_MSB_ALIGN, with the default keeping LSB alignment
> for backward compatibility.

As far as I understand, the CHNL_CTRL_RAW_IN_MSB_ALIGN bit informs the
ISI about the input alignment. It doesn't change how the source of the
data aligns it. Is that right ? If so, the above text is a bit
misleading, as setting CHNL_CTRL_RAW_IN_MSB_ALIGN then just wouldn't
work on i.MX93.

I can't test the ISI on i.MX93 as I don't have access to a test
platform.

> From i.MX95 onwards, the CSI formatter
> replaces the gasket and only provides MSB-aligned RAW data.
> 
> Set CHNL_CTRL_RAW_IN_MSB_ALIGN on i.MX95 so the ISI selects RAW
> samples from the high bits of the Pixel Link bus.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
> ---
> Changes in v6:
> - Move this patch after the i.MX95 RAW format exclusion patch (Laurent).
> - Drop the isi_raw_in_msb() helper and inline the platform check (Laurent).
> - Shorten the code comment (Laurent).
> 
> Changes in v4:
> - New patch
> ---
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c   | 8 ++++++++
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h | 1 +
>  2 files changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> index 8a4f980124cf..ddaf9b452663 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> @@ -357,6 +357,14 @@ static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
>  			val |= CHNL_CTRL_VC_ID_1(vc >> 2);
>  	}
>  
> +	/*
> +	 * Starting on i.MX95, the ISI gasket is replaced by a Pixel Formatter
> +	 * that unconditionally aligns data to the MSB. Configure the ISI to
> +	 * select MSB-aligned data.
> +	 */
> +	if (pipe->isi->pdata->model == MXC_ISI_IMX95)
> +		val |= CHNL_CTRL_RAW_IN_MSB_ALIGN;
> +
>  	mxc_isi_write(pipe, CHNL_CTRL, val);
>  
>  	mutex_unlock(&pipe->lock);
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> index 08a70147cd47..17a7cc108f95 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> @@ -20,6 +20,7 @@
>  #define CHNL_CTRL_CHAIN_BUF_NO_CHAIN				0
>  #define CHNL_CTRL_CHAIN_BUF_2_CHAIN				1
>  #define CHNL_CTRL_SW_RST					BIT(24)
> +#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95} */
>  /*
>   * CHNL_CTRL_BLANK_PXL: i.MX8{QM,QXP} only
>   * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX95 only

-- 
Regards,

Laurent Pinchart
