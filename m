Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137931;
	b=hGbNRqMOYSFafBPkUxso01EH4aJ/MpsyhVn5iF0E0pkqAI6VhFrSaI/AocOTtzWDEL0Y
	 j98wNQVX2nkZ+PZGNiEcVLDYzkVxmzzKum6irqVW2FLmF/NgXKp4dV0zC+Bz13kYYcxQV
	 Y9WwpnrwSXtI2SC5PmP/9wdG82U4ip4IaoOtP84XM5dn/eM6rmPTDb1aHpuG7HFut6X8S
	 mlrIFP2N6s9fmIZRuY2Zix3i7MD+wIzSltiABIuS3Ur8frv4W/P1dzygM4n+RwUT/NLLQ
	 +KqWa7JUTixyCGbqhtg76vXAlQFNgmHRq/zNBMicesIIW/dPMTMlepBGH85Jdcl6dRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/3YD06GIwfrs3K5c6x7pnQDlOfCuzoBVAqIpWRlD010=;
	b=gJPQQy4mRCBY0dKgHJxJ9mTLq4VImUkZOEX6HUsx8K1lb35jBVwtj3LRbfaQCXf9Cr91
	 EP9n2GjvJhESRrNeH/EnbP75+OtNeqA/bEdapN010qQC/ffZdfPiY/Z5V+BMZ2uZQ21d5
	 JV3xX4ekgBDR3+itOJdIddgERKICkL+WsZ2KD3RbbGm4kXQaBu5IUPRgaz7LN39/ZTm0c
	 8EtWM1vbPnR6+B6pzplDJAMAzE5oDv/Iw5kjd8q6BvxUusPDzPLXGn0em1VkPLHSi5/BW
	 r4xVpj+ha/5ILwOa2rXKS2/XDN7RSYXxAEDl0wb8prN20v55rLAuaT0lx6VGBKb3xlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbSaZUs9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F29606A31A
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 15:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbSaZUs9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753DD1F00932;
	Tue,  1 Dec 2026 15:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137930;
	bh=/3YD06GIwfrs3K5c6x7pnQDlOfCuzoBVAqIpWRlD010=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dbSaZUs9GLIxR1aehGYnS9E3PVzkjO/A8w5lkDFv5QfQQVGfXaHHL9ImqFWQeUI9C
	 qST1Ci4eyw7QnocMsD5ejImJopICWZ6ZfYBrF6fjLsNgel+AUPC0rd4k+OtwdUVYS/
	 sgIunLz+1NP9Ufop6tQb5EGLUZ00W9yQbdhkbDeROR8Iz+tkMyIZgnFuVO2xR95LNh
	 O/mizXFeYOQc8dGh4LEkTNZTyVFYOQ3d51bAOdnor/dBsFEG9CvFpf9z4D0Y2mFDOx
	 p9+JwADBTnR0gcEERqBAiyfgyyyj+5QWhwNRXVp199q7HHWK27T8JUVWF2DgD7ufNI
	 7N0QlXsgXbDFg==
Message-ID: <sashiko-outbox-243559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] media: imx: remove frame interval monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaqi Shi" <shijiaqi_develop@163.com>, imx@lists.linux.dev
Cc: Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261201145939.840441-3-shijiaqi_develop@163.com>
References: <20261201145939.840441-1-shijiaqi_develop@163.com>
 <20261201145939.840441-3-shijiaqi_develop@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 15:12:10 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: imx: leftover ctrl_hdlr and event flag in
  csi_link_setup()
--

commit 6f716e2afb6327485ec2c915b81e9c49fba76201
Author: Jiaqi Shi <shijiaqi_develop@163.com>

media: imx: remove frame interval monitor

This commit removes the i.MX-private frame interval monitor (FIM), its
controls and event definitions, its CSI and capture integrations, and its
documentation and TODO entry.

> diff --git a/drivers/staging/media/imx/imx-media-csi.c b/drivers/staging/=
media/imx/imx-media-csi.c
> index c30fd5c37b536..8b8451ae2cf5e 100644
> --- a/drivers/staging/media/imx/imx-media-csi.c
> +++ b/drivers/staging/media/imx/imx-media-csi.c
[ ... ]
> @@ -1115,12 +1096,6 @@ static int csi_link_setup(struct media_entity *ent=
ity,
>  			goto out;
>  		}
> =20
> -		if (priv->fim) {
> -			ret =3D imx_media_fim_add_controls(priv->fim);
> -			if (ret)
> -				goto out;
> -		}
> -
>  		priv->dest =3D IPU_CSI_DEST_IDMAC;
>  	} else {
>  		if (!is_media_entity_v4l2_subdev(remote->entity)) {
[ ... ]
> @@ -1877,11 +1829,6 @@ static const struct media_entity_operations csi_en=
tity_ops =3D {
>  	.get_fwnode_pad =3D csi_get_fwnode_pad,
>  };
> =20
> -static const struct v4l2_subdev_core_ops csi_core_ops =3D {
> -	.subscribe_event =3D csi_subscribe_event,
> -	.unsubscribe_event =3D v4l2_event_subdev_unsubscribe,
> -};
> -
>  static const struct v4l2_subdev_video_ops csi_video_ops =3D {
>  	.s_stream =3D csi_s_stream,
>  };
> @@ -1900,7 +1847,6 @@ static const struct v4l2_subdev_pad_ops csi_pad_ops=
 =3D {
>  };
> =20
>  static const struct v4l2_subdev_ops csi_subdev_ops =3D {
> -	.core =3D &csi_core_ops,
>  	.video =3D &csi_video_ops,
>  	.pad =3D &csi_pad_ops,
>  };

[Severity: Low]
With FIM and csi_core_ops removed, the CSI subdev has no remaining
controls or events, so should priv->ctrl_hdlr and V4L2_SUBDEV_FL_HAS_EVENTS
be removed as well?

imx_csi_probe() still sets V4L2_SUBDEV_FL_HAS_EVENTS on priv->sd.flags and
attaches priv->ctrl_hdlr to priv->sd.ctrl_handler, and disabling a source
pad link in csi_link_setup() still tears down and re-initializes the empty
handler:

drivers/staging/media/imx/imx-media-csi.c:csi_link_setup() {
    ...
	if (flags & MEDIA_LNK_FL_ENABLED) {
		if (priv->sink) {
			ret =3D -EBUSY;
			goto out;
		}
	} else {
		v4l2_ctrl_handler_free(&priv->ctrl_hdlr);
		v4l2_ctrl_handler_init(&priv->ctrl_hdlr, 0);
		priv->sink =3D NULL;
    ...
}

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201145939.8404=
41-1-shijiaqi_develop@163.com?part=3D2
