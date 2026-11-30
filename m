Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020615;
	b=LUkVmwsB5Hkj0ndESSsF2qTLH0+qVuvU5QQQXJ82XhveeMt8uCX6nWe1XDjHVQajflwT
	 qWiA5a+QXZsoFvarzyusaU+tHWT6oksVAq+tj9sLSCO0Eqi6bKLLjAdDLzMx9LyR6oQJU
	 wqQDvtpnjx5KLFyH/tZK1If0EgI7+RmCU/zVK7muWuBkvh1QTF1qu6T5tYeHtkWi5jrUH
	 kNUb4Y4Oaw0qdND1yIddH6hGUlgphcJkxcHIPlmfRfv+7xwE7Ngzb9EtP6VmzP7AACMKV
	 lZlwwdCmFNTarr1LWng/7xfDgDR+jYFaWsVlrxGO6OYuSCQPOKtYkqrq18wkUO0CWgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
	b=0M3Qpm3o1hca30UcIw3n9F8us/OJQDe1CWuaRMfHHmZeb0HYfnFSH8ku0kqK1RRV4W2P
	 TVrTYbcYO9raL5X9M/8Tg8Oq9F28Nm+UfDWU5nqWiQUYNkrxLRHpGy/pSgsToNPwVH5R7
	 tzlG3r5xuEFzpqJo+CCIOGuk7JhPtoRIqXRDnJYkLfch47qZrDAQ2GQtejjMC0I/xlcV/
	 J+AcX03YpUHTkG1cmYnvnhQnUQ9cNoGle3Mu4rRY3Fv0qiXCGaBO2aQiWhjL+CGtOZZhH
	 3av/C2FyeUt8KinVTLQuRX2CQ+vfN6Wp15jFPAW8R/GssaPYCo6AzmQIk2cyC1aR0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i14zkUle;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DFA606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DFA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i14zkUle
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso4632960a91.0
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 22:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020614; x=1796625414; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
        b=i14zkUleXQdSwB/Ix9scuQLo2hDBx8/miOqK90MOcca71ewj4v4sOPNTl7OfAmnqla
         ubT+z4COStbv5dmv62d/FYMLNroMrUoxOC5qT2HOpOFaVaGmZQlxiZcNaUtAzEiH5KIJ
         03G0vUb5MxwTEH6tT6DlKjFhF2gPqeOB7XcKuVhFXdmdJNNR+hrNf6l8MESVO1o/fT6Y
         LSDYrJ9tiCm4IsTmIeOMBi6Kn1+/0NdsdrPpP8LWe83LdPt+E6f2nG2DsdU8HUgoqwOY
         JqdUo1AumCkLYpnEhOsrQU+eGmTEp2GDqR7qsCMlCkMAhFwVEWAvwYcrGO6c0cw18HLs
         bsaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020614; x=1796625414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
        b=ADm3Edk5S7H0mBPpfJmFSMgcKnczUfQWpeF8fiPOKXdZ6XFObIU6oUgatwhkx28DDe
         mpm8qSh9seknV1otlhJ7RB8dxscRFk/RMKNcVms9k96v7cWslE+IwKhaS6KcnIUFY3CC
         q83WWz+SeaKD23IMfrT4VYoFPJah2iPlkJrxkdyH14zWuUBetuOpl5iaWd5yIIt9ec8p
         LtYePl0KuBXWCb2NKL/e3BVoOk5MQsxp3E4Sf7FvsnPACrzb3f8AfJf3+KpdQvGkckhm
         v5vuyFiUdr3DKJ/ZDtHjFdaqMQTwKV9bMR0ICdcdNfUWV3yKxbbqXTGfTM36GNiCOQr4
         bQxg==
X-Forwarded-Encrypted: i=1; AL+hErE6Wqj0HT9/jedJf8sfARrH4CsUkTO4ZJOUEMSXDAVH2mcVeL9A+Rmm0ZksWcmcFbbGM4k=@lists.linux.dev
X-Gm-Message-State: APuU4Z9xzhY7BsWpmaBJP1qVBBhU6UCyi/0L01sBrn/hl/kqnfLgxsW+
	BXfQ7WrLMxjO9bQRJSyzYji8+4L2AziJ+mkk1n/tvT81szdDujiVS4rh
X-Gm-Gg: AZFdTZd5asWqrsPgrwECFMSz/Rm/tyqz8WSVPmzz4Go+AOyle6gTJL0po3LL2sbBLwo
	Ww2kDpSWtFsn7rqGbFiOYsZO8CQQTjMXXu6JExfAZYuH5mwSfVFti/v4Usxj8g52siLrKPPnRnh
	qTLuZjqy++IfO8LCb2dYljljGI0brw7kycoBLNa/zP9k8r2kcLcPcqDOWoE6WcFlHvJEqdsSMnH
	k8nf4BiJcRTBHIcg82+j2DBUprHPBIo4M3FsUPPo94hEHYVV6wMWsCBT30AoCDpw4uDlkFb1XX9
	DEg7/wqHVlA2GU0tJ48v6wcyxSiRDGzfHNuUlWgJNAGxkchqYk7IqOyJuGVdZ+FNzv/VLrLiBZ2
	xGQOpKt8/0fi6awMQLtzsvPktcd/zfUDp8Czf/DUQUg9Ayi3NWd4vOWNCuM6zVRGSNKLvEpfksy
	8TrLLLXbXL4KEHRohpTbygHQ8tEBEpatJTDegmy7WsqrA0/n0IBic27vnG+K/3KwYHTTvZ0XQpE
	PfTnTpRQ/x7Hz195Y9NHZlSII/bDDesmemI4+Io1YhRWHlVB/SAc/7COpKtVE5ts/GNFFRETy1f
	YKAIIKfmnpavJv28pr1i8l8R6lI=
