Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045401;
	b=vBmyWW6b/0UnfCYu+ymZ5LBGVBCBLurrk3muTPOuZsBxClH6TRr5svMPSfRuJjFhvr10
	 o4X3MBgxFV3ItFR+TyZJpOdAcUnEOHDnlXUSo+5bdYeLRyPANM9NjkTbYOmzyThQOX+Br
	 RzcYaxrReo6bJPmeMqe8WV3bHwfCpTtcxoa0ASN+4xu7GIpPa9h2vxNBvBdUPDntGaqUq
	 GwLi5foKr7QjYEEz5+yP2VsQrVTiVGiQ9W8gTSRtziFvYwG2E5cEtjDt6n9mjTAXPe+7D
	 qQdryB70XiuU2MN0DGWmB0VKEYLBfQUn3S23ib3orJV1IyavfwlGCtBS4CNR8uBwgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045401;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BSSKPAZKIE0SdyXNVNbbA9LfKalhKrGBKhuqZNaysfc=;
	b=cn4L1AX5OE/JeMc2Ni60qo6IvudqbftIuHquw+6HeqIegiSym0dN9cOCap3nVtQWWeR9
	 r9IwlFBvV8Ppyvl0fxjyTqmXJfDo7GnQTq4NvZ/5vLwzAj/5TlGVng+cguNxJXZ1znAKd
	 9wq4CupIMVE9s0aQHpj44S9swMDMlrdFtYoFyBYUP3bygrxR8jGagQwUvPAlpkxEAn256
	 455yvvXzUudlBklJM4UqPUgrYrWyipRD9gELyVGCjHnscqkN4kbghonOGKdjpqxGoXtfL
	 NmIPS9brMoVDZD/fovq+Qg3rOfwH5ysh7KoFNUzjQIrKvw12LtyXF8sc68DoqG11SjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GzrvHION;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C53606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 13:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C53606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GzrvHION
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=BS
	SKPAZKIE0SdyXNVNbbA9LfKalhKrGBKhuqZNaysfc=; b=GzrvHIONHbNlsxqAoj
	Du/gT9kPdbx0hgM3uNFpikteOPd8TrgQk0tcfDvwCKKwf01Jx7FJe/5VMCU+FeLN
	Fzau50Lr5SP66vMmVb3yVp7abhQJexbAkwSylI/smGKqUaTe+2NC2/vBPdn3WU9R
	bjxjVI8rdAuOo8mdenuRx8hwc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3HyQ9eg1r36RsLQ--.55873S2;
	Mon, 30 Nov 2026 21:29:35 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: mchehab@kernel.org
Cc: p.zabel@pengutronix.de,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: imx-pxp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:29:31 +0800
Message-ID: <20261130132932.84604-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3HyQ9eg1r36RsLQ--.55873S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cry8Jr4kGF4fCw4rWF18AFb_yoW8JF4fpr
	WxKa4xAr97G3yFya10y3WxuFW5uwn2gFWUGFna93yv9F98ZFsI9w109a1aq34DArs7AFy2
	qry0g3WfAFWjvw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUOyCLUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7h-LlGsNej8w+AAA3F

imx-pxp.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but VIDEO_IMX_PXP does not select REGMAP_MMIO. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 4e5bd3fdbeb3 ("media: imx-pxp: convert to regmap")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/platform/nxp/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/Kconfig b/drivers/media/platform/nxp/Kconfig
index 5ff263f..63685c1 100644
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

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

