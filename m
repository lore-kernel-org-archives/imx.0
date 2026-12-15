Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313277;
	b=vVu5lan2RlOjbBeyYcATn2M+iwlJhV2rwn1fT4yboQIAK5MLpAZPZeaI3f7pavJsxrre
	 rwTBihT7MsPLSmCVPBNY+EpwejJ92UZEEnar2rGVSc8bEhPwkp1rS3IwY7mjNSd8/wOp6
	 Jce68K84GCgsl05LSgfKzPsryXEMpyZL13iiqJtVgfBBvV/VugQDymYCVPt7FLE2cq41U
	 fZEBZxgsvRW/GVPWSr5emdLh4IRudhM7I3gX5p0O0MyaP9Pow9/wYVBWtuJiq7w7EeWRi
	 5lPNWvRyVlR2yE+H7CKOC4A3xkhfcTIjzaAbsLzTHBUGiv0LJqtxPeZUGg4Nm+/M/7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313277;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UuYj+pg/Xx/3eez6GP8gOdO0iA7r8XYuisuJB13Alog=;
	b=sUknKGfGSltNGtLvuiUWse1L2m+8xWaQ/Fmf7VdUaS96U65cbFil+5jfMFovNrsxbwKE
	 FLqihHIiLvE1l5HgGacpc2WijbBL5rDxxPxwuNSqc3uWVyGefpQ2I6sBnDvO0rgOm+PXJ
	 OkUnPqrpQFKTVtasgGLx/k7kx/TRxsEk4MkxfG030wGTgiB1ER6yiWjIwfbYZy8AJB2HE
	 7jSCXIm5h2tAwxr7kt48vfbJ0UKMOR99yT0UGanVCkVjcLQn+OYnlF91Vbgnd+A14kNcG
	 T+H2NOghbWAmRye/HxiH0B2XK7Sp33D5ueuv0rhxGI7vwqCIDEY7hXH4rSxSxyRsxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jk2f87Ra;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABE5606A31D
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 05:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ABE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jk2f87Ra
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=UuYj+pg/Xx/3eez6GP8gOdO0iA7r8XYuisuJB13Alog=;
	b=Jk2f87RaVhaB8ju73iCI3TQoy1x2jxbC84TQwUy3ZtzrV2gFskhcs1PZHLGsAT
	wmmlOYRfIGVKzF271RaeCb6BfLsL/YdCbhMBMUI1TuyyNCZTAUkaAYwh7kLV+B1W
	8u5eXFRiSVLAwSkww7cwMpA+V6GGDbuHDLYLP5ODOfBto=
From: Yi Lu <cod2643377464@163.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>, linux-pwm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: mxs: Disable clock on invalid period divider
Date: Tue, 15 Dec 2026 13:40:43 +0800
Message-ID: <179731324374.38952.15765602670003012028@163.com>
In-Reply-To: <ayA7q2U2QdtEeEBR@SMW015318>
References:
 <20261213074652.408-1-cod2643377464@163.com> <ayA7q2U2QdtEeEBR@SMW015318>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PCgvCgCn74Xb0iBrrGuxKg--.25916S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar4UGFy8KF4Utr48Kr47XFb_yoW8Ww1kpr
	WDJr4FyFWUXry0ganrtrW8Gr1FgrW2qFyYkrn5Ga4Fqan8CryIgrZ5Gas7Xa92vrWkC3Wf
	Xr1xtF97Jw48urUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ua9aPUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8x3OvGsg0t10GwAA33

On Mon, Dec 14, 2026 at 12:55:39PM -0600, Frank Li wrote:
> > @@ -78,8 +80,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
> >                 if (c < PERIOD_PERIOD_MAX)
> >                         break;
> >                 div++;
> > -               if (div >= PERIOD_CDIV_MAX)
> > +               if (div >= PERIOD_CDIV_MAX) {
> > +                       if (clk_enabled)
> > +                               clk_disable_unprepare(mxs->clk);
>
> suppose check stat->enabled should be enough
>
> if (!state->enabled)
> 	clk_disable_unprepare(mxs->clk);

Hi Frank,

Thanks for the review! You are right that the extra clk_enabled variable
is unnecessary, though the condition here needs to check the current
channel state (!pwm_is_enabled(pwm)) rather than the requested target
state (!state->enabled), matching the clk_prepare_enable() guard at the
entry of mxs_pwm_apply():

- If the PWM is currently disabled (!pwm_is_enabled(pwm)) and the caller
  requests enabling it (state->enabled == true) with an out-of-range
  period, mxs_pwm_apply() enabled mxs->clk at entry, so checking
  !state->enabled would skip clk_disable_unprepare() and still leak the
  clock enable reference (as __pwm_apply() does not update pwm->state on
  error).
- Conversely, if the PWM is currently enabled (pwm_is_enabled(pwm)) and
  the caller passes state->enabled == false with an out-of-range period,
  mxs_pwm_apply() did not enable mxs->clk at entry, so disabling it on
  !state->enabled while __pwm_apply() leaves pwm->state.enabled == true
  would cause a clock disable underflow on a subsequent valid disable.

Since pwm->state.enabled is not updated until .apply() succeeds, I will
drop clk_enabled and check !pwm_is_enabled(pwm) directly in v2.

Best regards,
Yi Lu

