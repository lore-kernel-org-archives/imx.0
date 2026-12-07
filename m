Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608245;
	b=IpaVhTahisY/8x4z3vsPpkUYgg/4IpWWOBNmpL5HnnplSI/VflYSO/MNndAmWqUswcyM
	 MnG1r6kiQtfjEjEvvkVNg7bmBogSdxEsIOcsplDntpU32RZU0hcTtUnY3bGR6bTd6rJRf
	 3IxBxVeyTFqnVboz6oiTkrFOx6pChCCUMYdB85R0ZzM89s5CnhW08yt87iiQp0o3vu4aj
	 QewOHSNne0bhkDHCXWaYgOK7DhD9eUGpPSYQ+g6vV9+zHZMx/tBCTNv4iSZLiTJKQqEEf
	 cPOuT5QyYrarD+MgqbbJj+q1oR2j+wGvY/DPUoFGogMdJFckX2TgsL6WQAUV4TvyNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608245;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=rDsRo+PxPSDviredHWH1qs1Ugcqe4OV/XxagElsqLFbtWPgWsHVVRsXxHpjXw1vyM9s0
	 W822+r9QtDgb4zP43PQKspIj/dMQ0NfVvyMhVWQ/QUqD29SGYbScNwzInmjWT056Bo4u6
	 tbSbn65dAUob4EunYtLHXcl+3oRfX/pYi0GKv/NEIsONyxBWvV9x7Fju2wjWkbI5s423r
	 2puFCbxcGI7vQhM5bz2DNMu4Xvq+YuPUMFMZOXBwQ29vUtfYH0iT3L7p3s+y8QLMrSn26
	 d8ZoqZXnU5xn9sZFEx+2/CF+hJjdIt3GoHOPjpRjaufP2+1MNtPs10UP+Qw77kd920A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31414606A334
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 01:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31414606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=LVXx3qOzDARACrfn2omyuPKjzNtZxNtTHKzuis2Wa6eUsNiL5d6W3Dh0lG19z/VCi+GU3X
	FqXIvPqHks+6zM0kg8mDPjmRyQYJRxyDui1inOdQJG+lVZjPcEU5pL/FBPF6YHSulivJS8
	edzwgLSaLb3ejuhMOgdV/8rOxcpTWsc=
X-MC-Rep: binary re single
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-636-QLxaJzllNbiDTEPE3flQsA-1; Mon, 7 Dec 2026 01:50:42 +0000
X-MC-Unique: QLxaJzllNbiDTEPE3flQsA-1
X-Mimecast-MFC-AGG-ID: QLxaJzllNbiDTEPE3flQsA_1796608242
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so273240685a.3
        for <imx@lists.linux.dev>; Sun, 06 Dec 2026 17:50:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608242; x=1797213042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
        b=C/xEIr2yqRcdzpfsD7+I0zZ9Pnwgxz1nu9oahry2DaUDMEHslxHa90pSxlnUTxqz23
         HKgAWBXB3TkUdCK9rpwlk2v1vv/5I4NH2zasx57LQTTH3oS8r+4B0MdgvCu/dQdwcCyJ
         P7zzwmMCcwqGNaipc60GeCFbcnHxDVvZpUl368YPP1KGo7SXueUbZJRSJhNoZQuxPxYa
         2IpgSJ+tjEYZwrJkNkMtdNh2oMQUrnt/UB9Sv0noa2J/ObGAp+dObuGLn62vTo85hRUY
         MvTCisbxGrsAFE8a21fonQ/HNaJXuJ4MS7Y87RMnX+rtvvoEzBsTHGoaAuj7+NXHcp0o
         kwsw==
X-Forwarded-Encrypted: i=1; AL+hErGVsCwY0a6YTcaETA0SzbWzqkEPxiqiEIsccun5uUvakuk4nzh1syflW/fhY5Hx0X5xKz4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/1Dz33stF822h6NkQ5yVwkwc/5p7577cZcrosZA9LbInAQYP02
	CP609WRauEwrW3Biqef5+lQrsnhfboAuX7aYFAEuZNMYNGN68tROzjeuLWmvhKynSHHsHTq6Ylf
	u8iUf5X8BXKaaKst99yxybM08bDrfWDhNtXILSleT/Z+NQexXTILUKA==
