Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762137;
	b=yvnN/S04GqUvI/Yak+x6/CnBrKJ3t6HkUfNKWTPE2SJzWrtr8NpG+QdX7SuKdSR4XqA/
	 3WdZgRLeUVad6m1zOirUCJv7gutB7dZbFx2riYGy/PLMm7tPw4YLm0rriAyy0hWv0jVtx
	 gTPRpyf16CweUhHZWQYecZyVUr5M59Z+C7aCwbx8TbvOWE29WdL7Xu+AtI8ttm4d3wDeF
	 +Q4OAWbmnNqO5wIoLKJNqR/GP6js6pZ9tQ7CSPFV0NqQRuuYdLaPk7N38kFvkT76kaFQu
	 eVwn8MHHTS8Hyat3Q0nUhEeUnaCsM5HUOMzuKouUJkFI4m2wwuVWlNCDl8PthrMAdbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762137;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Y5TenGKCnTw9m/5iZ8mQQYSZlsFyapjKir/rkcQAOCI=;
	b=ZYJVXqkxflR7Wo28qF8EUWxa6kD4XWBNzzn2xwwSlhpxHmbVGBg5/kZsZKjMKDUg8xYB
	 e/Zd/XGkSNu6uSEocLfmdx14BhOx9n0HBsMq5y/kFae8nVzrHhYiYj0vjqlsXcrENr80l
	 f2/jVyINuP8tvjMhvctjDAi5dJENl9KFJOLBX0oQWQoJ8E9AlhFMooqhrycmzAnTWl4o/
	 Fow69weaSD2TpJKmpirH8GyI3dFug52oUn6DG+VHUTiRdWG5LNNfj5kzeaJrw4+coTLJD
	 jWW5webDnoaqY9/4bQCZNASSnHDARk55Bx1bechGUdU+giPaCXSt8qmSysvajriVuqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=QebVSlDv;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F77606A334
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 20:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F77606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=QebVSlDv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762114;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y5TenGKCnTw9m/5iZ8mQQYSZlsFyapjKir/rkcQAOCI=;
	b=QebVSlDvKigMSLg7YzqjHFh9xMBr+v2u3F3g7sJ8qu+OQvrUYQeuukLijmCcbEE5AqqK7i
	MPaRvBTKPcftm/UknKMsxiUdACQYUrmAS4TCVgMAnuiRqd0UYUW+o+dVMfqpfpr6Vfk/8l
	1xgGw3xy2IfHQZmwRHFPBa8rvy6WqYM=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id f13ab8d3 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:14 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:07 +0100
Subject: [PATCH v2 03/11] m68k: mcf54415: add defines for DMA global pool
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-3-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Add ACR4 register configuration to enable a non cacheable area in SDRAM,
to enable DMA global pool on that area.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/include/asm/m54xxacr.h | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/arch/m68k/include/asm/m54xxacr.h b/arch/m68k/include/asm/m54xxacr.h
index 466df7b03c6b..e5e6981d9e2b 100644
--- a/arch/m68k/include/asm/m54xxacr.h
+++ b/arch/m68k/include/asm/m54xxacr.h
@@ -90,6 +90,13 @@
 #define CACHE_INIT (CACR_DCINVA+CACR_BCINVA+CACR_ICINVA)
 
 #if defined(CONFIG_MMU)
+
+#if defined(CONFIG_CACHE_COPYBACK)
+#define ACR_CACHE_MODE	ACR_CM_CP
+#else
+#define ACR_CACHE_MODE	ACR_CM_WT
+#endif
+
 /*
  *	If running with the MMU enabled then we need to map the internal
  *	register region as non-cacheable. And then we map all our RAM as
@@ -97,13 +104,19 @@
  */
 #define ACR0_MODE	(ACR_BA(IOMEMBASE)+ACR_ADMSK(IOMEMSIZE)+ \
 			 ACR_ENABLE+ACR_SUPER+ACR_CM_OFF_PRE+ACR_SP)
-#if defined(CONFIG_CACHE_COPYBACK)
-#define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
-			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CM_CP)
+#if defined(CONFIG_DMA_GLOBAL_POOL)
+#define RAM_CACHEABLE	(CONFIG_RAMSIZE-CONFIG_DMA_GLOBAL_POOL_SIZE)
+#define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE+RAM_CACHEABLE)+ \
+			 ACR_ADMSK(CONFIG_DMA_GLOBAL_POOL_SIZE)+ \
+			 ACR_ENABLE+ACR_SUPER+ACR_CM_OFF_PRE+ACR_SP)
+			/* ACR4 (lower priority): full RAM cacheable */
+#define ACR4_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
+			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CACHE_MODE)
 #else
 #define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
-			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CM_WT)
+			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CACHE_MODE)
 #endif
+
 #define ACR2_MODE	0
 #define ACR3_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
 			 ACR_ENABLE+ACR_SUPER+ACR_SP)

-- 
2.56.1

