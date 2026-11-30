Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020596;
	b=kBcD7ONt50d/8jMhHafVTjLsYWnrkXiDPlM7iXunLgZEJTW4DyWK5AYXaLusKPEyXYkX
	 0+Pj/X4XNQZFLD2mEm86mxQ/4I25UNOu36FBRgPNNLFQP3aEjERh78l5Lk5JqNphBYarc
	 N0NoBh2yzcmqdAleu1Y83B4EbVFvFtDFCb7WF2JOIIS3xcMHV8oRhKD6A7SO+jCpRhjJx
	 SQu7yOKVp34bJ0ETpsuIrJwIe/g5MAw5cxwjZeFGkX+MszmS/yCcxLoJPo81DTALWDPm8
	 uT4GtB3Pxc0SggWlybQtwZJvOBZP7eKLLc1hR5ITG0NA0S1JC0PuyVwQAVM57AH8gjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
	b=R1gjznPCxTZ3Eln5EwGksw3DaMNtAF1F+E0sGcJtkzDMr94RSTVc/qevTthKuKnQ9ok+
	 4S5vskC3eAtgXzwYcOGxjZzJmQRMJt+VolLQ9j5gvmkXpjpK1NiMpmWe7dCfb5d6MM1lB
	 RKhI2VnqQjLABZUAVGZKd0ucWaBvJc9oKQFOsl+eQxoTFtTO8mRplJK5gxlS15HZicidc
	 enQ3PU9xvwpFFTa/sGavpa8MN9oRDncDX//mKKpCbGdBczSNNxPOBVVC3Pp5Phe+GWyE7
	 ymNXj4IUtg1xbeewnTJ0wQRzDKuSufLF8O8qgw8D9hdTLqwTKFxaLShrgbCsyLVdMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAW5knRY;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3AC606A68C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3AC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAW5knRY
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc751eddf25so6162488a12.3
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 22:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020596; x=1796625396; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=qAW5knRYDTheG3kWjHHqYj4/wCgD8vXfcySc8mzeza/zLdJsV1qd1Ib+/jXZFhVt5m
         sU366mD15rXvvaNubJh3dC5IL7d0Gt0mWDFvOAEVQpEe0+JTFbf7HslAvbDujEFPOC5p
         aIaF2FgFtzb7Rbi6F408odqJem+ZKemAGm9Uhw+7JbdMgaxeyC6ltLWjrYTSl/WRFoZA
         HhYk5T1GsDho87x8G0h/RMvGnEZHa0rTuUTuPhKEn90a+mcEb0sNZiSNDK9DvPihYEL5
         CgEO9aR0YEduwEG0/ty7jkPcyp2RClYIb9Cp94LI9jbnz/tTRT32QV7I1yK/oi/a3bnL
         gbvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020596; x=1796625396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=KYuJ9tu+AHTFaV74RyVhzHhmDRiaGkzSSYeYEsaqhjJ4+75B21Fqa4uUKB8rygocbJ
         u8eERfWNHIT4H+lgBmDXRoQ8VZFO/8g7Vc6iuHRcq0iWZacX3Zd1s0zBk+3Z1RlgGnRt
         E3YNNFROd15KTJxsl0F0WRoD0fYnvCc4MG4llY6bAdRMeDZUwvlKmTk9wCGBR4lRwJzj
         BXA7+0rXsbinQH9l229yi+2Fa+XW/RVY4/MRAzrWedXExZiZb2GfgVKcd2Bj6gGemNWQ
         OoyHf2S4fAeU0AnkKZfIKDr0sSn5ZrG2EuEpHGXhZhLcmibCgNgnAZIpD+zfpKPDHf87
         tfXA==
X-Forwarded-Encrypted: i=1; AL+hErHtZFI/C2u+GnFlmfJFXxi9KGUTxSMGeQoJ0eOOZTC0PK5nwZ3s8RiF2Mbw4ZeBzTjO3Ic=@lists.linux.dev
X-Gm-Message-State: APuU4Z/DTy8Yzl8oKNb4wQJjqqHlPkey+8kSQqtqjx4L2BGzpfllcZ3x
	c7qg2xseewoe/5WbeUBBzQUSMmYSmSluuSmjqM3+9CeW3C4R6kVV4vlL
