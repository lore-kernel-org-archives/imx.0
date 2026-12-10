Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907822;
	b=NVBx6r4JkovDQZPO91DIQeOonN7DcUYom2YecLni89qdbJkscofkzI0tiS4lsQCEwH+H
	 co3Nf+Acb92cREiLNeCMMRet6vpP8+HrOxvD7Y39D9RLawT5cBeDt2CRtpR/7hnL3m/Ge
	 xw66iP0Yal5eIBh6/vYq4R6xfWdkJD3L4KDs7ro5TWJ8j45TOGF2dpgiyUs9hdtoQFLi8
	 0egUBJceLI+Sambw11KUKccgbXvt0hd/4WvZbKDv7XRZF1pSwEjyvMhfMPSxLwZTaNHsR
	 fOS9/xeiYW7Fuv5lnuvjrxM/7JLdadgqG4SmWGXBH2kOZIBMN+Jvput9cnenOWH+IyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907822;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2c5rSZ7Dzu4AiSBWHSxg8xk8hBZ/rO/zWElHuFX646o=;
	b=oxFNbFTEmDWiuK9fCPvKt4kPUVDu02QUUs6dDzOQ0WrkV33mSVb/xA9P1YwTwJeKDCnP
	 xJg/F/FMOp0H0hpzltLVWzz40iDly7yL2Qw28N9RJbytPz0hhEBQYxQdd+oY4T91c+YNE
	 U4ps0zfzGutuTYWuRrsVc3Bl3MpcOPIzijd/v8tWkzVCUUmxhQ3KjXNbw7GE2K2dCXD/n
	 lpv8AY5WiDd/TDqNVK/s3b/Ou2tuMtKqnyWLqN939HOPtMyJSYMsGZZNGxWeQAECem9D0
	 Wuxtfj61d/siKac8KFqS7fVudjLv2KYyPLAkPXZ9Njg6soIuBTUqQSwbV1S/pk9OxEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=EcITStwI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TUzX8CLr;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E073B606A327
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E073B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=EcITStwI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TUzX8CLr
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 715FF1D0029E
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 08:03:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 08:03:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796907819; x=1796994219; bh=2c5rSZ7Dzu
	4AiSBWHSxg8xk8hBZ/rO/zWElHuFX646o=; b=EcITStwIHyhaxvjMxC6imoL8ug
	ovRo8zVpcechCSkkaCAoPRR7tovpSFaluPLifShQRVgCjhOVG1pbJVmI5yF4k63g
	kDVoFr0c7cuk+FGZOmqVF+388l7vnRdRhqp43grM0I5WS22VkvtrA77SYWLJzv51
	vm6KUkz5fRRFhkpzbY9EnMuAZmFQZgWrE7lcVWiolqPhsp0tcF3bJxLyaZQkKKLg
	McaOYZyTt7G6/oGUbpFThCzS+BFGtkCicGKgU+hx0qwb0bX2HAIwfkwCnpXwBd7g
	+3OlNg1KgPL8c7FO5plJPv+xwNB6QkczPQzdarWG0LgtZV96VQWrFAtROZ2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796907819; x=1796994219; bh=2c5rSZ7Dzu4AiSBWHSxg8xk8hBZ/rO/zWEl
	HuFX646o=; b=TUzX8CLrlG7UpZ0ZMGITlt3MBh0xFi55zs3Zb5Lz+647lKSkX5n
	8r395LH3Y0Los/hm45tDnKB2k/GNYykzqvTCvhuFo5ZKUxGGhJBf24agMpTSBj8r
	yMwHR+AZGmy5OZz8cqS6NxkxTDxuWA7X07XoNbP40xzauPRSLEJ3q4m+M5f6qOXJ
	2gsECnkpgyZPqgxi2jt1cfBJAi8VFxI+tvKntmKpG4flM7+XJCHl5chleG6pJSRS
	yGFQ7XB/uQJewuL0sW7AfTYh8p6svrDZUM6ors+3QVWLgw5LVMs2V9LTSDHtB/7Y
	7kC0IepAqN7y6pHagOMQ7LMODvISrnH/ytg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796907819; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==; rt=PGlteEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:CDK62BXL5IYxYw1ijW6Ia9snQflZNnJIIgAOZe89apJCbqD
	dE4UEZmjRY7EievB8QWxPZtjY5YVxH7T+mJZLWmyg+/OmlDBt6jrBXHEqQSK5586
	A9n0Vik68kXVIxvaalHFl/I8tAgsKUynjxxjEOdJ5Jry3MuXmzWdNvHm7wTpHLO1
	/Sd5knGFyxE/Ryo71if2x2qWQVf9kN1SCeL08Tamcs+h3E5N2VmML+LP/HcgvgqT
	oLSO1n90wv/ZighuqLnbh5/zgtzkE+PPh3zPvPlU4GmDluZFu+kPqD1onllySzAv
	sFVsq4HeaoPRXdzooFXPYQLgZnGb5knVsys/OTQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ITDKAlndepXncaZWhltUW1BKLjI0+183/LPrQpFPOYM=:/DbuF062DCGshzxVJEKM5rDSDCdft4ez+5z8kDrAPXA=;
