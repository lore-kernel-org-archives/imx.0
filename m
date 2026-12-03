Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268833;
	b=FmSrIm911sRBd7jZNouUbBPanXgBndc7YiIJFqw1HhUAQ5UFnFZtnbaOt6R8r6tkFpp1
	 HAB7rLBzuSSv3Kzq7eBoo9QaU5ripAsBh6WKQ9SugF9QDs9BmMTG0IT7Ot2jAENOJRy4i
	 /eOZjzkZ1LyY2codKGP0X4eZQ+/knUCIAJp5pE2wgkq5ytSTtiHjAEBDJbpP/HyBQlIWY
	 82sqjySVTYFW7lRyStPSZbMdLPNNcmiKfl1Jjk0pCgfPwiY0XXC039nUJtBLeQ3mS2qr9
	 kRrSB0W9ET+WWrKIYzJWd7ihMQY4tGPY4EH7NZIq8CNvRqzP1C1SgVAGi4ovZjQ8sew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268833;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=gKBSCJEiyHXlHoANBiH5tp7dJgre9sxDPrwKzZeiWGo=;
	b=iWYVmVA5hQICJyyLvLxb3CezWMy5rXWLF32z9KY2sD6PggIU0aIDCV71PLdDaSp/wj5i
	 hWVl0IMh4KwViBj5CmCAFeG8XD4vDAfrpbYLsZEAgK0gsqjKVkD+/CFlm3Ev65satY46G
	 a05KXxzzVgL8epjDdvRRU2Xu8UuPqJYHNSBSikLSHW2eRunNCdMZTCUgR4VYJebge1pYD
	 klc4LuWt8P4S/INNaiM+Vfdb05u5P9TD/5J8WCy36miArTwb42V5QK6Xy4Rr51QdGLY9H
	 CLaABWQFT/I5wg9MoO9tbMwdNC4YDBXAyeQH/pzoK2i1IUaZqgWqT+qoT4bDWV5h7VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gF7ogaLc;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CEB606A322
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 03:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gF7ogaLc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=gKBSCJEiyHXlHoANBiH5tp7dJgre9sxDPrwKzZeiWGo=;
	b=gF7ogaLcmLgy+mmFmLGBYbMQYZbMaQcNyCV6y139KiSFO1NOx1ZgANcO0WYdx1
	PEje2pnL64/e8+KJuPipg80GIn6p5zxASCrbe5Pn8HMWXTBRbl/Df1fk40nWdokv
	mTU82pbyRw9U9FpBYRSSyGP5FNsdEu6UPednUZFHVfhOQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3HzIR4xBr8ssxMw--.30612S2;
	Thu, 03 Dec 2026 11:33:38 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: mchehab@kernel.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH v2] media: imx-pxp: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:33:35 +0800
Message-ID: <20261203033335.57833-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3HzIR4xBr8ssxMw--.30612S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw48Jw1xZryUKFWfGw15urg_yoW8XryxpF
	ZIg347AryxGw4rta18J3WxuFyruwn3JrW7WFySv348uF98Zr12vr18Ka4YqryDArsrAFW2
	qr1Yqw1fCFWjvwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUj4ENUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hLbpGsQ4xKZ+AAA3o

The i.MX PXP driver uses devm_regmap_init_mmio() to access its
registers. Select REGMAP_MMIO to provide the required backend when no
other driver selects it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 4e5bd3fdbeb3 ("media: imx-pxp: convert to regmap")
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Rebase on the media fixes branch and collect Philipp's Reviewed-by.
Previous version: https://lore.kernel.org/r/20261130132932.84604-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/media/platform/nxp/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/Kconfig b/drivers/media/platform/nxp/Kconfig
index 5ff263fe7c6f2cc1167b53ee24c4901c25cb2cdc..63685c1159863f186a45829e9485e85a2359126d 100644
--- a/drivers/media/platform/nxp/Kconfig
+++ b/drivers/media/platform/nxp/Kconfig
@@ -65,6 +65,7 @@ config VIDEO_IMX_PXP
 	depends on VIDEO_DEV && (ARCH_MXC || COMPILE_TEST)
 	select VIDEOBUF2_DMA_CONTIG
 	select V4L2_MEM2MEM_DEV
+	select REGMAP_MMIO
 	help
 	  The i.MX Pixel Pipeline is a memory-to-memory engine for scaling,
 	  color space conversion, and rotation.

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe

