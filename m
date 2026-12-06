Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526986;
	b=stq6YP7uZ4fHuLl+W3CK7i2vvWR5zXoiemVFzIma3GRqc1E0z2twZWhhVZRGAbB5xYGL
	 dTgnjoYuwo9k7n2xvL8tKGgxbmZVJJ5ovnwCq4M9vkiMvdmpQr2Uxe77lIkQbzxHWIMVB
	 neydbzvUC/6kzVt1nap47xk+TDHYmbu/ywzBBJ9rCcNRCvJyIrFGfdEOFIRjZsBjX+iar
	 JtbSU6NYn/HSjqcbhTVP1xDeRQ6iquHbd9PfqsWjCZS+dSa57l1xHaptBv/60QN4WjwIy
	 /APuJHDwt3B/x4sEVhQN6ZGbDh016QKXu7yc4NjM4rGbb5JFM4lDCs4TdF8Wg/DE1CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526986;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/m40OnPdayPndpvQoJcLPjGcIfqc3d7MuKGowFt+iz0=;
	b=jKQofUvCg9IFooE6/RBF9dgID7qTa+XVdFRxq5jw4rcfchn3DiGOSqqSbajAt7NdWRtj
	 UrT9ubVLSlx3E9IUd4yAy/yn39FsC42jrUsIo7bPTZTygaASSgsbBa5D/zMWy3Y/6vdk8
	 IL8Q4oBAxKE47JiQQ5zFKK2i1C+nslt+ai5JQumFpuDvEgKecXja+xTQ3j8i60ujzpfW1
	 fnImkvCuGwSLI6IgEBuI44bwyaQ6WkvSl8xS/x9HSdspcZC8MVmAAcAF59Ysv1pvCNeF3
	 eSlBMDbgprvvAwKmw60lB/L4aL9OTfqewXhOcvRwMU97DALz8cKe4hdHJy7R3m46mkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HIuQ9VPs;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF7A606A321
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 03:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF7A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HIuQ9VPs
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E492AC43;
	Sun,  6 Dec 2026 04:13:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796526814;
	bh=GWQfUo+uo5tAmWKsH6t/Rqd9VEFB/Q0YK7bbyXth1uA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=HIuQ9VPsPTQoVcC4gtwtxAuwGk8fr3Zom8q5efLD+d/mlFVLmnoqk/S1CnH9rWUsl
	 CIMMp1HGnl+qUzoeJh1wdjeHNkXQWjAan5NEt+AdraGU7Ub66Vf8+ZyC4DCn5OWP5H
	 d28eVhMrYzeTf7xPTinQ3ldNiowNl1oTqeGPCuHo=
Date: Sun, 6 Dec 2026 12:16:08 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ihor Matushchak <ihor.matushchak@foobox.net>
Cc: mchehab@kernel.org, linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, Frank.Li@nxp.com,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com
Subject: Re: [PATCH] media: nxp: imx8-isi: avoid duplicate media device on
 rebind
Message-ID: <20261206031608.GA933703@killaraus.ideasonboard.com>
References: <20261204224502.16170-1-ihor.matushchak@foobox.net>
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
In-Reply-To: <20261204224502.16170-1-ihor.matushchak@foobox.net>

On Fri, Dec 04, 2026 at 11:45:02PM +0100, Ihor Matushchak wrote:
> The async notifier completes every time when a remote subdev is unbound and
> bound back.

That's not something we support in the media subsystem at the moment.
There are plenty of object lifetime management issues, workarounds in
drivers is not the way to go.

> Skip media device registration if it's already registered to
> avoid creating an additional /dev/media* node on each rebind.
> 
> Signed-off-by: Ihor Matushchak <ihor.matushchak@foobox.net>
> ---
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> index 2005584a1215..7c22413b1be7 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> @@ -90,6 +90,9 @@ static int mxc_isi_async_notifier_complete(struct v4l2_async_notifier *notifier)
>  		return ret;
>  	}
>  
> +	if (media_devnode_is_registered(isi->media_dev.devnode))
> +		return 0;
> +
>  	return media_device_register(&isi->media_dev);
>  }
>  

-- 
Regards,

Laurent Pinchart
