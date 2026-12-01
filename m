Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164854;
	b=EKUNdwfVXk4HBcVG6viMmltfsxf84hNE6HJPpzzdbi0GInbdjY4hAUinYa07rK01uWx9
	 FIf7y4EWO82nmPZwCKAPXbDooHfrlQESEnu7vxu5fw1ecx/7ehw889EzlJsHMSUjdQiyy
	 46t/z+rG3kj6pbzeMYk9HTf+06Z5C3puFBeHcOe/Rsd2XHH3WxAOF1zbihUiGT1v7bJN3
	 xIeVcqL48IX9h4SNENrIA6wMo7vkZp0UL2fSyLMhPMZ3LGHQOSB5PYjc/eUj/RtN6sqPG
	 R20uzA2FIh6/Vr8pynFQqsLvQE8YAhxjisUmK9cUNSKJrj6JMHKjrEWd7TFx1OIBHtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164854;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=/fwlxXxyO1Gf6UDqEInGZNcAxqtZhejvREg69VNxaMM=;
	b=R1NWJFyPRV6swc1QLEj+ZP1X9BxfnfUryIJm9KYHu0ftqmNwu6bepknVvD2iRC6dFEqY
	 YRj4f3wIvlsRNWum8UycsWLbgcOufbBCF4sY2Iq6pGA298I0gaOt7Fb73iWkksE/txMkC
	 VOCX1phvoq0ul4TDC5lq0jYXmwnwz4v5w8UBMq0mSmU1ilVycBUFUmkuq/qYrzES0pQON
	 zbkIFL7ediNiLJGoK8gjTQsA09pbNMSQf5LjjmdpSuOOQuKE6tga//kfwqmPUCPoOFR2K
	 HL/RyDCZFwNwIYlsYv9uVgyV8CwwBu9AEaKJ4D2+rDA3/bu6N1WDLfVYtpoB7vP6VRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=e24jjukU;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBEA606A323
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 22:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBEA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=e24jjukU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164820;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/fwlxXxyO1Gf6UDqEInGZNcAxqtZhejvREg69VNxaMM=;
	b=e24jjukUFtxv2XU4XZlOrXsrl+Oie5QS27jkWaxtr8Xb2kr2A5/Id9tXfyH/Tz1gMInZ+r
	sYTX0ZciMGD6y2RDBmTlp893qBmM7wMhrOg7EEMP9mzLdbYmavmgLNN9Jupv8T+mB6R9wv
	87MM1jDG93qWNC13VpZCt5UVbWDRDgc=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id fd5d986c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:20 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:21 +0100
Subject: [PATCH 10/10] dmaengine: fsl-edma: fix missing big-endian swap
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-10-99748ff19937@kernel-space.org>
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

Fix missing little-endian to big-endian byte swap for BE CPUs as ColdFire.

Writing CPU iomem hw registers for native BE CPU must happen with bytes
already ordered as big-endian.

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

