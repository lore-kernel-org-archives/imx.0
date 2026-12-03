Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293822;
	b=s7Lxnqzn1rwxYqI/F5s2iHDt5n+YNc+FTivsxfMWEXYK4Xho2LN6xZFt22srEwa3EnPW
	 7dwiC87mfklHzHjVPEHjKLag+MCvPHJvmGdTfY2yzrUqGmhNJHVkyx9CVjzxj0vviEO/W
	 e0PNufIjp4NelptLagY7SnBq+19Y+y6EgV2Ien1NGQgEF+1ZrM4aBKAPzRD00XbBt+jry
	 mjh/RGObBwBeBX0SfvdPO2zoy5qMt0HB9bWiuI0qekdo6QhFpKrrHIQAYwH1/51RGZ+mN
	 byJRikYsRxmuQGQoDltzrlq+tjSXY7UJ+WxZ4LvhEIHf1ZKuHX6xgWqQPonkeTcQNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293822;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LsI+FxS5bpJ+KBEwSNhaCkPp5cnA8i3HFxihKyNCA8M=;
	b=XaLOlyw4DtFBAjshwF8gQ4ApfoRnSMVa++kuXe6xtvywggOBRUfM+Az1wdr868c2eZ8h
	 RxUrJvlaJgAIuEXofHF7HPeHiEPJi3XtNg5YeF9JBcgwqMps5OZJ9nljNpHuON9msDnqq
	 olaotpdSdEz3lZV0OA5hQlPeBi3Dy6Fwx1nmZfSviWDHUzPrr1ET8nmiHXHQFXPXR1S3r
	 xM4p0vEDFF0SFlDU+Si7espLdXXXjn7sMRSEEW31CRwVBAXqHSAEL7uagQmbxT6WPwAyT
	 FbH0e6XVQ9QxmLA/QvduE2na0Zy23xClJn7Zt6NV4EZ3b7cxLaJ4hRRebOIf9AREFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=RGg2JWHW;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA13606A32D
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 10:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA13606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=RGg2JWHW
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9BAB4BC;
	Thu,  3 Dec 2026 11:27:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796293660;
	bh=WjUdpM2NZXAkTJiDxWOBSqyoz4VIgRvyLNZ48a2cJ+k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RGg2JWHWmGWIPFHIHEEwZgc25gvdNrJOoJlG1DIXzU5B0IaTg1tnfGUV0sSdVLBgH
	 v90tlH/FIVEWKPescqu4YGV+w+m0v2hMnnE6ZT2EFpwO9kh3jlhPpsbTdP27T0b0Bn
	 g4ptVuMZK5m37a4u/WeHNpKfDJed0ybjUTmvYuiU=
Date: Thu, 3 Dec 2026 19:30:15 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Martin Kepplinger-Novakovic <martink@posteo.de>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Purism Kernel Team <kernel@puri.sm>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, guoniu.zhou@oss.nxp.com,
	Frank Li <Frank.Li@nxp.com>, imx@lists.linux.dev,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Alice Yuan <alice.yuan@nxp.com>
Subject: Re: [PATCH] media: imx-mipi-csis: add support for
 MEDIA_BUS_FMT_YUYV8_1X16
Message-ID: <20261203103015.GA325850@killaraus.ideasonboard.com>
References: <20261009-csis_sam-v1-1-81f2b0fb76ef@oss.nxp.com>
 <179443170878.3989516.10436477074407728108.b4-ty@b4>
 <20261111213721.GA449775@killaraus.ideasonboard.com>
 <avTkTKerXE1RoLuO@SMW015318>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <avTkTKerXE1RoLuO@SMW015318>

Hi Frank,

On Wed, Nov 11, 2026 at 03:55:24PM -0600, Frank Li wrote:
> On Wed, Nov 11, 2026 at 11:37:21PM +0200, Laurent Pinchart wrote:
> > On Wed, Nov 11, 2026 at 04:15:09PM -0500, Frank.Li@oss.nxp.com wrote:
> > > From: Frank Li <Frank.Li@nxp.com>
> > >
> > > On Fri, 09 Oct 2026 18:58:41 +0800, guoniu.zhou@oss.nxp.com wrote:
> > > > Add MEDIA_BUS_FMT_YUYV8_1X16 to the list of supported bus formats.
> > > >
> > > > The format uses the same CSI-2 YUV422 8-bit data type and 16-bit
> > > > parallel bus width as MEDIA_BUS_FMT_UYVY8_1X16, but with a different
> > > > component ordering. Supporting YUYV allows sensors and bridge devices
> > > > that output YUYV formatted YUV422 data to be used with the i.MX MIPI
> > > > CSIS driver without requiring format conversion.
> > > >
> > > > [...]
> > >
> > > Applied, thanks!
> > >
> > > [1/1] media: imx-mipi-csis: add support for MEDIA_BUS_FMT_YUYV8_1X16
> > >       commit: 3fccdc8f246af658716b8b64393253b28838f355
> >
> > I have applied this to my tree already. Please don't handle
> > imx-mipi-csis yourself.
> 
> It is okay, but
> 
> I have not seen you sent out "applied" email and at patchwork, have not
> marked delegate under your names
> https://patchwork.linuxtv.org/project/linux-media/patch/20261009-csis_sam-v1-1-81f2b0fb76ef@oss.nxp.com/
> 
> If you plan take care it, can you mark it patchwork or send out applied
> email to avoid confuse?

I'll send better notifications going forward. Sorry about that.

-- 
Regards,

Laurent Pinchart