X-Received: by 2002:a17:90a:e710:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b41c96151cmr21685560a91.38.1796020614074;
        Sun, 29 Nov 2026 22:36:54 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm53822836a91.11.2026.11.29.22.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:53 -0800 (PST)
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
Subject: [PATCH v6 7/8] PCI: cadence: Use phy bulk data api to simplify the logic
Date: Mon, 30 Nov 2026 14:36:06 +0800
Message-ID: <20261130063607.294823-8-inochiama@gmail.com>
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

According the document of cadence PCI controller, it use multiple
phys for multi-lane setup, so replace the loop of phy operation
with phy bulk apis.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
 drivers/pci/controller/cadence/pcie-cadence.c | 62 +++++--------------
 drivers/pci/controller/cadence/pcie-cadence.h |  2 +-
 2 files changed, 16 insertions(+), 48 deletions(-)

diff --git a/drivers/pci/controller/cadence/pcie-cadence.c b/drivers/pci/controller/cadence/pcie-cadence.c
index 0ac980249941..8ed2a679625d 100644
--- a/drivers/pci/controller/cadence/pcie-cadence.c
+++ b/drivers/pci/controller/cadence/pcie-cadence.c
@@ -179,39 +179,22 @@ EXPORT_SYMBOL_GPL(cdns_pcie_reset_outbound_region);
 
 void cdns_pcie_disable_phy(struct cdns_pcie *pcie)
 {
-	int i = pcie->phy_count;
-
-	while (i--) {
-		phy_power_off(pcie->phy[i]);
-		phy_exit(pcie->phy[i]);
-	}
+	phy_bulk_power_off(pcie->phy_count, pcie->phy);
+	phy_bulk_exit(pcie->phy_count, pcie->phy);
 }
 EXPORT_SYMBOL_GPL(cdns_pcie_disable_phy);
 
 int cdns_pcie_enable_phy(struct cdns_pcie *pcie)
 {
 	int ret;
-	int i;
 
-	for (i = 0; i < pcie->phy_count; i++) {
-		ret = phy_init(pcie->phy[i]);
-		if (ret < 0)
-			goto err_phy;
+	ret = phy_bulk_init(pcie->phy_count, pcie->phy);
+	if (ret)
+		return ret;
 
-		ret = phy_power_on(pcie->phy[i]);
-		if (ret < 0) {
-			phy_exit(pcie->phy[i]);
-			goto err_phy;
-		}
-	}
-
-	return 0;
-
-err_phy:
-	while (--i >= 0) {
-		phy_power_off(pcie->phy[i]);
-		phy_exit(pcie->phy[i]);
-	}
+	ret = phy_bulk_power_on(pcie->phy_count, pcie->phy);
+	if (ret)
+		phy_bulk_exit(pcie->phy_count, pcie->phy);
 
 	return ret;
 }
@@ -221,10 +204,8 @@ int cdns_pcie_init_phy(struct device *dev, struct cdns_pcie *pcie)
 {
 	struct device_node *np = dev->of_node;
 	int phy_count;
-	struct phy **phy;
-	int i;
+	struct phy_bulk_data *phy;
 	int ret;
-	const char *name;
 
 	phy_count = of_property_count_strings(np, "phy-names");
 	if (phy_count < 1) {
@@ -233,31 +214,18 @@ int cdns_pcie_init_phy(struct device *dev, struct cdns_pcie *pcie)
 		return 0;
 	}
 
-	phy = devm_kcalloc(dev, phy_count, sizeof(*phy), GFP_KERNEL);
-	if (!phy)
-		return -ENOMEM;
-
-	for (i = 0; i < phy_count; i++) {
-		of_property_read_string_index(np, "phy-names", i, &name);
-		phy[i] = devm_phy_get(dev, name);
-		if (IS_ERR(phy[i])) {
-			ret = PTR_ERR(phy[i]);
-			goto err_phy;
-		}
-	}
+	phy_count = devm_phy_bulk_get_all(dev, &phy);
+	if (phy_count < 0)
+		return phy_count;
+	else if (phy_count == 0)
+		return -ENODEV;
 
 	pcie->phy_count = phy_count;
 	pcie->phy = phy;
 
 	ret =  cdns_pcie_enable_phy(pcie);
 	if (ret)
-		goto err_phy;
-
-	return 0;
-
-err_phy:
-	while (--i >= 0)
-		devm_phy_put(dev, phy[i]);
+		devm_phy_bulk_put_all(dev, phy);
 
 	return ret;
 }
diff --git a/drivers/pci/controller/cadence/pcie-cadence.h b/drivers/pci/controller/cadence/pcie-cadence.h
index 4a96e1869e53..3cde29592331 100644
--- a/drivers/pci/controller/cadence/pcie-cadence.h
+++ b/drivers/pci/controller/cadence/pcie-cadence.h
@@ -274,7 +274,7 @@ struct cdns_pcie {
 	bool			             is_rc;
 	bool				     is_hpa;
 	int			             phy_count;
-	struct phy		             **phy;
+	struct phy_bulk_data		     *phy;
 	const  struct cdns_pcie_ops          *ops;
 	const  struct cdns_plat_pcie_of_data *cdns_pcie_reg_offsets;
 	int				     max_link_speed;
-- 
2.56.1