X-Gm-Gg: AZFdTZd8+UExq2ppruFAbJ357KUMGChPiIYm1wFIzvWyjWDNw07Wf9B67cZ0oBY/cR4
	O4vFau/kfiamCh6hF74lb5nRts3euqgFxJAR5GTFvKoZHsSGeHCfGUSYJWwY/sQ9/CK2LKFXW72
	TGWbvkJbGbO15efs5nd3swz8s9edlzYaH618ocQOk9yHVACh91vfKDYySQBEiTdZZAdKlZOJfWF
	CGH41LzgKmlP8yLqEmiSHyd7c+mgFVXjNmEP9pUEUjARnxZKIgOGnPVOhcU1XEP52J5sAG6WLCy
	FqqFa5PWn0UOjybh8DMjwQ2RdM4HQI3X1XYRRVAfoi3j4HW5GGet6r5YJAunIjg9HMrmWZ+2Vau
	HFr+W4ldTVFnKV0fFnwqj2eUwjg0r8VCFzducFpRaoID/dP8tXqrVqo7e6n8gv416ZwRDX2P16F
	fwEEu77dbz3bCmayEMLxroGd0lga7QXtmQh1Xn2+XRbyrkrZILT7RZ7IJtpu5dAwqIIo6ukFMUq
	Xnfj4uHO2k61IW7N/1R0eBBTvaNj1bB9hDmlZBEKSHbykCkMWn7KiDpKtV9USsnYHFg6aPNaw8Q
	dyJr9hLYr6lM168zGDm2adh+C0k=
X-Received: by 2002:a05:6a21:7d05:b0:3e2:13d6:812c with SMTP id adf61e73a8af0-4014c94a647mr34096636637.32.1796020595631;
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c14fsm17025929b3a.15.2026.11.29.22.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 2/8] phy: core: Add common helper for get phy phandle by index
Date: Mon, 30 Nov 2026 14:36:01 +0800
Message-ID: <20261130063607.294823-3-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

Two phy helpers use index to get phy phandle of a device node,
add a common function for the future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 57 ++++++++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index b7550ca37e66..efbd7e139dce 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -697,38 +697,55 @@ static struct phy *_of_phy_get(struct device_node *np, int index)
 	return phy;
 }
 
+/**
+ * _of_phy_get_by_index() - lookup and obtain a reference to a phy using a
+ * device_node by index.
+ * @np: device_node for which to get the phy
+ * @index: index of the phy from device's point of view
+ *
+ * Returns: the phy device, after getting a refcount to it; or
+ * -ENODEV if there is no such phy. The caller is responsible for
+ * calling of_phy_put() to release that count.
+ */
+static struct phy *_of_phy_get_by_index(struct device_node *np, int index)
+{
+	struct phy *phy;
+
+	phy = _of_phy_get(np, index);
+	if (IS_ERR(phy))
+		return phy;
+
+	if (!try_module_get(phy->ops->owner)) {
+		phy = ERR_PTR(-EPROBE_DEFER);
+		return phy;
+	}
+
+	get_device(&phy->dev);
+
+	return phy;
+}
+
 /**
  * of_phy_get() - lookup and obtain a reference to a phy using a device_node.
  * @np: device_node for which to get the phy
  * @con_id: name of the phy from device's point of view
  *
- * Returns: the phy driver, after getting a refcount to it; or
+ * Returns: the phy device, after getting a refcount to it; or
  * -ENODEV if there is no such phy. The caller is responsible for
  * calling of_phy_put() to release that count.
  */
 struct phy *of_phy_get(struct device_node *np, const char *con_id)
 {
-	struct phy *phy = NULL;
+	struct phy *phy;
 	int index = 0;
 
 	if (con_id)
 		index = of_property_match_string(np, "phy-names", con_id);
 
 	mutex_lock(&phy_provider_mutex);
-
-	phy = _of_phy_get(np, index);
-	if (IS_ERR(phy))
-		goto out_unlock;
-
-	if (!try_module_get(phy->ops->owner)) {
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
-out_unlock:
+	phy = _of_phy_get_by_index(np, index);
 	mutex_unlock(&phy_provider_mutex);
+
 	return phy;
 }
 EXPORT_SYMBOL_GPL(of_phy_get);
@@ -1001,20 +1018,12 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 		return ERR_PTR(-ENOMEM);
 
 	mutex_lock(&phy_provider_mutex);
-	phy = _of_phy_get(np, index);
+	phy = _of_phy_get_by_index(np, index);
 	if (IS_ERR(phy)) {
 		devres_free(ptr);
 		goto out_unlock;
 	}
 
-	if (!try_module_get(phy->ops->owner)) {
-		devres_free(ptr);
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-- 
2.56.1

