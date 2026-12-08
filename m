Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762143;
	b=u8M1NinrMyrK6/33cwfFt34ZkVK8GBE/KozwO5caXuQh7flJqtrbXQCj1/suTca0LXCf
	 ROrReW2av/El+TiWN7XpIyygrMuBTaIS948RxiCn7DYwJCpz0/FMudhIGGhbifn4K/rgx
	 vwwMk/UIfigWGEaH4vit9ljlvzuqG7Wj22+dG4AkM34hDYJi13eYZYcN8lBOebykx/and
	 +chRTP4aCYzD4h2JUDSzrCD2VVCVSsHzgQS8FO+1A/40D32JowEoPf9Z01sdc81Kj2ri+
	 EvtH3btWSJxoeIsL675eDqkT69EEllwNeqUtTt03le3cLIFit5EPngwqHIqztvNR6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762143;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=alEcucYk97p/aVDCrGhs9GUpOIyfSVhODgIgF+/7GLI=;
	b=ZIgOVWKd+FxsSP4+VpovovuDqBgSmdeSoIV2qr8KrLazLj2EBKc7vwxKbKoSDVFIIi54
	 Tb4NjftpYfM2sHS7Gmo+oddhXglObUtg4mEzh4n/ZSfmrCJWnySE+zd3okTRdI6uzcK+U
	 xk6SeANkzB7qiryW0lazScfHTjwqiAcgE6Qe28U45IGZ255MYJ415I2X3qEg33h5K9eZW
	 OaBgrpQ9s6Phd2bgnTFPqYD6NnD7/5rKmmRe8AwhfL1oQ6rlzuO10iYF+18sHK+tjlDO+
	 1SoUXJ8ffq7ykwFNyzMoUu5ew0y7WRobnn2F0sgkZnM855dYSEP6CFStbjbkTyDeNog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b="rb3t/hD9";
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9FD606A69A
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 20:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9FD606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=rb3t/hD9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762118;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=alEcucYk97p/aVDCrGhs9GUpOIyfSVhODgIgF+/7GLI=;
	b=rb3t/hD9yOlOug/e72M+ftD7w5TFb0JaXbwisXTf4Jab2MOEKETB5XyYA3lyiKcexrGB3R
	ydE+IQUMnpP0EJtUaKcgb3o35Sq3TL3/FlYHnsKskOL0eiohUvTa12bYX1klVmB+zdqkeJ
	IhMOELxqviAZQgU0yOEZ7gMlGk0ALwQ=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id bf95bbf8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:18 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:15 +0100
Subject: [PATCH v2 11/11] dmaengine: fsl-edma: fix missing big-endian swap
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-11-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Fix missing little-endian to big-endian byte swap for BE CPUs as ColdFire.

Writing CPU iomem hw registers for native BE CPU must happen with bytes
already ordered as big-endian.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Fixes: 3f2282931f00 ("dmaengine: fsl-edma: use _Generic to handle difference type")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/fsl-edma-common.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/fsl-edma-common.h b/drivers/dma/fsl-edma-common.h
index cbb077e98f55..7e82b0aabc6d 100644
--- a/drivers/dma/fsl-edma-common.h
+++ b/drivers/dma/fsl-edma-common.h
@@ -296,9 +296,9 @@ _Generic(((_tcd)->__name),						\
 
 #define edma_write_tcdreg_c(chan, _tcd, _val, __name)					\
 _Generic((_tcd->__name),								\
-	__iomem __le64 : edma_writeq(chan->edma, (u64 __force)(_val), &_tcd->__name),	\
-	__iomem __le32 : edma_writel(chan->edma, (u32 __force)(_val), &_tcd->__name),	\
-	__iomem __le16 : edma_writew(chan->edma, (u16 __force)(_val), &_tcd->__name),	\
+	__iomem __le64 : edma_writeq(chan->edma, le64_to_cpu(_val), &_tcd->__name),	\
+	__iomem __le32 : edma_writel(chan->edma, le32_to_cpu(_val), &_tcd->__name),	\
+	__iomem __le16 : edma_writew(chan->edma, le16_to_cpu(_val), &_tcd->__name),	\
 	__iomem u8 : edma_writeb(chan->edma, _val, &_tcd->__name)			\
 	)
 

-- 
2.56.1

