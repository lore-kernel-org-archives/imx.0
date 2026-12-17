Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525648;
	b=4iRWPJbq3D5er/np2YIHQ5dOd1ZLEJc7M1EPaHlXaZPlvBvkTY5A+dSk65ReZsWvcRfy
	 ExiY/zPtZhHird/mGo2ftmlgsC0euJxpdFNuw5Ph8PnfZrO9MP/rFBXCthq0EuwK1HP9E
	 vZBO82gprVgWqUz/1G5K6NaIwmxCumDYbGpPBXbAXsyTScgrffSM0gpmVxKQpm276KHxU
	 uSEJYbkozcBB83+rqTD6k1Snc3O2vEHtdSXhHw0UgCEZ9hCRRywRqqOFR8gxuWuMrfkab
	 Skxi/X+t0hhtqCJTn/Kyn3FmgbRwIoBYcCZ59ZO0FYcLz4CUD2lZ4h6jbwFRIynk/ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iYZ7rSAFIW7wvWhUZLY11O8u5xlMkcj2xQBEDIADUmg=;
	b=yhUbpzawJl1o+tujsC/39voqEpIKiBOcDlTDYaR3QPGMLAbEC2tyF6xV4L1hOpeMMZE+
	 CLR/Rb01V8Ah/uH+N/iQtGkq2mugbKBPYIPj/J+SUeBwRpihfIRTeC6Td0tCizjhW0pTt
	 ZeT4vqfFlVScDLKLdb/KDvtg9UYd5DjIttw+5I4xcoYyZuBTvNkG4HKnVq4uY2niiaZ+9
	 dGSZvQEe7PkAMIVTetexImAjZ1Jx4czTnKmJZGK+5TFCELVH93HdqHobEfHn2pEZ30RSy
	 m/pjVN7hlOKsjbf0ztGrn/pwtV1myva/Kf2xwfGZa3raMiej5fZFT+lmJCAiKm6jWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmYTSv+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA92606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 16:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmYTSv+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52EE61F000DA;
	Thu, 17 Dec 2026 16:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525648;
	bh=iYZ7rSAFIW7wvWhUZLY11O8u5xlMkcj2xQBEDIADUmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DmYTSv+abaowo3B+T2naXY1aWyaJiqEYPgMMfYGqHIc+nXBLNfKBL/9w2FwszeeWs
	 OT8kmOn6sVxryiXjkFN/y3/GPJrh6XPVVqj7kKN6ECtmSbxaMzyCm4nEtdyJNo/LD5
	 JsyHMzrwposOGeuK7G3WuMU2WzYWV5uhcEHK41IODN+ZMwKELZ/ZriRchF6Mo6SgIw
	 SKTRgOUSraEu73cjkpFfAChErHGLLn+93peeHeQKZqJ9QwNkg0f7qxAAykeVhpaaun
	 /T8Vldz88W1ucitp+Fe9XBDcbfh0ZSd/maFpjit1PA9ER3x6reRXSBal6FhKCMv/ME
	 4xbEXcIMpaqQQ==
Message-ID: <sashiko-outbox-275677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] thermal/drivers/imx91: Return -EAGAIN when
 disabled in imx91_tmu_get_temp()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, imx@lists.linux.dev
Cc: Frank.Li@kernel.org
In-Reply-To: <20261217162622.3203486-6-lee@kernel.org>
References: <20261217162622.3203486-1-lee@kernel.org>
 <20261217162622.3203486-6-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 16:40:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] thermal: async pm_runtime_get() in imx91_tmu_change_mode()
  leaves clock gated
--

commit 804b2f4bb914dc981c3063d12b3658f46cd5d8e2
Author: Lee Jones <lee@kernel.org>

thermal/drivers/imx91: Return -EAGAIN when disabled in imx91_tmu_get_temp()

This commit tracks the thermal zone mode in struct imx91_tmu and returns
-EAGAIN from imx91_tmu_get_temp() when the zone is not enabled, to avoid
reading IMX91_TMU_DATA0 while tmu->clk is gated.

> diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_ther=
mal.c
> index 6d0aba992244b..fb8ba410a2ceb 100644
> --- a/drivers/thermal/imx91_thermal.c
> +++ b/drivers/thermal/imx91_thermal.c

[ ... ]

> @@ -222,6 +226,8 @@ static int imx91_tmu_change_mode(struct thermal_zone_=
device *tz, enum thermal_de
>  		pm_runtime_put(tmu->dev);
>  	}
> =20
> +	tmu->mode =3D mode;
> +
>  	return 0;
>  }

[Severity: High]
Can imx91_tmu_get_temp() still read IMX91_TMU_DATA0 while tmu->clk is gated
right after the zone is re-enabled?

On the THERMAL_DEVICE_ENABLED path, imx91_tmu_change_mode() calls
asynchronous pm_runtime_get(tmu->dev), which queues resume on pm_wq and
returns 0 while the device is still suspended.  It then writes the TMU
registers and sets tmu->mode =3D THERMAL_DEVICE_ENABLED.

Right after imx91_tmu_change_mode() returns, thermal_zone_device_set_mode()
calls __thermal_zone_device_update() -> imx91_tmu_get_temp().  With
tmu->mode already enabled, it reads IMX91_TMU_DATA0 before resume re-enables
tmu->clk, risking an imprecise external abort or stale data.

If that queued resume fails on pm_wq, tmu->mode also stays
THERMAL_DEVICE_ENABLED while the clock remains gated.

Using synchronous pm_runtime_resume_and_get(tmu->dev) in
imx91_tmu_change_mode() would ensure tmu->clk and IMX91_TMU_CTRL1_EN are
enabled before any register access or updating tmu->mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162622.3203=
486-1-lee@kernel.org?part=3D5
