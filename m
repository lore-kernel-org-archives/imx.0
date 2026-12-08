Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762140;
	b=aufK1OYpDrBWihzLNde0RMbrolYwBIpHCtP5ZXHSfg34ws8DULJStZwAuaOQIUHCk+g5
	 7l4F1HgmGKa69rd3V5u6gfQdbQEIuO0Ygtul615yk1LEAq7QUaV1DNGP4KAEpE+n5VsNJ
	 RNS8mPRlRla2/GYzezbg+wij2nh5xikPZIo4Kh3P8gu8ao2Gyub8X9T+WUMn20VoQyx0U
	 0yViWiYiLSk0HPoG7no85EyYYzJpyVIU+6W+BoO1db+l9bPomDG9vpqFxGxznvTLHYwJ/
	 xw1oesBrzDKegySZYbQHFt9aw8uI8KjGIGkOMVMKlnCYBe/7K/Sd5/MNXzlx/0YjQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762140;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=8wVa+NbaABhOEQt2e8Jh63o8KRd1A0MchYdnc6v6wHo=;
	b=ke+W11ai9XLz2R43vCxP0GdhWD1fE6uEMMjlNwBEsGM+DE8CaVYfG2KxRFcKuClCmASx
	 urqzKEsnJNumx+YGqzM5pRswItRvppiMeWbn2u0EGM0YHG2aeaGRm5KH1b33wrbAa+CuD
	 Xb+ym0THE3rjvhw/0KuipuU/ERFt7i5FL8DbkWz5lYrRHClg+txAz/vce8o3XS6dkhnAS
	 m3/bBOhZmfImVIUeh/gK5sZeH+SjOpbsGMysro0aHGEGns8qSXEuQiSeep6hp5dsQey4P
	 cHNvaP/X65jR2UkoC841u2XrNrEyaoaKZOWhtD5WoLyrKwg7XjBMGAzB6VNGHVdv6tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=cSYszwpy;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEB2606A334
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 20:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEB2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=cSYszwpy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8wVa+NbaABhOEQt2e8Jh63o8KRd1A0MchYdnc6v6wHo=;
	b=cSYszwpyvVs8jexQ/ATe741sXHz5PtBISqwnxXQc+jQjaperlN4TsEhxOGZiF4lDV6jnJf
	eL2uuuzclJVfIqLR/pAxOhbpDc7FGVXV/smtfgtWxrXprbnLsIfkEr1uKSAF3nXnYBIzFK
	6im1w2pCUDoApME1wifZj+xBAv539N8=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 6ed2970c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:15 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:10 +0100
Subject: [PATCH v2 06/11] m68k: mcf54415: align device name with clock name
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-6-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Align device name with clock name.

To get the clk from the driver probe, device and clock name shall be
aligned.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/m68k/coldfire/device.c b/arch/m68k/coldfire/device.c
index f0963d53976c..80ecb5de62dd 100644
--- a/arch/m68k/coldfire/device.c
+++ b/arch/m68k/coldfire/device.c
@@ -542,7 +542,7 @@ static struct resource mcf_edma_resources[] = {
 static u64 mcf_edma_dmamask = DMA_BIT_MASK(32);
 
 static struct platform_device mcf_edma = {
-	.name			= "mcf-edma",
+	.name			= "mcfedma",
 	.id			= 0,
 	.num_resources		= ARRAY_SIZE(mcf_edma_resources),
 	.resource		= mcf_edma_resources,

-- 
2.56.1

