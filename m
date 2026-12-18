Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559524;
	b=4xdOBnCcBQm1Z0eH9eFp5TPgfpyCtCWPTQGDqXAMW49PukTvCga9feNFlBZC3jqYRwgR
	 B36J21Mlc1hUuy4OTHmfWTX7dh1G1gcp4QacjkmHb/936Ut14qyJGrF65K4w9aM4EB26A
	 cXkEEKylFeOViTmDM1XAOt8viGWcr2JGyDhbmgVf1At2VcC/Wl60npRKSUeb/H1t0ZJcI
	 WNviQ6dH/kfwhqkfINstn50usZiqcXo87CUu+O4rl1E/gz4m7+67wzgCRNfrqIQCIswGq
	 vrWTRduCw5RCrQNoAq0KJbvcHIv0dWZAM5a2ahiVgca1Si1YK2PNGRQpFQ4CuXNY7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XstvWJOZ6cObOU2HCzsDm3w8URyy1ZV9FFsyH6d5BZU=;
	b=Cn6bQJZVrUpAsgsgsgy8nGCbmRjNb4V5aYF0urXwLJdi4Ywkc6d43RKHjvlSEkBBtl0k
	 aQlVSxBguWhfvhT3hopKGFFGkcje0QEsYyTdUENylmHA9pNGeoXz3WcKmysTr2eZ5C9UT
	 70QGf/E/3opJIyGG2M4nkXhpzknVucoLsbqkjoNMEQYn96jwdmnbH/sP+uck8pVL0nO9h
	 /StAr06JYQZwT/ArZjvcs+Z/gEg/OfgmJCjM5Uc6PkVSwOWq7Fym/xUThcLg5Ufjl88EO
	 VlxRZn/ghf+LvHVrSlTdozQ8oNaGtSDEq0fDMWN/8MyEHLa5M6AgzLBPJxciZNQZOGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5nimLg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED54606A690;
	Fri, 18 Dec 2026 02:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5nimLg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C2A1F000D9;
	Fri, 18 Dec 2026 02:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559524;
	bh=XstvWJOZ6cObOU2HCzsDm3w8URyy1ZV9FFsyH6d5BZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g5nimLg5HaKtM/8Am0rNv0FQx3DnWPq4eojW17ZkqPnv/Cm9ypaffr4iuM08U1Mk1
	 8m/aPnpItDicBIuuM5toP6q1YeAWBLGZAwDhC30dS2138j9AwIHvl5mxfdDdlVPI49
	 vxtPe8GXX26LmG94z/n/W1kmK89DNGEw3Jrk3ZAwFtnaCoirpp5sqWiSEEsIHs0Pv1
	 bU2wm3YlNyG6vJGaw37gbSAJS2Q9fwZY+96RONPYVhBdF0GvmnDst7nUgytxNNgTWe
	 0qT2u3eTlT73wmwgwac4J2MDDpoSxILCfkHZtnWwV+6xNuS5099YSpjtKC9NbxSuxy
	 kt2YIxSsVMc8g==
Message-ID: <sashiko-outbox-276546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/6] media: imx8-isi: Exclude RAW10/12/14 output
 formats on i.MX95
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guoniu Zhou" <guoniu.zhou@oss.nxp.com>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261218-isi_imx952_v6-v7-2-f745c3c4864d@oss.nxp.com>
References: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
 <20261218-isi_imx952_v6-v7-2-f745c3c4864d@oss.nxp.com>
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
Date: Fri, 18 Dec 2026 02:05:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: imx8-isi: subdevs still expose RAW10/12/14 mbus codes
  on i.MX95
- [Low] media: imx8-isi: missing Fixes trailer for i.MX95 RAW format fix
--

commit 43b9f0f7c7bc8d34bc865e3e081c196bdcc135ca
Author: Guoniu Zhou <guoniu.zhou@oss.nxp.com>

> media: imx8-isi: Exclude RAW10/12/14 output formats on i.MX95
>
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

[Severity: Low]
This looks like a bug fix for i.MX95 support.  Should this include:

  Fixes: 77458ad25ec0 ("media: nxp: imx8-isi: Add ISI support for i.MX95")

[ ... ]

> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drive=
rs/media/platform/nxp/imx8-isi/imx8-isi-video.c
> index ca8fe8782af82..f92d2d0c4c2ba 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> @@ -458,14 +458,35 @@ static const struct mxc_isi_format_info mxc_isi_for=
mats[] =3D {
>  	}
>  };
> =20
> +/*
> + * On i.MX95, the Pixel Link provides MSB-aligned RAW data, so neither t=
he
> + * RAW16 passthrough nor the native RAW10/12/14 output formats can produ=
ce
> + * correct V4L2-compatible LSB-aligned output. Exclude these formats.
> + */
> +static bool
> +mxc_isi_format_supported(const struct mxc_isi_pipe *pipe,
> +			 const struct mxc_isi_format_info *fmt)
> +{
> +	if (pipe->isi->pdata->model =3D=3D MXC_ISI_IMX95 &&
> +	    isi_out_raw_default_msb(fmt->isi_out_format))
> +		return false;
> +
> +	return true;
> +}

[Severity: Medium]
Should the crossbar and pipe subdevices also filter out RAW10/12/14 media
bus codes on i.MX95?

mxc_isi_format_supported() excludes all RAW10/12/14 capture pixel formats on
MXC_ISI_IMX95, but mxc_isi_crossbar_enum_mbus_code(),
mxc_isi_pipe_enum_mbus_code(), and mxc_isi_bus_format_by_code() still
advertise and accept those media bus codes without platform filtering.

Because the crossbar and pipe pads are immutably linked to the capture video
device, VIDIOC_ENUM_FMT with those mbus_code values returns -EINVAL and any
pipeline configured with them fails at VIDIOC_STREAMON in
mxc_isi_video_validate_format().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-isi_imx952=
_v6-v7-0-f745c3c4864d@oss.nxp.com?part=3D2
