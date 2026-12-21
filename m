Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859864;
	b=5XJDvFTXkvZKO9qUGDt/KiPGU/Oe1y6ns3FJWCUMu2AEFPl7bgqvwFwTEb4579RYIy23
	 qkj4jZBLN4Oi7jiU+sVZPavVPG6wuKawhjbWPwEIj/+o86vz6RTO3966+ztrJ5P15zF6b
	 /zkebaVqZ8gN2C88gy8WKuQqpmY01oL55l+ozysLD7VG3uZP4aHNN1zdeAUkQRyU+nL3d
	 gifA9bGmSTQtFtWBcP3+2S3EyDSs7MBLdhpgUR2Vp/DwbwzvTrvF+3VeEMG6qYn4FJZZZ
	 5U8Vz0Ue6J9EBmawVt7QHubeoIvmC960ViMYk+fsQro5dM1GzucgQy++TeIypshfkjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859864;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=NOaPk4HoGFlYkn7twf2ZfkAIqoNUh+fd3K0bdc8+Fs8=;
	b=EYT5fgAzZhblokFWK9WxIeaglMmGkGsp2qNdmDAw0GQ5nbPU9SkRSiEzfx9iJ770tqfn
	 kCWwV1NFZKEJcb98jT9Za5GU3wJsGjd6AZR8GfBdL4pfDWnDj7/KZNUW4Q/ztd6UOn/hS
	 AJPpxh85Ac6k3ZF/OnFCxQnjIvLSjxyXvle0N7FKtA6ebpSTneZ/E8qXdOUFBVUa8LJJO
	 O6DuUmRtgLMIG7bL9a3tU0dJ3xj3Hymp+Y2PAlHyHX+RYRUh0YNXxCXbTd45lQjQ4lHGb
	 IMC9VdNIJX/KXOkeaZ+TCYBj63pHtXqDT787JJIQgf60x20wFMVSxue81fUscLU07Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UFGtHEPB;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99E6606A335
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 13:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99E6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UFGtHEPB
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b40fc0b;
	Mon, 21 Dec 2026 21:30:52 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: stable@vger.kernel.org,
	gregkh@linuxfoundation.org,
	sashal@kernel.org
Cc: abelvesa@kernel.org,
	peng.fan@nxp.com,
	Frank.Li@nxp.com,
	shengjiu.wang@nxp.com,
	sboyd@kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH 6.18.y] clk: imx: imx8mp-audiomix: use devm_auxiliary_device_create() to simple code
Date: Mon, 21 Dec 2026 21:30:51 +0800
Message-ID: <20261221133051.1013043-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa298cc40e603a1kunmc0fefb43fd250
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0tOVklJSkwfTxpNHRkYGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=UFGtHEPBA9/kzdvHo1t4yyXUvICbcrCPzdjGj/jXy6+Sf9CD8pZ8kzg0mIq3n8df3ICgErdqmjzeP6zWvFd/LeoBV5zA31rzSERvoLXOSZ4lwmjnvO17JdCEkyK/B4KDCByiTPi9t4P3bUzGOqz7MOzXI0Zllojkjg1oOvDRL/s=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=NOaPk4HoGFlYkn7twf2ZfkAIqoNUh+fd3K0bdc8+Fs8=;
	h=date:mime-version:subject:message-id:from;

From: Peng Fan <peng.fan@nxp.com>

commit 9d97a2fe48ae77976baff441edd5b30ea4e179c0 upstream.

Use helper function devm_auxiliary_device_create() to remove some
boilerplate code.

Reviewed-by: Abel Vesa <abel.vesa@linaro.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>
Link: https://lore.kernel.org/r/20251024-auxiliary-v2-1-a353dc9e6b1a@nxp.com
Signed-off-by: Abel Vesa <abel.vesa@linaro.org>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Stable backport note:
  Requested by Greg Kroah-Hartman (<2026121011-cover-gloater-6f45@gregkh>)
  to fix the double free of adev (__free(kfree) + device release callback)
  when auxiliary_device_add() fails in
  clk_imx8mp_audiomix_reset_controller_register() (Fixes: 6f0e817175c5).
  Applies cleanly to linux-6.18.y (v6.18.70), which already contains
  devm_auxiliary_device_create().
 drivers/clk/imx/clk-imx8mp-audiomix.c | 39 +++------------------------
 1 file changed, 4 insertions(+), 35 deletions(-)

diff --git a/drivers/clk/imx/clk-imx8mp-audiomix.c b/drivers/clk/imx/clk-imx8mp-audiomix.c
index 775f62dddb11..131702f2c9ec 100644
--- a/drivers/clk/imx/clk-imx8mp-audiomix.c
+++ b/drivers/clk/imx/clk-imx8mp-audiomix.c
@@ -230,50 +230,19 @@ struct clk_imx8mp_audiomix_priv {
 
 #if IS_ENABLED(CONFIG_RESET_CONTROLLER)
 
-static void clk_imx8mp_audiomix_reset_unregister_adev(void *_adev)
-{
-	struct auxiliary_device *adev = _adev;
-
-	auxiliary_device_delete(adev);
-	auxiliary_device_uninit(adev);
-}
-
-static void clk_imx8mp_audiomix_reset_adev_release(struct device *dev)
-{
-	struct auxiliary_device *adev = to_auxiliary_dev(dev);
-
-	kfree(adev);
-}
-
 static int clk_imx8mp_audiomix_reset_controller_register(struct device *dev,
 							 struct clk_imx8mp_audiomix_priv *priv)
 {
-	struct auxiliary_device *adev __free(kfree) = NULL;
-	int ret;
+	struct auxiliary_device *adev;
 
 	if (!of_property_present(dev->of_node, "#reset-cells"))
 		return 0;
 
-	adev = kzalloc(sizeof(*adev), GFP_KERNEL);
+	adev = devm_auxiliary_device_create(dev, "reset", NULL);
 	if (!adev)
-		return -ENOMEM;
-
-	adev->name = "reset";
-	adev->dev.parent = dev;
-	adev->dev.release = clk_imx8mp_audiomix_reset_adev_release;
-
-	ret = auxiliary_device_init(adev);
-	if (ret)
-		return ret;
+		return -ENODEV;
 
-	ret = auxiliary_device_add(adev);
-	if (ret) {
-		auxiliary_device_uninit(adev);
-		return ret;
-	}
-
-	return devm_add_action_or_reset(dev, clk_imx8mp_audiomix_reset_unregister_adev,
-					no_free_ptr(adev));
+	return 0;
 }
 
 #else /* !CONFIG_RESET_CONTROLLER */
-- 
2.43.0

