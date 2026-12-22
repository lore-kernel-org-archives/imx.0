Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952513;
	b=VRmF0Jny1pigAd+hbncY+Qylh7uLOmVyVNCQUhUMZw5dEyzdmoUTd/CUW0W7X2FE2Keh
	 hLnxrO6Gbqtu0zRj9SCUydzGxn3cmN94o8HMUXTE6pYbVZomYG8bgPP0XWTUpiFwJF226
	 5asC/e8EUdCoNFua8CkIwKa/+3TvRJ2oSK6jQ+5HVgEPv5XuyUlhIiq/+m0GNQuXWZcrw
	 hjuW6rUbU0l5MsX3Ueryr9+Ah5XOeaoDMxIgrgINL+xmOWliHDZv3QrGD6ysvWwbXjYiD
	 MOgcFFuszN1956NVrLFU3VYXt+HQNid+a2QaOEBi7pvoCBM43ldC8XC7GTuEH5+SZhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eWBY5MJ+c70JFrGRExzTwNsji7Fil8spRrYLyaiCr6Y=;
	b=U+92nhEHZqctg9Yur0Oes4KRUvzFUaRfzZXeRFhXCf5No1qE92hi880Ee//7iKQwZxps
	 cdq3umX4Bz+1UmrrIDCuz7tH990GE2PMQAb8IRvFAs2WIL9HF81D1c0FtmkC+VnIO2T24
	 7DgjMX815/Whf7mzYJ0h0rXa3MrGytfSTaGOHlpBGH0Ha6VMZI3hlgfiaq/2lkGYwPOtZ
	 emZq6TPaR7lvOVsUwAoi+hbxwftnSDX6bN8FlISjbkVJfqoattRt+90FmekFSQAzqVaTt
	 GlESjG9f4GzzdFqSzRVkhTgkyL0C+yj6hLA+AFeadV/0L7RtUiivaV6AP5oxTaZ2biw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxJ1WFhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C97606A69C
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 15:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxJ1WFhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB15A1F000D9;
	Tue, 22 Dec 2026 15:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952513;
	bh=eWBY5MJ+c70JFrGRExzTwNsji7Fil8spRrYLyaiCr6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KxJ1WFhL+N3PGC1GVhY8XxajyoG+Owa86F5b6cbK4B70vdWdhpL7OfnWb3nTSmtXG
	 kdjKQZ9hLM68m/zMZQFJrmPjGX7X8RyeemDfStgmmUyBWjWCNJMplk+D7CCgGnwvxx
	 c9yIGmsemz2mQAt2LrwjDWnqCmGqKEfE7TT4cw73y6Q08CiZ9r3VRoxVffaAaGtPBr
	 qceROukSvv/tk6Vlibmyw4DdYwMNbYoNarg2WA+L+D5JKXpMh+ai4RnNTuRVlBo0lj
	 vFgRCwuPrhrn/4y3XYBm7Z9pxAqV6Y1WTbnG2UrM2W66kTHM/D6EBalTAtvVh2QR9X
	 yylJsgdwY1k5A==
Message-ID: <sashiko-outbox-284508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] media: nxp: imx8-isi: m2m: honor data_offset of
 source buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matthias Fend" <matthias.fend@emfend.at>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-imx8-isi-fixes-v1-7-37dda656b8e9@emfend.at>
References: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
 <20261222-imx8-isi-fixes-v1-7-37dda656b8e9@emfend.at>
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
Date: Tue, 22 Dec 2026 15:15:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: imx8-isi: unvalidated bytesused and overwrite on
  OUTPUT buffers
--

commit d279085e2ee77fa2136c23694b074b9fa7ce998b
Author: Matthias Fend <matthias.fend@emfend.at>

media: nxp: imx8-isi: m2m: honor data_offset of source buffers

This commit adds the source buffer data_offset to the M2M input DMA address
and includes data_offset in the size check and plane payload in
mxc_isi_video_buffer_prepare().

> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drive=
rs/media/platform/nxp/imx8-isi/imx8-isi-video.c
> index 78385ab50e16f..685a94dcd301a 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> @@ -977,6 +977,8 @@ int mxc_isi_video_buffer_prepare(struct mxc_isi_dev *=
isi, struct vb2_buffer *vb2
>  	for (i =3D 0; i < info->mem_planes; i++) {
>  		unsigned long size =3D pix->plane_fmt[i].sizeimage;
> =20
> +		size +=3D vb2->planes[i].data_offset;
> +
>  		if (vb2_plane_size(vb2, i) < size) {
>  			dev_err(isi->dev, "User buffer too small (%ld < %ld)\n",
>  				vb2_plane_size(vb2, i), size);

[Severity: Medium]
Should mxc_isi_video_buffer_prepare() check vb2_get_plane_payload() instead
of vb2_plane_size(), and skip vb2_set_plane_payload(), for output buffers?

mxc_isi_m2m_vb2_buffer_prepare() calls mxc_isi_video_buffer_prepare() for
both capture and output queues.  For output buffers, __verify_length() in
videobuf2 only checks bytesused <=3D length and data_offset < bytesused,
leaving the driver to verify bytesused >=3D sizeimage + data_offset.

Checking only vb2_plane_size() accepts a truncated output buffer where
bytesused < sizeimage + data_offset <=3D length and lets the hardware read
past the user-supplied bytesused.  The subsequent vb2_set_plane_payload()
also overwrites the application-provided bytesused on output buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-imx8-isi-f=
ixes-v1-0-37dda656b8e9@emfend.at?part=3D7
