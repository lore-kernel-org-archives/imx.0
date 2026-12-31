Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725269;
	b=fqhnZ+EuYgXvnXGq8dOgDBDAOSCGyCoenkPsb7qgYYxUkqUqG9MeSWUoCpU4/5kCn70m
	 81neYbj40MtPt9yRlc4K7PxNNdkYjQhY+X6/6cQMB4JbpUiJfuilv3KiUtinq1vO2mSAp
	 35bv8/A18GcgGEBnoG3ZeCxQ6qJLxJh8hrRCqNBdDlTqQiHf0b930+UUB2hJRxviMyhfr
	 +JDAKbkK3LWuh6hJ+pObaQYrQmxiktbOOH5gNO/0bIwusSCMGjFvWPRZzpDkonH5ySMSD
	 g7729gVNK7h5n7Wq4FfvNnybkkZ51ewF9d+V0kROqsjbELoIo+7UgtSHe/K0zM+97nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725269;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=94/KAoZJzUlJ2IDizPoDDJNGSVeo+SheoJRMmpE8GL0=;
	b=xTuz2QVoxfbQTq7LoZHbV+mMPjLUf+taC49hnV3tBWSRXEM2fQAHJ4Ub1eVvMqPuxack
	 X1M7oNO98x69sA6l+XUX9lbfAuI+yTt1WghrD5jX4rPzJ/s7lkY+yrf6OmCXma9yrN9Ns
	 +3G3H8evr2h6DPCRckgL/pUomDq+g+V9Mti3oaNNFhdx9JWAKqzgGxvdNktY+AibFRhNg
	 Ee1KVee/Lx45Bb2EQTqnb73IjIFgImFY+PPHPQos66GJ1sU1298T7mj5cua3EaCYuJlLG
	 uePYYIezbs2MRTdfMcQ3LwYDWlNmzoQWuGWA/7fWed1nk5t4pSQKWf3bku3qJacI77w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Nbl1hsVT;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CF1606A683
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 13:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CF1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Nbl1hsVT
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9D7271704;
	Thu, 31 Dec 2026 14:51:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798725076;
	bh=Z0EsFwRif+HT3DHpg56uLBAbouUz+kAje9CpvqZHulA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Nbl1hsVTdfdUSXmlih62W3Uee0VaIRi62Q8yJw1md0eL29/OHgbYxv3pEbtiAeOje
	 0jZMUY/trVWWqrdl9Ai7DyaTM/U/9r+qZqepjMQbbRcr2fTEfI9RGM6Xw0BhI8eBWQ
	 mf6r1JQkvJXgmB/6I4SDRttk0wfx2f9ujyQQC3e4=
Date: Thu, 31 Dec 2026 15:54:15 +0200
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
Subject: Re: [PATCH v7 2/6] media: imx8-isi: Exclude RAW10/12/14 output
 formats on i.MX95
Message-ID: <20261231135415.GC1950581@killaraus.ideasonboard.com>
References: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
 <20261218-isi_imx952_v6-v7-2-f745c3c4864d@oss.nxp.com>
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
In-Reply-To: <20261218-isi_imx952_v6-v7-2-f745c3c4864d@oss.nxp.com>

