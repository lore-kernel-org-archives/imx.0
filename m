Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070961;
	b=eXQCi3+LP39VaO1HpBov/LkQPsj8v7VJzK137FLSIX1o47WlfqtrEid6T23DtnJqZbCt
	 TWfLJ19WXVvvOeadlg7InvS8O22u4laQ6bRMGmbez7FzWMnj1qh79DN2RKrwjBdO5LqAL
	 v95J6ZMKHsj1YFVozm5NUvZQcoOT2Y2xaTjwum9ABA2XK9QobSeH5jZov09dv8m+fXdOn
	 UdxF+ofNxvJ6294R2koRAzb1OlpmZUCeFSCMhVDFRLaJndPvdZbouehAiFNeFLpHryUnX
	 TP54zuQJK42Pg1xhW4heBcNsidE5WtawmFevG1Pd0R0lOtno4Xi+xtNtTz8mu8UjM1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070961;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BAXKv6XViuBwr63ApfyeFS2CBHiTFGso25jjIZELzfc=;
	b=RtN9OiOhIG/Tof+ocys/CKh6xlh8U1am4JjP0xC+e2AnByCBUbjScL87ThgB9Vcok9tq
	 upe5qA0qMb5VQ9sz2nTVX/7zLJB6cQpSjTZhXbkXzP7yXZCEQaYDu07YfmzluC73Y150W
	 yPWwLXKuNZX3+SE9vY6i/rrNhqeNHvmbSxeB25NQJiG7BEm/hUGMk1NJl+PhaIx6+un+P
	 27mglYPPQ8ciYPQjAIOoF4eJ1p9/fAyqRxjCpVp5QvLgf4Qb57FFqQlNJGSQzMHBPKrId
	 6rGvT8/Q4ko/MfivTe3bS6NIVENxFRBxEnBlABN3BMBMa3W+pdQbbRqQiGAa8zknjfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=vl8ttblK;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F46606A32A;
	Mon, 30 Nov 2026 20:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F46606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=vl8ttblK
Received: from mail.andi.de1.cc ([178.238.236.174])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xY86R-000000044I3-2hoM;
	Mon, 30 Nov 2026 21:35:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=BAXKv6XViuBwr63ApfyeFS2CBHiTFGso25jjIZELzfc=; t=1796070959; x=1797280559; 
	b=vl8ttblKGQGJ7dyvx/mVpa9BKwaujSkYaQl0pjDmS/BWvqw2RXzlEZDAv+L2mZox2j6M2r3vLeO
	unjdoJI2zh2a5EevmmxKsO81M8zyPG8pd9nW7ocYku8M6w4ix+2DWyOQiuaESngEF+/BiA7kN/w06
	uLD3WalwqWaw+EgjQlEADMGyL0bVSI/OMnRpsAAn3Tuy6h2VrCfuJ7txSBEiAfUiSQnEImzmvxiIU
	ANghxFFqLaCkBBs7bykm1iv+SBj4FVT24koVighA9g87crgoDvQRBSggvpDDMfB4ojIeb7Z+x7HUE
	ObPzt/d30oZnrzm63Z/ixM6bsVwsjuhGM8aw==;
Date: Mon, 30 Nov 2026 21:35:53 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, lee@kernel.org
Subject: Re: [PATCH 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261130213553.344cb78c@kemnade.info>
In-Reply-To: <aw3aMx2A5I7o79m2@SMW015318>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
	<20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
	<sashiko-outbox-241908@kernel.org>
	<aw3aMx2A5I7o79m2@SMW015318>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 14:18:59 -0600
Frank Li <Frank.li@oss.nxp.com> wrote:

> On Mon, Nov 30, 2026 at 07:24:56PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 11 potential
> > issues to consider:
> > - [High] backlight: aw99703: wrong pointer in PTR_ERR() in
> >   aw99703_probe()
> > - [Medium] backlight: aw99703: extra zero typo in ovp_level_vals[] table
> > - [Medium] backlight: aw99703: unchecked aw99703_get_dt_data() in
> >   aw99703_probe()
> > - [Medium] backlight: aw99703: error code overwritten in runtime PM
> >   rollback paths
> > - [Medium] backlight: aw99703: ignored error returns in init, resume,
> >   and brightness
> > - [Medium] backlight: aw99703: I2C access while suspended in
> >   aw99703_set_brightness()
> > - [Medium] backlight: aw99703: PM state desync and unlocked resume in
> >   aw99703_set_brightness()
> > - [Medium] backlight: aw99703: leaked PM and vin regulator enable on
> >   active driver unbind
> > - [Medium] backlight: aw99703: SET_RUNTIME_PM_OPS() without pm_ptr()
> >   breaks !CONFIG_PM
> > - [Low] backlight: aw99703: recursive standby write in
> >   aw99703_set_brightness() on resume
> > - [Low] backlight: aw99703: positional i2c_device_id initializer and
> >   dead struct fields
> > --  
> 
> Please these issues
> 
I think I will just drop that RPM stuff, have just system suspend and
disable that fade out stuff for now. It can come later maybe with a sysfs
proper interface.

Regards,
Andreas
