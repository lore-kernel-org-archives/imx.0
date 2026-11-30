Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005417;
	b=W/RKONdvdIiIocn9qKJrJODptYijZxGdlfI2EsV3bQ/1miw0Xi/t5p4uKO0rE+wuD0GN
	 K6TwaVOEKh7WgbV+VTK8o6Jx5FAN7+PCm8EOapkwQU1pDtdSpUM7MzPimnTzbRjd8ka6C
	 ALIrbejHyPHzoSxRnwhCNdKJic4tD59EPsLUsTVsFH+aNdh5qRzGt++0DM/+fs3x5KAqF
	 e/lMMVG4fr8r96ebg1sQXZUx8/M2FkPTnKV6ccrHSS36SMjogqeb+UF8KSgl/fIxByfj6
	 AigFcHxinG4CRZKS5L7xitDP7ianzD/HzAFi6lkFAPVawBiJ0XyhE5Tg2h9Inwsqjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005417;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QOYU47DZLJl8/mVel3kqDzdwzTWDnPHi2JBzJZV+o3U=;
	b=3pD0F/4WRXVJMiNZfjjfByZckPWOq/uC8twSfSZd6o5fsnyTucz+GnqPQ7FmFm7MNPpV
	 XCRIUzaxnTTNKhKzDM51HBxf1cmyNlOL+G8TpcstqDc8RBTFzIlVrvqEdPizokzSYj9EP
	 GIrD6Gryw06Q1lV3vsN8PZlUoOYPnXUxVU7KlJE+/m30+5gM9O7bW3uBzJWu8HvkVP4Mb
	 yJGJ6exFxXHcXd1fR9ue/j0bA4rZuamBUejDQ58Ud/qJsWMD76Qda9B3ThT1+f5CHFFW2
	 /OPDvXfDjH3uqIJHyUBRVdHPcQ7P+k7HuKB4NvySOKJf3VkzGaYoGKSxr+dIyfBoyDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=IIN9kNZ9;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D92606A31D
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 02:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=IIN9kNZ9
Received: from killaraus.ideasonboard.com (sp49-96-232-4.msc.dcmisp.ne.jp [49.96.232.4])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 852F673E;
	Mon, 30 Nov 2026 03:20:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796005251;
	bh=1suMigL+n8Z9XYws06d6LYT7QjuCvYkPN+7pgojwGvw=;
	h=From:To:Cc:Subject:Date:From;
	b=IIN9kNZ910R5Rmewc1nj1UhQjRuIXj8ovHGNovzNHYDZSaIvwOduodE8aUq7vxNi5
	 3a8sLhqzCGE80xo7bVoktI4likbyt6ZwrhnIFzwQEE794GyPnGkdI6qShhTezqtjoX
	 p7mnZf0GzFqgPquYfRZAOVt+zHI6YiXT6TA1VkP8=
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: linux-media@vger.kernel.org
Cc: Frank Li <Frank.Li@nxp.com>,
	imx@lists.linux.dev
Subject: [PATCH] media: nxp: imx8-isi: Fix small memory leak at unbind time
Date: Mon, 30 Nov 2026 11:23:22 +0900
Message-ID: <20261130022322.22508-1-laurent.pinchart@ideasonboard.com>
X-Mailer: git-send-email 2.56.1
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

The probe() function dynamically allocates the pipes array with
kzalloc_objs(), and doesn't free it at remove time. This results in a
small memory leak. Use devm_kzalloc_objs() to fix it.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
---
Not Cc'ing stable as devm_kzalloc_objs() is too new (v7.4-rc1) so
applying the patch on older kernels will fail. Manual backporting isn't
worth it as the leak is small and triggered by driver unbind only.
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
index 0ae5f35e017c..9373a5256224 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
@@ -488,7 +488,8 @@ static int mxc_isi_probe(struct platform_device *pdev)
 
 	isi->pdata = of_device_get_match_data(dev);
 
-	isi->pipes = kzalloc_objs(isi->pipes[0], isi->pdata->num_channels);
+	isi->pipes = devm_kzalloc_objs(dev, isi->pipes[0],
+				       isi->pdata->num_channels);
 	if (!isi->pipes)
 		return -ENOMEM;
 

base-commit: fb8b2c10a588f1384b98280b1c32307da9db4747
-- 
Regards,

Laurent Pinchart

