Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559565;
	b=fiPsFpc/9ODgaM+/ffFWf4CfrcNGXdfRVqkGdpybq4gcTN7pugyyls/dfotQLFwJ0sFz
	 jqtCYpi/pyhPPcj9rLqKaSelPPjdJQzpTwdOSwfEYRmJoTcgKBNJTsiDiNHCJyYWx3GI9
	 T2iIHNLetwkhMxIcwGAXwyeh91euIk97xEb08s4XVeiEuRY3/ZHuWatzsPQ1MnwDoNa4C
	 pr45MP5a7gF94ICqsjLb/VMFyz+7lc95MFPkEHOX8up+UEOL/1rdYT23LFUwvUnDaLJ3I
	 Igc6bVnkB4vlW6H/cz361xl613SWquacAmiqF8hsOrDNcFQlvGUwzIiUDFtf8a0qfVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ew7+buDHTaO1lh3YpuaBJ4JEmk+7f2zNRtHdAUjcmqk=;
	b=sxKtFA8nfwSZezJeTdQxuVQY9gLu/czT1r33GbK3dE2DR29yRAP9R0DFsQFNxeSe6xBD
	 JW1lIid/g7wO7zY5EtJbR+BEm4/I1tE6/gQPgH0SDydJ6qaYNHk1hGOkVZB/DLVKU3ZqF
	 DcZf5OqGxhdRHA7vT7/oEX2XnR9tg90bPnpCwXrs/FDYBoxdo90ZpO6/wWcYsxxUcdqJH
	 VOGLc0ch39zRF+roHkhGOsvohpVt7P+ANc7T0cIe1ki+4bPxy0eQqYr6FO4BpVRsZNvBB
	 hl5Fxdd6Pz2nO6gyj1RMvoJDbunbDp4dbkUol9bGQ77qk9lDtIYoQqJY/MMyaJt6Gxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDcFoUic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B5B606A695;
	Fri, 18 Dec 2026 02:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDcFoUic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08DF1F000D9;
	Fri, 18 Dec 2026 02:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559565;
	bh=ew7+buDHTaO1lh3YpuaBJ4JEmk+7f2zNRtHdAUjcmqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bDcFoUicfY8jb+ndKUY+ak1inf2xAH/KF/yNK/uA3/yxL691Mthkvkoo6vwtS3wwS
	 HftOnGhQUDS5TLa+uLfrkO5i6iZavjRvTFKgjHMv6J9xGpkUs6eAUc+hy331i76NNr
	 ChEmE2eozVpdOQV81DFQwK3lnyEahxsHKUK98fki4c8/vps639QyW9eazOBp0KXqkQ
	 yj/1mfL+8qqLm+0wzpdP1ZxvceoTmESM24b9JBJcgkfgybcfoHb7qHPvI8ukzSJ70U
	 hwdXbDBrM/9ZFIcFLWASMTkSMW3jAsKgAm3fKPvAM42k37zo6NFvG1OzOTzfxQxpex
	 MrLORs0LuTqxw==
Message-ID: <sashiko-outbox-276547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/6] media: imx8-isi: Enable RAW10/12/14 output LSB
 alignment on i.MX952
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guoniu Zhou" <guoniu.zhou@oss.nxp.com>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261218-isi_imx952_v6-v7-6-f745c3c4864d@oss.nxp.com>
References: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
 <20261218-isi_imx952_v6-v7-6-f745c3c4864d@oss.nxp.com>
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
Date: Fri, 18 Dec 2026 02:06:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: imx8-isi: undisclosed CHNL_CTRL_RAW_IN_MSB_ALIGN change
  for i.MX952
--

commit 6e2079c67dc992497982acef67735dcda12d3a00
Author: Guoniu Zhou <guoniu.zhou@oss.nxp.com>

media: imx8-isi: Enable RAW10/12/14 output LSB alignment on i.MX952

This commit enables CHNL_CTRL_RAW_OUT_LSB_ALIGN and bypasses the RAW16
fallback on i.MX952 so the ISI outputs V4L2-compatible LSB-aligned
RAW10/12/14 formats.

> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/=
media/platform/nxp/imx8-isi/imx8-isi-hw.c
> index ddaf9b452663d..eee59e36e6ca9 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c

[ ... ]

> @@ -362,8 +367,18 @@ static void mxc_isi_channel_set_control(struct mxc_i=
si_pipe *pipe,
>  	 * that unconditionally aligns data to the MSB. Configure the ISI to
>  	 * select MSB-aligned data.
>  	 */
> -	if (pipe->isi->pdata->model =3D=3D MXC_ISI_IMX95)
> +	if (pipe->isi->pdata->model =3D=3D MXC_ISI_IMX95 ||
> +	    pipe->isi->pdata->model =3D=3D MXC_ISI_IMX952) {
>  		val |=3D CHNL_CTRL_RAW_IN_MSB_ALIGN;
> +	}

[Severity: Low]
Should enabling CHNL_CTRL_RAW_IN_MSB_ALIGN for i.MX952 be moved to commit
"media: imx8-isi: Add i.MX952 ISI support", or at least mentioned in the
commit message?

The commit message only describes CHNL_CTRL_RAW_OUT_LSB_ALIGN for
RAW10/12/14 output alignment, whereas this change configures MSB-aligned
RAW input from the Pixel Formatter for all RAW formats.  Leaving it out of
the earlier i.MX952 enablement commit also leaves RAW input alignment
broken on i.MX952 at that intermediate commit during bisection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-isi_imx952=
_v6-v7-0-f745c3c4864d@oss.nxp.com?part=3D6