X-Gm-Gg: AZFdTZdpT04TtoibTM8+mgl3E4n6zj2dRw73464Rve5ATGNFHnehasGssGWArwWvGSx
	KUlpARX/YR8L5xAgVHOthqy2TStI7qNil/IkH+aeZxL8wVpQzkTDH+xZRTAY2ATX1ONDCOwowVY
	eP4xD+YAk+9aoeovCPCMqzGCGrhrDK1wyQjGqznemA3+1KdGzDBiWumKDQw3Wk73vzPJ9+DAmDe
	qQpSQESP6VG5T5RfHzP174z6M2l0VxfMT+9/6G75qyzPrUXkbTry/kT8BM72IyHOF85vDycr5dW
	NG+7R7P1dPwTn/0cPcZC/0Tpl+h0AJvo9sT4gwhgFrumUJeOz/Toa8LTHTc5f9n+lVCAnJw1oPG
	umA1WdEDGgWKZAWswpfDCv747YraCTPdL00day/uRojVu75H8OQzzdWKOWen85C7YkmRghfD/ku
	zxPiVvrUhsN9XHOzr/9g/trd2Uag9VN7VUR8O2afE9360sU7YjpkvsOGuH
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386382985a.20.1796608241973;
        Sun, 06 Dec 2026 17:50:41 -0800 (PST)
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386381985a.20.1796608241497;
        Sun, 06 Dec 2026 17:50:41 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:40 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:37 -0500
Subject: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3428; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=xrWBZXfoyjbD1oK5y04fQonlH6Uh78aUN4QC68b3dhk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5+vZAXJN/51VezWWLvCb+QAzHal+59snQ/wNSvx
 Phze7loRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNJYWZk2NBcse4sX2mayqoj
 FRtihQ2k70tIel6w22Wrs3dr8oGaSEaGza/TVu/aycj0guPouwOv9Y3fOnGuFyy4FLgp6TUTl7s
 cBwA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: r7IMACK029s4Ce3FilfBr-WyM8e9fNd1TZw7qchW_yw_1796608242
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

A single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core
only allows a single sync_state callback per device. At the 2026 Linux
Plumbers Conference in Prague, the discussion settled on rather than
having each framework install its own (mutually exclusive) callback,
the clk, icc and genpd subsystems all install this one shared callback.
Because they install the same function pointer, there is no collision,
and every relevant framework gets a chance to run its sync_state
handling once all consumers of dev have probed.

Link: https://lpc.events/event/20/contributions/2504/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
 include/linux/device.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d4a0..3d35becbc076 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -11,12 +11,14 @@
 #include <linux/acpi.h>
 #include <linux/blkdev.h>
 #include <linux/cleanup.h>
+#include <linux/clk.h>
 #include <linux/cpufreq.h>
 #include <linux/device.h>
 #include <linux/dma-map-ops.h> /* for dma_default_coherent */
 #include <linux/err.h>
 #include <linux/fwnode.h>
 #include <linux/init.h>
+#include <linux/interconnect-provider.h>
 #include <linux/kdev_t.h>
 #include <linux/kstrtox.h>
 #include <linux/module.h>
@@ -25,6 +27,7 @@
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/signal.h>
@@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(device_initialize);
 
+/**
+ * dev_shared_sync_state - shared sync_state callback for multi-resource devices
+ * @dev: device whose consumers have all probed
+ *
+ * A single device node can be a provider for several kinds of resources at
+ * once (clocks, interconnects, power domains, ...), but the driver core only
+ * allows a single sync_state callback per device.  Rather than have each
+ * framework install its own (mutually exclusive) callback, the clk, icc and
+ * genpd subsystems all install this one shared callback via
+ * dev_set_drv_sync_state().  Because they install the same function pointer,
+ * there is no collision, and every relevant framework gets a chance to run its
+ * sync_state handling once all consumers of @dev have probed.
+ */
+void dev_shared_sync_state(struct device *dev)
+{
+#if IS_ENABLED(CONFIG_COMMON_CLK)
+	clk_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_INTERCONNECT)
+	icc_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
+	genpd_sync_state(dev);
+#endif
+}
+EXPORT_SYMBOL_GPL(dev_shared_sync_state);
+
 struct kobject *virtual_device_parent(void)
 {
 	static struct kobject *virtual_dir = NULL;
diff --git a/include/linux/device.h b/include/linux/device.h
index 429e39f647cf..6303c99763ba 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct device *dev,
 	return 0;
 }
 
+void dev_shared_sync_state(struct device *dev);
+
 static inline void dev_set_removable(struct device *dev,
 				     enum device_removable removable)
 {

-- 
2.56.1