X-ME-Sender: <xms:K6Maa_suaCrt-sby5yFR67qP74Yvj_OY8wyxx7mW2s7wmaROSguTUQ>
    <xme:K6Maaw5KYr1CkgrQk5BR6OMMgqlfakp8OymfDWrhpFMafBC5hGsLkV3iTcWzBqLOJ
    2pW0JKBn_TQzhckBLGmIDepNEwRAA_7ygWVFUPZGkVjzGxjDyA>
X-ME-Received: <xmr:K6Maa4NfCC_f2tSYQl5BeieRla_unACXnu5W27veULfUokI2zH7lpZcAxizSIAzy8Qz4g4us9Tl9vakUuKb7NAfe>
X-ME-Proxy-Cause: dmFkZTGGKTulphlpNdl3HS4KqEdf4B2vchAf647TH8gck3kHBHvmQFzb8n30MdAllQoKBB
    Ija4hlizxCNUaeLId8+e9HzJtS09ZVoVN1cS60xE4LxsOE6BD9fW7pSUc9bCvJkrCp25XE
    ECU5BP6x3EvGkpmNXNzXko2ZNs9kultlY1QL9Vigv3WH+Y4WjL9dL7czmZpJ/hIc4vK75m
    0c/xy8ZMavjrOcEF9zQdI9N1iL0J6H3PaeHyNydyws9yYbhJM6rbGB+rwyt2k12jVBsSNX
    0hlCmeF+T/YRf37HwXAhcVb3li0LDi5QkOfV8kzFPYSxf1sydCe7I1BAB12QXQYmbYMikT
    q6yXjgpVgSo3DGCiHCTL15Ie7nBtJa10GOt3AbcdBJAEZESf0KiC6axyl/omzzxT21ZQGH
    YEFWMOw8qK+nIIdU4Q2pTE9rkFMnqqENDEUZirWO9y42BxmvHw8zop0q9rqJiQTBaqcFh/
    Vc4AKYkCe7bza5dmpb0N3Jd9XoYk3mvdEjInd7PVQRffV8mFmbg+78KrZrSNtbx3pUOiAM
    MfVcwN7KD9Tt1uxIrPcvPg7HxDuDSX3fgrWyxe84sPjCb88Yn2dBf4/2LuvgmpJ4SVxH04
    SdBt4agWQa9Rrr2fZ8ltjSfK4v14YObjXGXb3kK+GoCNoJqgpR+pXReHB/mg
X-ME-Proxy: <xmx:K6Maa8KzXEmwKDAdYu6L72XpEy33tSr6dkn4WQeasDG9RLGgIbqFPQ>
    <xmx:K6MaazxOiHC48lbcq075XhgibGAee6kmMCyzCsYT-EjYDw_zixQjfQ>
    <xmx:K6Maa84-bJ1tvuKvxC2Pzxg4hU3KBxMLtPPuJwZEXRb_YhzCpJUiBg>
    <xmx:K6Maaxa3LTgO6hUHuLxjttH8QP-deRSNgNqa9WY-rq3ewQ7ndNnmfw>
    <xmx:K6MaazpNXJKQB9l8cAbM7cAJNX0fFgRO2DBitiuhZ4XjXlKDgUvRABa2>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 08:03:38 -0500 (EST)
Date: Thu, 10 Dec 2026 14:03:36 +0100
From: Greg KH <greg@kroah.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: stable@vger.kernel.org, abelvesa@kernel.org, peng.fan@nxp.com,
	shengjiu.wang@nxp.com, mturquette@baylibre.com, sboyd@kernel.org,
	linux-clk@vger.kernel.org, imx@lists.linux.dev, sashal@kernel.org
Subject: Re: [PATCH v2 6.12.y 6.18.y] clk: imx: audiomix: Prevent a double
 free on reset device add failure
Message-ID: <2026121011-cover-gloater-6f45@gregkh>
References: <20261210125141.181653-1-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210125141.181653-1-liguangshuo@mail.sdu.edu.cn>

On Thu, Dec 10, 2026 at 08:51:40PM +0800, Guangshuo Li wrote:
> If auxiliary_device_add() fails, auxiliary_device_uninit() drops the
> device reference and the release callback frees the reset device. The
> scope cleanup also frees the same allocation on return.
> 
> Pass no_free_ptr(adev) to auxiliary_device_uninit() so only the release
> callback frees the device.
> 
> This is a stable-only fix. Mainline commit 9d97a2fe48ae ("clk: imx:
> imx8mp-audiomix: use devm_auxiliary_device_create() to simple code")
> replaced the registration and teardown code. The helper is unavailable
> in 6.12.y. Although 6.18.y has it, neither branch needs the full
> conversion to fix this error path.

No, use the real patch for 6.18.y, and add the helper for 6.12.y.
Please never do one-off patches for simple stuff like this.

thanks,

greg k-h
