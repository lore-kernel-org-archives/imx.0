Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957316;
	b=gFCVABQYEw8vFBn5/FuV/fLLyhet7ddUMDz/Wl4BLYDRc9lCKT/IYWfMUFHLaYQt65Qp
	 PPnnusSgy8oyr/7k+NgSuNKklJGyKxo3eU9MDNc2wyfTgbhujxPea4QAdA6Bt33Mz5/BH
	 hpWmMF8yRw50b0EzAl3UZssMF9I+FxLlL3Do2vDwlQdRi9uyY7fzdlYCrCaA87xe/FhDh
	 AAl91pR9Q8nQHDz/U7jg1TlVCQUkrzGpvZ1K+KJcisqDj9flpcPKTF22NQeoK3vtDLpCK
	 is2SlPynPW5eoTcDuwh0JQYHaT31VszSI2EKw7XVUTEM2MOeXXs2G8dyu2lTJeeWoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pBCaS6GjAc9tdKbMhkRzOJBmf3atGF58IX14uMZDdA8=;
	b=jvOkmX9XKZIvcBarT0ra7s5Hny4dHXZymu/UQHDmUxFgNX0V6NaBYb4gobPX9hfHiaCx
	 1l9VxTMC/JP4AEmxexTxx2Ak16JHiwr18qnRd999SfZmxAxP7NdTD65tZJlnk/Q61e55D
	 L5rfuWd7NeBNZ/6YtL8lI5pt/Hzye5//VznSi6jWZAgnou/mrq+L82KgiKh/+HXb+lCzC
	 FHTO4V1gT1ktlhR9lAVDUnNG/4Ft3Hi6969v+ap90LIB4CVBkajh0DLIiNbUgKpvTqnCJ
	 rfigt/AgvUvX8YIFhJ+XknxP6LcAGICNbbJaddtZdhGED9g1DoRHi0N+fhAF0zfqOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UieocT8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E296606A689
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 16:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UieocT8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AA051F000D9;
	Tue, 22 Dec 2026 16:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957316;
	bh=pBCaS6GjAc9tdKbMhkRzOJBmf3atGF58IX14uMZDdA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UieocT8BAclk6L1RBjk8X9UkHL201COxq6oTIHHvzTgYY//nrpeVTES0Z7w4ZWcAV
	 46W5uqYES97C+sV5ivW/PWV3imqNh7w44nV+EO/+Hqa7We+FlsRCd5FgosWQZfH6eN
	 Lgby2cVnQLgg6tSZaoIjL2f/WfbvO0TxKu1Ymqw3SXv86jRMUflapBXcy44hbPcdfV
	 dKwfkOYwB8C20nddaERqMcSowrrv4z9rBYslbjayRCzsyEMroztxxtNiDAdrV6joxc
	 EAPgpyCPUlzaUfl2C9hun4JPwsvx7nmCDLuXPFi8IsUmBtihdws+9By/h/GSt5EO2m
	 x41Ycq7vHlnPA==
Message-ID: <sashiko-outbox-284618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] media: nxp: imx8-isi: m2m: remove the start delay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matthias Fend" <matthias.fend@emfend.at>
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-imx8-isi-m2m-start-delay-v1-1-3ef9785e9273@emfend.at>
References: <20261222-imx8-isi-m2m-start-delay-v1-1-3ef9785e9273@emfend.at>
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
Date: Tue, 22 Dec 2026 16:35:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: imx8-isi: back-to-back READ_MEM toggle in
  mxc_isi_channel_m2m_start()
--

commit c7767b4ad3536213349e339c3fd004148094792a
Author: Matthias Fend <matthias.fend@emfend.at>

media: nxp: imx8-isi: m2m: remove the start delay

This commit removes the 300 us sleep between clearing and setting
CHNL_MEM_RD_CTRL_READ_MEM in mxc_isi_channel_m2m_start().

> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/=
media/platform/nxp/imx8-isi/imx8-isi-hw.c
> index 6aa760ce36053..498c6e4783897 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> @@ -86,8 +86,6 @@ void mxc_isi_channel_m2m_start(struct mxc_isi_pipe *pip=
e)
>  	val &=3D ~CHNL_MEM_RD_CTRL_READ_MEM;
>  	mxc_isi_write(pipe, CHNL_MEM_RD_CTRL, val);
> =20
> -	fsleep(300);
> -
>  	val |=3D CHNL_MEM_RD_CTRL_READ_MEM;
>  	mxc_isi_write(pipe, CHNL_MEM_RD_CTRL, val);
>  }

[Severity: Medium]
Could the back-to-back writes to CHNL_MEM_RD_CTRL drop the 1-to-0-to-1
transition on CHNL_MEM_RD_CTRL_READ_MEM on untested SoCs?

On consecutive frames for the same context, mxc_isi_m2m_device_run() skips
mxc_isi_channel_set_input_format() and leaves CHNL_MEM_RD_CTRL_READ_MEM set.
Without fsleep(300), clearing and setting it are back-to-back posted writel=
()
calls right after mxc_isi_channel_enable(), with no readback.

The ISI spans separate APB and AXI clock domains and this path is shared by
all eight i.MX8 and i.MX9 variants in mxc_isi_of_match.  If another SoC
revision misses the toggle or needs settling time after CHNL_CTRL_CHNL_EN,
the memory-read DMA will not start and the V4L2 M2M job will stall.

Clearing CHNL_MEM_RD_CTRL_READ_MEM earlier, such as in
mxc_isi_m2m_frame_write_done() or alongside mxc_isi_channel_disable() in
mxc_isi_m2m_device_run(), would separate the clear from the set without
sleeping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-imx8-isi-m=
2m-start-delay-v1-1-3ef9785e9273@emfend.at?part=3D1