On Fri, Dec 18, 2026 at 10:00:48AM +0800, Guoniu Zhou wrote:
> On i.MX95, the Pixel Link provides MSB-aligned RAW data to the ISI.
> 
> The ISI can left-align RAW samples further when using RAW10/12/14
> output modes, but it has no capability to shift samples right.
> 
> As a result, neither the RAW10/12/14 output modes nor the RAW16
> passthrough can produce the LSB-aligned RAW10/12/14 formats required
> by the V4L2 API.
> 
> Exclude RAW10/12/14 formats from format enumeration on i.MX95.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
> ---
> Changes in v7:
> - Use the renamed RAW output helper for i.MX95 format filtering (Laurent).
> 
> Changes in v6:
> - Pass struct mxc_isi_pipe to format lookup helpers instead of pdata (Laurent).
> - Remove the NULL special case for M2M format enumeration and use the
>   actual pipe context (Laurent).
> - Rename the format filtering helper to use positive logic (Laurent).
> - Clarify in the commit message that i.MX95 cannot produce V4L2 RAW
>   10/12/14 formats because the hardware cannot shift MSB-aligned RAW
>   data to LSB alignment (Laurent).
> 
> Changes in v4:
> - New patch
> ---
>  .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  6 ++--
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c |  3 +-
>  .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 41 ++++++++++++++++++----
>  3 files changed, 41 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
> index a30633a7e2e9..c5cceff67dd6 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
> @@ -320,9 +320,11 @@ mxc_isi_bus_format_by_code(u32 code, unsigned int pad);
>  const struct mxc_isi_bus_format_info *
>  mxc_isi_bus_format_by_index(unsigned int index, unsigned int pad);
>  const struct mxc_isi_format_info *
> -mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type);
> +mxc_isi_format_by_fourcc(const struct mxc_isi_pipe *pipe, u32 fourcc,
> +			 enum mxc_isi_video_type type);
>  const struct mxc_isi_format_info *
> -mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type);
> +mxc_isi_format_enum(const struct mxc_isi_pipe *pipe,
> +		    const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type);
>  const struct mxc_isi_format_info *
>  mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix,
>  		   enum mxc_isi_video_type type);
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
> index 1178947bb548..3e0c0b97b6a8 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
> @@ -487,12 +487,13 @@ static int mxc_isi_m2m_querycap(struct file *file, void *fh,
>  static int mxc_isi_m2m_enum_fmt_vid(struct file *file, void *fh,
>  				    struct v4l2_fmtdesc *f)
>  {
> +	struct mxc_isi_m2m *m2m = video_drvdata(file);
>  	const enum mxc_isi_video_type type =
>  		f->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE ?
>  		MXC_ISI_VIDEO_M2M_OUT : MXC_ISI_VIDEO_M2M_CAP;
>  	const struct mxc_isi_format_info *info;
>  
> -	info = mxc_isi_format_enum(f, type);
> +	info = mxc_isi_format_enum(m2m->pipe, f, type);
>  	if (!info)
>  		return -EINVAL;
>  
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> index ca8fe8782af8..f92d2d0c4c2b 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> @@ -458,14 +458,35 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
>  	}
>  };
>  
> +/*
> + * On i.MX95, the Pixel Link provides MSB-aligned RAW data, so neither the
> + * RAW16 passthrough nor the native RAW10/12/14 output formats can produce
> + * correct V4L2-compatible LSB-aligned output. Exclude these formats.

This could be expanded a bit. The rest of the patch looks good.

I'm testing this series on i.MX8MP and i.MX95 (I don't have access to an
i.MX952 board at the moment). I will likely send a v8 of this series
with updates based on my review comments, as that will be faster than
going back and forth on the list.

> + */
> +static bool
> +mxc_isi_format_supported(const struct mxc_isi_pipe *pipe,
> +			 const struct mxc_isi_format_info *fmt)
> +{
> +	if (pipe->isi->pdata->model == MXC_ISI_IMX95 &&
> +	    isi_out_raw_default_msb(fmt->isi_out_format))
> +		return false;
> +
> +	return true;
> +}
> +
>  const struct mxc_isi_format_info *
> -mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type)
> +mxc_isi_format_by_fourcc(const struct mxc_isi_pipe *pipe, u32 fourcc,
> +			 enum mxc_isi_video_type type)
>  {
>  	unsigned int i;
>  
>  	for (i = 0; i < ARRAY_SIZE(mxc_isi_formats); i++) {
>  		const struct mxc_isi_format_info *fmt = &mxc_isi_formats[i];
>  
> +		/* Skip formats unsupported by the platform. */
> +		if (!mxc_isi_format_supported(pipe, fmt))
> +			continue;
> +
>  		if (fmt->fourcc == fourcc && fmt->type & type)
>  			return fmt;
>  	}
> @@ -474,7 +495,8 @@ mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type)
>  }
>  
>  const struct mxc_isi_format_info *
> -mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
> +mxc_isi_format_enum(const struct mxc_isi_pipe *pipe,
> +		    const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
>  {
>  	unsigned int index = f->index;
>  	unsigned int i;
> @@ -482,6 +504,10 @@ mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
>  	for (i = 0; i < ARRAY_SIZE(mxc_isi_formats); i++) {
>  		const struct mxc_isi_format_info *fmt = &mxc_isi_formats[i];
>  
> +		/* Skip formats unsupported by the platform. */
> +		if (!mxc_isi_format_supported(pipe, fmt))
> +			continue;
> +
>  		if (f->mbus_code && fmt->mbus_code != f->mbus_code)
>  			continue;
>  
> @@ -509,7 +535,7 @@ mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix
>  		  ? MXC_ISI_MAX_WIDTH_UNCHAINED
>  		  : MXC_ISI_MAX_WIDTH_CHAINED;
>  
> -	fmt = mxc_isi_format_by_fourcc(pix->pixelformat, type);
> +	fmt = mxc_isi_format_by_fourcc(pipe, pix->pixelformat, type);
>  	if (!fmt)
>  		fmt = &mxc_isi_formats[0];
>  
> @@ -803,7 +829,8 @@ static int mxc_isi_video_validate_format(struct mxc_isi_video *video)
>  
>  	state = v4l2_subdev_lock_and_get_active_state(sd);
>  
> -	info = mxc_isi_format_by_fourcc(video->pix.pixelformat,
> +	info = mxc_isi_format_by_fourcc(video->pipe,
> +					video->pix.pixelformat,
>  					MXC_ISI_VIDEO_CAP);
>  	format = v4l2_subdev_state_get_format(state, MXC_ISI_PIPE_PAD_SOURCE);
>  
> @@ -1222,9 +1249,10 @@ static int mxc_isi_video_querycap(struct file *file, void *priv,
>  static int mxc_isi_video_enum_fmt(struct file *file, void *priv,
>  				  struct v4l2_fmtdesc *f)
>  {
> +	struct mxc_isi_video *video = video_drvdata(file);
>  	const struct mxc_isi_format_info *fmt;
>  
> -	fmt = mxc_isi_format_enum(f, MXC_ISI_VIDEO_CAP);
> +	fmt = mxc_isi_format_enum(video->pipe, f, MXC_ISI_VIDEO_CAP);
>  	if (!fmt)
>  		return -EINVAL;
>  
> @@ -1281,7 +1309,8 @@ static int mxc_isi_video_enum_framesizes(struct file *file, void *priv,
>  	if (fsize->index)
>  		return -EINVAL;
>  
> -	info = mxc_isi_format_by_fourcc(fsize->pixel_format, MXC_ISI_VIDEO_CAP);
> +	info = mxc_isi_format_by_fourcc(video->pipe, fsize->pixel_format,
> +					MXC_ISI_VIDEO_CAP);
>  	if (!info)
>  		return -EINVAL;
>  

-- 
Regards,

Laurent Pinchart
