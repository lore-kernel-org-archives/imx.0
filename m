Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143288;
	b=X2YieX/eEdJgSQcUQOcZneOqQbI+bDylFgHWIiajg3qct0bapJdlx31GE7ritoZvBMcY
	 qeBXanGky8yjqHZRxTuSSiX7Vz0zZAdo8ilD1u9+9TMy2YHRu/lqRihTPtZ2I/qOItDf4
	 90jQ0ZNjV6jWMT3AcD6WBzhwUVFmYtODPcwW/QMk0sDn6C2odtveTBqbCweNGk+hJIy48
	 P4Tp81R1t5+i/esYM80wdHEVr2DrXeXsmHx39E2zS9mJ1QF3HoEwdMYXEyUUbqi4NZO/k
	 pSyKm7OYZjvqPsVdO6tzeO2G87qDA3NiM8Ysn/p/n5pvC0LILPE0lX8Pd3SjU5IXKRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143288;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=KYFK4gcgIooUrPTvD2j+AhoGY+zDBFGe5Yrqnkrmfx4=;
	b=FwVRuG4K0bbxKqTEoll+6z/tYVglgWyerI28lMDdjpZ+WnckZhClHJYdfrYCN46MX7bE
	 Pnm8FC6uY21/zGcrt/8XPSllcFAoJCUDvOqxLK36jKCVA7oDD3hD1Eh0qUSLWVQXLDZCX
	 +FmyCJqf5VK/FQRN0cqg0VkYXSTTWnl52+UMcfYwSsfM+lZPPwhXEXU6mFcPxOfdvtqjv
	 OlNOexCmVcuVWz/PV3aDZYoVw1mTgKgjcg9l8gULS+hsyXwUEbYU4pycir909iEMhe7Xx
	 5Fr5+c5o+JQ/U6XBFO9qizacYRO9DhQ3yPz9QiGygAG1qFlkI47+izpqvd5PILfZfyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=mk2C8zxu;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC20606A327
	for <imx@lists.linux.dev>; Sun, 13 Dec 2026 06:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC20606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=mk2C8zxu
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E1EA0229;
	Sun, 13 Dec 2026 07:25:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797143118;
	bh=Z64Eu4CU0GKj+fFrC8iXauZxrfJg2+QejKRY5FmhLbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mk2C8zxuaZqrIluFJwEjqGg3/QwpA50gen5S3z8PRybainBoqWwwIV1w6eRNMf9pi
	 nzxTBhu6lbtnUtu5DjNWLqhRqEgak8RO/TS76gmkwX6OyaFsikB/gnLtOReezTVIJE
	 Shzwb+qzaV1xYqVUMVUMtJIPKwqIV5PqwD/6EkLI=
Message-ID: <750ec25f3882ac13cad7fd7129851abc@killaraus.ideasonboard.com>
From: laurent.pinchart@ideasonboard.com
To: Wanhui Fu <fuwh1120@163.com>
Cc: Frank.Li@nxp.com, martink@posteo.de, rmfrfs@gmail.com, kernel@puri.sm,
 bod@kernel.org, mchehab@kernel.org, s.hauer@pengutronix.de,
 kernel@pengutronix.de, festevam@gmail.com, imx@lists.linux.dev,
 linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Wanhui Fu <fuwh1120@163.com>
Subject: Re: [PATCH] media: imx7-media-csi: Fix video device leak on
 registration failure
Date: Sun, 13 Dec 2026 15:27:56 +0900
In-Reply-To: <20261213055104.940957-1-fuwh1120@163.com>
References:  <20261213055104.940957-1-fuwh1120@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hello,

This is an automated reply.

You have sent a patch or bug report that appears to have been generated
by an LLM. The commit message, code and/or problem description show
little to no real understanding of the issue and changes being proposed,
and lacks adequate testing on real hardware.

Such patches or reports require a large amount of work to handle. They
rely on maintainers to propose - and often even implement - a proper
design. The probability that the author will learn from the experience
to improve their future contributions is close to zero.

As a result, to make good use of maintainer time and keep the kernel
development process sustainable, your contribution has been rejected.

If you believe the change you proposed is important, take time to study
the problem, learn, and develop a solution without AI assistance.
Answering this e-mail or generating a new version of a patch by feeding
this reply to an LLM will only result in your e-mails being ignored.

Please note that if your patch attempted to address an important
problem, maintainers or other contributors can submit and merge a
similar or entirely different fix without crediting you.

Your contributions to the Linux kernel will be welcome if you genuinely
desire to invest your time and learn. If you however persist wasting
maintainer and reviewer time, your e-mail address will be added to my
block list.

Thank you,

Laurent's mail bot

On Sun, 13 Dec 2026 13:51:04 +0800, Wanhui Fu <fuwh1120@163.com> wrote:
> If video_register_device() fails, the release callback is not called
> and the video device allocated in imx7_csi_video_init() is leaked.
>=20
> Call video_device_release() only if video_register_device() fails.
> If media_create_pad_link() fails, imx7_csi_video_register() already
> calls video_unregister_device().
>=20
> Found it by a self-developed static analysis tool and compile-test passed.
>=20
> Fixes: 05f634040c0d ("media: staging/imx7: add imx7 CSI subdev driver")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/media/platform/nxp/imx7-media-csi.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/media/platform/nxp/imx7-media-csi.c b/drivers/media/pl=
atform/nxp/imx7-media-csi.c
> index c6eb4cd5b0b5..3e084f2ffff3 100644
> --- a/drivers/media/platform/nxp/imx7-media-csi.c
> +++ b/drivers/media/platform/nxp/imx7-media-csi.c
> @@ -1615,6 +1615,7 @@ static int imx7_csi_video_register(struct imx7_csi *c=
si)
>  	ret =3D video_register_device(vdev, VFL_TYPE_VIDEO, -1);
>  	if (ret) {
>  		dev_err(csi->dev, "Failed to register video device\n");
> +		video_device_release(vdev);
>  		return ret;
>  	}
> =20
