Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952539;
	b=EmczdBlRAesUZy3723pmqXwHgAPsCxYAsgXx8qL1knUFG5tv+eiMzqzJ5s8i04DoNoq/
	 IirK01kv0xJ0CeRjPy7kUQSaLUEJDVxMUjNN/g5GRiFQwhcDuauoimTXQ2Np1UEzNqE27
	 OBq+sTpuJlcuYTCuR5QaJU5J4aQ0U8FKoqCwcz5fOBsh2e1z5UvNeug8Nn32fP1knEXsS
	 4ClVt/4muTEEX7q6xtJORE95l6Nm4hknjnmgOCy5Es3N3nUOBdcrA7GDXDzb6pWhSmV+Y
	 XKB8ZXHJhjxtfH1eMK+g8DBZQJIQA0ggl23W7kjZr0gKNuTHEAmfIQjkrQzbdYt9MMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B8jSAFwjNoUqvxIqZQWfvu35auUSm5/FWAtKNZ92IoQ=;
	b=PFUl6bvVSnaY1AytWnLeVNcITY3twYRacrFYRtFjVXgab5hBSrYSXME30k2TNr4X+Z2m
	 oxeSMWyNcdurmDavPqCD9KgL9kjJrOWwKg9pVdoeGiKVFofqAzTQcNB/UZieuf2UnepmT
	 jYZmvmewtvS7R48YWfF9RGcFSDYmxQy1RII7nMEzNtuMV19Wx5ZOFomiDY5P+olNnOe1o
	 MyInWsRUGmLRSdQg1PiFCCy+XfpTYj0itHDdwXeR1NCDv6xx9B0z8bO8FzuKAZ67xDW+E
	 lxk5Im79AseZbcPRsqk4/mSNTRTmuuCr6ngBmpsXygHdab7OMpQP4hCZjF6WjR1/Vfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFbYtJsQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F6A60A2609
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 15:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFbYtJsQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB2E1F000DA;
	Tue, 22 Dec 2026 15:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952538;
	bh=B8jSAFwjNoUqvxIqZQWfvu35auUSm5/FWAtKNZ92IoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFbYtJsQKG6+d5L+tmpfBUUw0nkXdJO9PvlJRBgmxOu1MK5MiGw4caplMITf9lV9y
	 PlH2PETIDeU7AOPhQLRgBnh/YGt4i5mWknz1N/KnzO9pzeBKO9TJOqy9HdD9d2rzq8
	 hIpnTDF0T7GGgnjnKlSh2nv8zcnjXC2JwH0vb2zv+F6jkWxTyILcsOeKyRtulrvE5U
	 AckC4bH5j4LscFJ9kVFJCnQRYor809lrx+qPUA1j7AXlgjAcYLGuzFVGM6rBbH6ain
	 YjSDKJzLLEiif+rd6cmIPfXejpX6XiWviUzNlmMQBLK7wvVU/okyPr7deaxvFnl+oE
	 4tGXHhUqYHwjw==
Message-ID: <sashiko-outbox-284509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] media: nxp: imx8-isi: m2m: limit processed frames
 to 4095 lines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matthias Fend" <matthias.fend@emfend.at>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-imx8-isi-fixes-v1-4-37dda656b8e9@emfend.at>
References: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
 <20261222-imx8-isi-fixes-v1-4-37dda656b8e9@emfend.at>
Content-Type: text/plain; charset=utf-8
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
Date: Tue, 22 Dec 2026 15:15:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: imx8-isi: __mxc_isi_m2m_try_fmt_vid() accepts non-bypass
  formats >4095
--

commit 186b6b5dcf5474d09087e1e81f0cf8bf9f7211c5
Author: Matthias Fend <matthias.fend@emfend.at>

media: nxp: imx8-isi: m2m: limit processed frames to 4095 lines

This commit introduces MXC_ISI_MAX_HEIGHT_PROCESSED (4095) and rejects
streaming in mxc_isi_m2m_vb2_prepare_streaming() when the output queue heig=
ht
exceeds 4095 lines and the channel cannot use bypass mode.

> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers=
/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
> index 799d5f66efba1..6767e3a21c3d5 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
> @@ -243,10 +243,21 @@ static int mxc_isi_m2m_vb2_prepare_streaming(struct=
 vb2_queue *q)
>  	const struct mxc_isi_format_info *cap_info =3D ctx->queues.cap.info;
>  	const struct mxc_isi_format_info *out_info =3D ctx->queues.out.info;
>  	struct mxc_isi_m2m *m2m =3D ctx->m2m;
> +	bool bypass;
>  	int ret;
> =20
>  	guard(mutex)(&m2m->lock);
> =20
> +	bypass =3D cap_pix->width =3D=3D out_pix->width &&
> +		 cap_pix->height =3D=3D out_pix->height &&
> +		 cap_info->encoding =3D=3D out_info->encoding;
> +
> +	if (out_pix->height > MXC_ISI_MAX_HEIGHT_PROCESSED && !bypass) {
> +		dev_dbg(m2m->isi->dev, "input height %u requires bypass mode\n",
> +			out_pix->height);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should this bypass constraint also be enforced during format negotiation in
__mxc_isi_m2m_try_fmt_vid()?

With the check only in mxc_isi_m2m_vb2_prepare_streaming(), VIDIOC_TRY_FMT
and VIDIOC_S_FMT on the capture queue still accept scaled or color-space
converted formats when output height exceeds 4095.  Userspace can allocate
and queue buffers, or start output streaming, before failing at STREAMON.

__mxc_isi_m2m_try_fmt_vid() already clamps capture dimensions against
ctx->queues.out.format for the 16x downscaling limit.  When output height
exceeds MXC_ISI_MAX_HEIGHT_PROCESSED, it could also clamp capture dimensions
to the output size and require a matching encoding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-imx8-isi-f=
ixes-v1-0-37dda656b8e9@emfend.at?part=3D4
