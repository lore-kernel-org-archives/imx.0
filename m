Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044290;
	b=mypgOCVpfy4ZBhEsVsygqgowbPCvDBOMfNhcsYo73mSGRuMPqMA3xHWfG0UDfkt22WS9
	 91NjrjApVRACzIeqMWVruJHw3+x0FI+2aK5796zRv87KTtsy/ErZxnVkKTCHVskTcjcDD
	 3Ymv/yWAGyaLUGfV3mupiVfPU3wKYS7Pk9N48VryW6O/gJALmizkaRdQU6GgGX9ucWoE7
	 KgSDMedn2OSIErPnu6rzAihBMVr9MEFoCpE2N+/1PhWs04OJn3yK6UlgZIGzwv3RBWBBc
	 jB1UnyQggzuYwfXvwIfaUt4ZLRyPZE7tPwwzH7JhC+Jda7FsbbZpktZSMY3CGYH4wyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044290;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wPlAWlobTgS5comk4lolmRLKbynt7gcCXpDbq4B5zss=;
	b=mlihmmnACgxgO2MYJely8mWYRpDC7+1rmixlEfP1R4Yt+Zagbtf5orX59RWHxp6m2jgW
	 xkG0gQTKFQomfYEHQat0zSNVr+FFGZhQZwYoqFZ1QTgADKsf2SCq4prUyBdaIH4cMnsdh
	 OAMvQ3AbIE6gwAbKQ559+XKQRoY+VPKlnIbnilVYcR/chphfHyx8c4chmOnDyvWkUxtiw
	 pFHFNFpdYzky4Oq3W6WBGUMq7qtYGSRawv9z/kj+vsF8VTBW6iLAGl0daBVsp3Trga6w5
	 etb+68kZePpd+QH9+H4qta0FI4xWLt89tuOBjz98xyoqudafoKikZ7DC96XAZgmAu2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OKcr59A8;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC16606A32A
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 13:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC16606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OKcr59A8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wP
	lAWlobTgS5comk4lolmRLKbynt7gcCXpDbq4B5zss=; b=OKcr59A8iftByC4YUg
	hiC7/gl5dQX8qNJeiWJ8YKcfEC6kt399MWxuk1e7F/1qtLhaz+G3vIOAlcQBXO3K
	9dX3bsGB0sg3uFP951KEedceIz+l51cjkWXOXYx+2RNAdTqO0S4UXCaEkd/kyjqb
	DAAoSRy60pkNGtwF3Q2hDtyfg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnvz3jdQ1r+VhqMA--.53238S2;
	Mon, 30 Nov 2026 21:11:00 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-phy@lists.infradead.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: freescale: imx8qm-hsio: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:10:57 +0800
Message-ID: <20261130131057.80313-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDnvz3jdQ1r+VhqMA--.53238S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DZFy3KFyfJr1DXw1kXwb_yoW8JrWDpF
	Z7K348Jrn2qrWjkFsrZFWkGFyrWanFqrWUGw1kK345u3W5AFyjga1qvayagFyqqr4fCr43
	tFWkGF1fAay5ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRPEf5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QS0fWsNdeSv4QAA3Z

phy-fsl-imx8qm-hsio.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_FSL_IMX8QM_HSIO does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 82c56b6dd24f ("phy: freescale: imx8qm-hsio: Add i.MX8QM HSIO PHY driver support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/freescale/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/freescale/Kconfig b/drivers/phy/freescale/Kconfig
index 7557b62..11a5188 100644
--- a/drivers/phy/freescale/Kconfig
+++ b/drivers/phy/freescale/Kconfig
@@ -41,6 +41,7 @@ config PHY_FSL_IMX8QM_HSIO
 	tristate "Freescale i.MX8QM HSIO PHY"
 	depends on OF && HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to add support for the HSIO PHY as found on
 	  i.MX8QM family of SOCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

