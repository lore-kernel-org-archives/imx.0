Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608255;
	b=lpkn5bpQqjAcsRpfDIBC4AwRDEUcf0gEVx18uOONKf12lcCvPzWp+lZ/pYZqMY8sSSRs
	 TMIgvKBHDA0CkY7ItgdSHSjz5lnSCFx9XpD/V2rsWiNLKdji3gxZx7mx8V8cqwDu/WBmU
	 Awn2U/OWVDx5iFkCjjFFuRta/aBDkpg2CS5lV2iIZ0aKY5Tj9j074M5MemNBACMX46qX1
	 6k8G78e9NeKZZwckN5930xK/W7AibZ3OaDWe36XcTMSYLcjLGJjgQx4RSEcuHfS/UH8U2
	 xKgEu52Va3yxb07kj+t2MHUEw8sWHs0kDJ7PwbLeCLaxP07johkkRmuHSqlpH0SqhBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608255;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=iEId/IWOZQVY62r0T0CVJddloCOd3MZlY/6W/AKNFhZzCJZnRLVcPH8jkQHInx1NK9l0
	 1p+9AJxurCoMSxP1r8g7TGs5yMxHn303I1a9L8l26k0HdPQRQzMsVW1bEgXuB+9C5Fspm
	 diDC6C0AvfpYqMM6/9AXZAI8VsP5FqvA7UO1sYCaleJRcqyU5svU2AID/givc/YLtYlRZ
	 0iKpYXgKw5MZL1/CUdcs/Mm5QUPCU77r1Z5kG2/7jwxOx8kt79qtxabqA7N+BiIrjpSSv
	 rrlUgrLYF38JK6BLJJaq3GbG44QxpX0Kf9JL+hUfIg13UB8gX5ie1qwBokCb/yfDxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7pSPlWr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18756606A321
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 01:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18756606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7pSPlWr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=N7pSPlWriTnGCdWsNgDOuttDTejzMMof5PC5sp7mAuved9vVY28uoBURL3LoIhrLSJUnhw
	fCZLJVNYX+/FPQwCM4k7bem0EWAHsDo6VtSs4gupSNphil4G6G2t6JjUyiay/Ue4SG37Qo
	xzoSdpVCYiFIRM7VuE2F6q7P4NDm+D4=
X-MC-Rep: binary re single
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-620-bfP5WvTPPI-9jnDugWD9Wg-1; Mon, 7 Dec 2026 01:50:52 +0000
X-MC-Unique: bfP5WvTPPI-9jnDugWD9Wg-1
X-Mimecast-MFC-AGG-ID: bfP5WvTPPI-9jnDugWD9Wg_1796608252
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94975041698so888722885a.0
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608252; x=1797213052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
        b=zdMEVn4m/BzdY61rVg6ovo0LgidYpLTvqBf4UES1B9kwnEl9PrfEEKdKVqUlDvHMHl
         uyybRUSLJvX4YjQ1pxpEDQWb92JkhLM04klJxHvACCaQtfaPyrRURPRvzQ8PHxL4WB0D
         j34vhseZ+vPfgKbm1IA6tV3VnSsIx71ij1lQNuxBWPRvCbVXO/8UUYRDxc8WTRqEkRo5
         mTjjM3lo3QDZiVMGUMrlrdsz+y1K+5Pz7d+ZLhm+riaDzQfPHbbTcAGecZscsNhJ+ZjF
         iDi7/vC7SNPXbe7atAPWkySgngrMUU3CqsY+m629QlHwt1/fayZsjEfr+qYKTet/FIF+
         0WSA==
X-Forwarded-Encrypted: i=1; AL+hErHvyRfoqvVcizK+5aNTJf3cq5PhcZRx6HNq9cweZi9rymV1E+mQQtmh9iNYCOO25XF3EO0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8y1mkNXosOeDBoN8WUH43b+hQNxkByevpsBhX29Er50Om3AYMJ
	gBMI/49DQ0HTHNQH0qcZB5kcCodULGIM9b5F9aeNmqsPtRxtf3X7BY6BATLC0ya7KEe9CiFWPIq
	lumfJ93l1ri2at9esfnRlJY4x8QjY3hidu75/79E2DKic0fi04qkO4Q==
X-Gm-Gg: AZFdTZczRqYm7UX1AS8vOawHN/B1Wz7rbfHnJRmRB5AEgL8UgaDpBnmRq1OjS79uKJi
	9sj2HoJcBIZToPTOz1++KX4/Qp8K7TUTxPhDhR0e2YgQawryPAahxWC+UOAZ2/CgmLzun/xNMP5
	upzujN/1cKcsdHv/CL7U7F9z/V4n8u7Nnccn4FjB+BnfMd+FDUE31TaobJm4W52cBEVqjUeWRs6
	wmKF1numjtmLwF+JwWot+7HsDwBgdm34+R3s3t66JX3VFsM8Ao8dIMWfzhw4/e3lvd+ZGdROOtR
	82XrHlQ4stNu/ZU22vYZONaviOGpCKt6pr8l4ySJHW3uWbttIXAJnIxn6zOu+e3/7U2omoVQZ9J
	VeVJcB99c7L6sZjC2XbZqSsvnXRY1AJtV0OFDWb2x6zlEnIhtcCjEXp2L41/OnnlF63kVa0xsLN
	bm0nP0sUiK91C87bBzmqJpOlPHhAYZnHonc4InFf3109eeS6ocm2zQuUxo
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801602385a.16.1796608252099;
        Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801597685a.16.1796608251634;
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:40 -0500
Subject: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1510; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=uzMHl5MZyKtxr8gPOgJr2tVyJj0W4Jbqx/CGS2v45oA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK7/ufFkmQZzsfiibaWbGtV3WG6u/37k9ayZq24cP
 8qV+fZ6eEcpC4MYF4OsmCLLklyjgojUVbb37miywMxhZQIZwsDFKQATKfZgZHjXsvTvBwFTTXtj
 vVmzbd5GeS18cPGT86efVYr9S1iv8QYwMsya5XZ9NfPbhP+fHRoYZ7HVTzynnHhGPe9dBec9P/a
 lkVwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vjUq8atsApfHKoOoUZBc0EAlHj240cbndkOXdz_WKD4_1796608252
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Set in the core pmdomain framework a sync_state callback of
dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
drivers once all consumers of that device have probed.

dev_shared_sync_state() is used instead of genpd_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index fb40827895df..737ee89f849b 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node *np,
 		genpd->sync_state = GENPD_SYNC_STATE_SIMPLE;
 		device_set_node(&genpd->dev, fwnode);
 	} else {
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 	}
 
 	put_device(dev);
@@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_node *np,
 	if (!dev)
 		sync_state = true;
 	else
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 
 	put_device(dev);
 

-- 
2.56.1

