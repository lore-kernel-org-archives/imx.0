Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164843;
	b=gx8d7AIATM1CYof7U+pwvL6lepMu78qGMxe1z8fnp5JbB8l/QnoJTZw1pzST7dHEmNxS
	 b5NxJ1TxV13/1LcCPi1Jhf2YBgEqdgVb+OC9cpJrzoaDxMvCfnuPvBXc9LULyDLTgR2te
	 3sZa2dxBJT252c5nlhMO1zASLkwEEwfdMgcXXuU2L+n1tMgRxwyz/ik4bZqqc9uPCRVHO
	 g+O1LbpEo8klhqScrWP1KDRvV99M30//SZoKkVi7dt0OXGrLWm2TGg0gpoxmukkOHY8Sz
	 M1/1zAQacSE9OAFn3bCL9F4TmhvZam6QklWd8gcNQ8Ey5t+MFiGUYUOW+RkCZQj6JQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164843;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=WU01uizcJJozLbYXYneDnER6YkydkgC7TH18sd7ATGE=;
	b=JAxRzgvTR0f79h3fqFeqMnOt6SIZp7uOll7lq1f41vd1vxkj1a/6INnoOtNC2zExBeDm
	 C6hPqVpUQPVA5P1SUO2edkZ0DnRhYCTWq/+7XosuQYFwij9vZdM0jzI61Yuzw2r0v2RiB
	 lSqRNgRLDJXRh8qHncvxGiAVY9qr+hhx0oHnWCJqihfHQtjWaoJjBdIFDYmS0ckCDhSgo
	 ndImWkSmSH2mFwbzTsDir1P1THw6ibNmcTg8tD34HCdsCz49Ji4FFQABW0GJyrEdWAwYe
	 xjs6P9LJIocB3zyjdlPyiYDe6I7+DX66wSpD5OzYYavCKe9oihx0D5guUFOJxcU+brQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=r+j+kveh;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1C0606A333
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 22:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1C0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=r+j+kveh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164815;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WU01uizcJJozLbYXYneDnER6YkydkgC7TH18sd7ATGE=;
	b=r+j+kvehr6k1JyZp5Jk1MDjSnraIZVGC4WbKwGVuDYAMLgXADxyZcwPnIkvATqd+TvYkP1
	AY9+sI0H//fimduYE4f6Ww92zn2iQ9xVHm0roakQbK6+rFj2F96drQQGqqwOKq5RYbLmYP
	kq/zh9wYmkR8/9T5xDpqFmQaV4ICV7A=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 92e9b8b2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:15 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:12 +0100
Subject: [PATCH 01/10] m68k: add DMA global pool config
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-1-99748ff19937@kernel-space.org>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Angelo Dureghello <angelo@kernel-space.org>
X-Mailer: b4 0.15.2

Add DMA global pool config options.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/Kconfig.cpu | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/m68k/Kconfig.cpu b/arch/m68k/Kconfig.cpu
index 5a58cc13229e..ac09375cadc2 100644
--- a/arch/m68k/Kconfig.cpu
+++ b/arch/m68k/Kconfig.cpu
@@ -33,6 +33,7 @@ config COLDFIRE
 	select GPIOLIB_LEGACY if SPI_COLDFIRE_QSPI
 	select HAVE_LEGACY_CLK
 	select HAVE_PAGE_SIZE_8KB if !MMU
+	select DMA_GLOBAL_POOL if MMU
 
 config SUN3
 	bool "Sun3 machine support"
@@ -304,6 +305,7 @@ config M5441x
 	select COLDFIRE_PIT_TIMER
 	select MMU_COLDFIRE if MMU
 	select HAVE_CACHE_CB
+	select DMA_COHERENT if MMU
 	help
 	  Freescale Coldfire 54410/54415/54416/54417/54418 processor support.
 
@@ -330,6 +332,18 @@ config COLDFIRE_SLTIMERS
 	bool
 	select LEGACY_TIMER_TICK
 
+config DMA_COHERENT
+        bool
+
+config DMA_GLOBAL_POOL_SIZE
+	hex "Global coherent DMA pool size"
+	depends on DMA_GLOBAL_POOL && COLDFIRE
+	default 0x1000000
+	help
+	  Size of the non-cacheable coherent DMA pool carved out from the
+	  top of SDRAM (must be a multiple of 16 MB to match ColdFire ACR
+	  granularity).
+
 endif # COLDFIRE
 
 comment "Processor Specific Options"

-- 
2.56.1

