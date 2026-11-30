Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020592;
	b=NZ77YX5h7jUvjNNC6Z1V6qCoKcXwR7CqGOUisBYUnIMlI7U9CANXnSKoXZ3+ANO2bsPA
	 R6NH9y6JqursCg20iHS6uSKdKJB46BGDbRexGRhTgq6S5Jv2aSV5Hg85tjDjIx2hh1qfJ
	 COBnjI6W8my3Ew1uEv0dmnG4h3wN/K532XzEUNvDbXpmWJrB2kPvv6nn3mLlRS2asiunK
	 8SVZVJFsBJwwau81VqVT6lf4NB3O1TWcZG4nFYxrJ5SE2Os9f8Xpro9upixZrIdKoCHi+
	 +glDy6fvBmM7NyaM/k//fdhw0U0XM7f9oScMm/QlXDxPizorY30ejRmYXtdFWl8Sl/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
	b=qwujp3s8oKx45Q6rftLvZMdfMNg8x+LlmtS4HlRVBpS10ia3sD2/tpjlDenN0n43XqFW
	 eSUHPOHbaXoWGXKuke3b+eHsezGy/H5YYrr01W6UshY0q/HnHb/vop3CErn7/DEk3M0xQ
	 B0u89t8ZinyaZkLJsJOcMQ3YJL71JcVqGtXsn3db3KNGfmdX70TmJ2V1r+yfvljxMg1ub
	 jz+Cex1HFhlRrcTlYXxb8vKHqDU1+Yegtnxh6QGC4zPHAlqNFhPgiv3fj53IXpJXT1/Og
	 kSvAStWJ+ZztoCcMRTKTnY4n+wCTnJBhSdj5PTAfy3AENcoSOWQebeBR5GDwNOcVM2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sivonvhn;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991F9606A683
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991F9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sivonvhn
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded697ba49so998263a12.1
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 22:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020592; x=1796625392; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=sivonvhnrwMcRgFUwcNkoj4Jex+hnpSXycwfBL7LpvcjKkTBqWylvfxjNOzHo0Ja5G
         Cn5T+trr/xgY7tLZ6BeqLy7ldENza9toqlaapUBNATSiv5vwAxJMyDI7KiOV8TU5kuNA
         WBYgTpzNVJ/0rwsFQ3mXkL0okDfp/3gqh4NBMjW6sOJlSuu4F6RnW6vX8bM3/k2p2bW/
         fFLYPsm48UIoR/kTbMO34Lpk4tKFjgMmcvtc87L8a9ZqWkgeD9WJcYKLneBG8vTQ0IRb
         +c53VItcnMOKNUWpNg61EEx9oThDsgbP4EY6TcMEdMN333S3l2HUTmgyjzwWI1apHKa0
         kiEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020592; x=1796625392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=m02+FYHNeNAMfYCSZjrcN6QiH/dgNLFlCpv/YRaovnutzbTZpfzErPV0hUb7I17VkA
         xUzTlQUhWWqp1Svv44bR4s7iiLEJ6249nUuPHow6hMFKknraGFc7Mn/hU76Os3pQlZiJ
         k74iObocT6YcHfmSkph74uX0ktf+kTH7f7EOJfqXJEvye9YHhrn6gGV0LoGi3Az4X6Xx
         sXkvMIerkaIK/7TVzDsmO4mqqyj02tzXok0BCROmfQ+Mv97ZGKnSw4Z4PGQDjvqN2jY8
         +XfllAAGp9+ErIJ7E87WgknYe9nxmcaq5pktwdl5fVi4giys1FAVDTOIs9Dmy2LrOZKn
         Yphw==
X-Forwarded-Encrypted: i=1; AL+hErECvjN1BAXqbsFSJKl5Eaw7JNEv89jMW7t/kbP1eovhuLqOT6hmJiHN7UeqMthhkfCClkE=@lists.linux.dev
X-Gm-Message-State: APuU4Z+6z0bPQfBSn8w+dT3+3kSCmBZgOGNI/CCkkkIzdkf0H+D0yFkq
	A5/pAIET1j8sEuAYdmTwwO2eoYW8qBfVIRAlcgn6t4xgcuy2VDIyTEby
X-Gm-Gg: AZFdTZd0W7nkTMYMZ+Q5K1XfTiiO/UIKqL2oGg3LUvOD8vd5t/jPJxCHUy5SlmKBy6d
	T5szQAf2IHqmqykWaT0dvaqkrNE0fXhim97rp3diIxiJaD7fvysJBnXVuHgG5EIu4LWmAfU/Yg5
	cl1c889xSH0fxHxzkzoOEzIWbIZiTPL+JPtWRs7RUfqSf+OQFOKvag5BzpefH2ZCmG5rCea61VB
	rTT72QRMv2lmak52t90cF66IWS7/jEpUYMIdPoLMh91bb09PDVYwlpzCpz0vrgrQ2uriYAckYLI
	9XvmDgEBXwz+pixnsl3WG3YA3HowZlnzW5TEZJqXVuLyiWtKdv5OKzK0uotBs8w9dW/wnwuQeFK
	6fe4wOeWn48idMUSA13xgziJht+gNfDwicBvr/B8Y1y8AHyPm9LjQycn05py8GfydlOPjTjdtYp
	oym93DdT0GNfg5sqpXHaIihXtvfshyPKbSHcADwRuib+KCsuyepXj/Mvakv74nxCZ3KD1PwqZro
	Dy7/hk7WTezO2aBigUENLazQ4Azh0R1snpEk3lPGCaGFEgYcFMaeX8r/9zaBUEH/jsnvcK+wuyu
	Y5m1KTkJ+lkZb4dh1TsB/E6YqZXnm5Bidm5figaLpzHUrOj/
X-Received: by 2002:a05:6300:2201:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-4014ed57644mr34522094637.67.1796020591936;
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17596096b3a.4.2026.11.29.22.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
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
Subject: [PATCH v6 1/8] phy: core: Add common helper to add phy phandle device link
Date: Mon, 30 Nov 2026 14:36:00 +0800
Message-ID: <20261130063607.294823-2-inochiama@gmail.com>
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

It is very common for adding a device link for phy phandle
for device managed phy helper functions. So add a common
helper for future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 46 ++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 597e6b234f5e..b7550ca37e66 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -606,6 +606,27 @@ int phy_validate(struct phy *phy, enum phy_mode mode, int submode,
 }
 EXPORT_SYMBOL_GPL(phy_validate);
 
+/**
+ * phy_add_device_link() - Associate the phy with the device
+ * @dev: the device consuming the PHY
+ * @phy: the PHY supplied to @dev
+ *
+ * Add a device link with @dev as the consumer and @phy as the
+ * PHY supplier.
+ */
+static void phy_add_device_link(struct device *dev, struct phy *phy)
+{
+	struct device_link *link;
+
+	if (!phy)
+		return;
+
+	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
+	if (!link)
+		dev_dbg(dev, "failed to create device link to %s\n",
+			dev_name(phy->dev.parent));
+}
+
 /**
  * _of_phy_get_with_args() - lookup and obtain a reference to a phy by of_phandle_args
  * @args: of_phandle_args to the phy
@@ -805,7 +826,6 @@ struct phy *phy_get(struct device *dev, const char *string)
 {
 	int index = 0;
 	struct phy *phy;
-	struct device_link *link;
 
 	mutex_lock(&phy_provider_mutex);
 	if (dev->of_node) {
@@ -833,10 +853,7 @@ struct phy *phy_get(struct device *dev, const char *string)
 
 	get_device(&phy->dev);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -912,7 +929,6 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 			    const char *con_id)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -927,10 +943,7 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 		return phy;
 	}
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
@@ -982,7 +995,6 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 				     int index)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1006,10 +1018,7 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -1059,7 +1068,6 @@ EXPORT_SYMBOL_GPL(phy_get_by_of_node);
 struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1073,10 +1081,8 @@ struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 
 	*ptr = phy;
 	devres_add(dev, ptr);
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
-- 
2.56.1

