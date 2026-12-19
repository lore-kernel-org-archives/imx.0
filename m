Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666744;
	b=DBB81hYiNDTxLiIv1vDzjCyqzPbI6Q0fQwuS0AaU5To9KBMLXNcSRY0PQUhPfLGXEGux
	 /KS0yqxLBHvcRluDRkslx0slg8eKFYOvefLje2zEff3taE5YcMtOBBN2xpwpxzhp6/6ab
	 jEZPqpeF24tAMuPe8O9hh2dGzgo/A2DbGsAKLLMpVGFVEgK5I9Q2E/oPDKY6kfxf4kkT3
	 nuLfB9w6VpuUW8GjutrMlXcptORdIQ1xT9EQWGiSpmqhWZ4J2i/a90IAkHNGgdi/hI9oz
	 or1kpYapfA0VG+YrxWsGu0QcBwSc8YsGNVnpZ54z3eBBHhUEZX5Q5f3WusjM/2lMUqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666744;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RWmeykbmD/Exg70DbskPdsCG5ktLEeJzrnflsXnXFV4=;
	b=c6qDlEBiZTNgKhdB7nFJk73/pmh6JfKcnV6pHIo8dKyLLPz5gWpFQ92BllMyVQOI4g1V
	 u7Vp+SUJq3qMFodowETAJgT2afj5dGz6oPXYRK0YEXs9FYXP06n1WjosOvATjrZjCY5wg
	 SoZ1eU/mw9gykeQyQFoQgA4TzX5HVILuPEo59k140j3eunpE4jIQqEXe2fXx4sOCGDhZh
	 0Vqf1bEasRrnSpHscoAr1tKQYy520+AcWRf859q+pESDRQ8Zh7QeRnlPaeIm1oLET5M4F
	 tx+uG2/S26ai9oMTzsMCzua/zoKdKJTLQ5Z/0YHFEg35R199ifB4X8wumvpgzp6mULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=NhpTAhLP;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B74606A32F
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 07:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=NhpTAhLP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797666734; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RWmeykbmD/Exg70DbskPdsCG5ktLEeJzrnflsXnXFV4=;
	b=NhpTAhLP+ZfVf5YAiWPwHfibTWuq2UMSkli+SIJV1jvY8Y38YdIleAt6LDy56Wdb1tjjw6sbEefuhxFYq6/U2TN2++Krbo8IOY6p+n10SJoDHbaRbrmA1wqDx5Y+BFVl7+SM9oRKUMre4W0EhWVsN+EvqhLeYasKkQxDO5qqUk4=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.696177-0.0122956-0.291527;FP=10380776729856458392|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kRTQmH7_1797666732;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRTQmH7_1797666732 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 15:52:13 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH] firmware: imx: sm-misc: bound the reset reason index from the firmware
Date: Sat, 19 Dec 2026 15:52:12 +0800
Message-ID: <20261219075212.1046407-1-liuc63@xiaopeng.com>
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

scmi_imx_misc_get_reason() prints the name of the reset reason that the
firmware reports:

    rst = (const char **)of_machine_get_match_data(allowlist);
    ...
    dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
             system ? "SYS" : "LM", rst[boot.reason],

The reason is an eight bit value that comes from the secure firmware, and
the two tables behind the match data have 32 entries each, one per reason
that the SoC defines.  A reason value of 32 or above reads the name past
the end of the table, up to 224 entries beyond it.

Keep the size of the table next to the table itself, and report a reason
that does not fit as unknown.

Fixes: c17216c1a922 ("firmware: imx: sm-misc: Print boot/shutdown reasons")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/firmware/imx/sm-misc.c | 45 +++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/drivers/firmware/imx/sm-misc.c b/drivers/firmware/imx/sm-misc.c
index fb8d7bdb5b08..af210cd238f0 100644
--- a/drivers/firmware/imx/sm-misc.c
+++ b/drivers/firmware/imx/sm-misc.c
@@ -34,10 +34,25 @@ static const char * const rst_imx94[] = {
 	"sm_err", "fusa_sreco", "pmic", "unused", "unused", "unused", "por",
 };
 
+struct rst_reason_map {
+	const char * const *names;
+	size_t count;
+};
+
+static const struct rst_reason_map rst_imx95_map = {
+	.names = rst_imx95,
+	.count = ARRAY_SIZE(rst_imx95),
+};
+
+static const struct rst_reason_map rst_imx94_map = {
+	.names = rst_imx94,
+	.count = ARRAY_SIZE(rst_imx94),
+};
+
 static const struct of_device_id allowlist[] = {
-	{ .compatible = "fsl,imx952", .data = rst_imx95 },
-	{ .compatible = "fsl,imx95", .data = rst_imx95 },
-	{ .compatible = "fsl,imx94", .data = rst_imx94 },
+	{ .compatible = "fsl,imx952", .data = &rst_imx95_map },
+	{ .compatible = "fsl,imx95", .data = &rst_imx95_map },
+	{ .compatible = "fsl,imx94", .data = &rst_imx94_map },
 	{ /* Sentinel */ }
 };
 
@@ -101,28 +116,38 @@ static void scmi_imx_misc_put(void *p)
 	debugfs_remove((struct dentry *)p);
 }
 
+static const char *rst_reason_name(const struct rst_reason_map *rst, u8 reason)
+{
+	if (reason >= rst->count)
+		return "unknown";
+
+	return rst->names[reason];
+}
+
 static int scmi_imx_misc_get_reason(struct scmi_device *sdev)
 {
 	struct scmi_imx_misc_reset_reason boot, shutdown;
-	const char **rst;
+	const struct rst_reason_map *rst;
 	bool system = true;
 	int ret;
 
 	if (!of_machine_device_match(allowlist))
 		return 0;
 
-	rst = (const char **)of_machine_get_match_data(allowlist);
+	rst = (const struct rst_reason_map *)of_machine_get_match_data(allowlist);
 
 	ret = imx_misc_ctrl_ops->misc_reset_reason(ph, system, &boot, &shutdown, NULL);
 	if (!ret) {
 		if (boot.valid)
 			dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[boot.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, boot.reason),
 				 boot.orig_valid ? boot.origin : -1,
 				 boot.err_valid ? boot.errid : -1);
 		if (shutdown.valid)
 			dev_info(&sdev->dev, "%s shutdown reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[shutdown.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, shutdown.reason),
 				 shutdown.orig_valid ? shutdown.origin : -1,
 				 shutdown.err_valid ? shutdown.errid : -1);
 	} else {
@@ -134,12 +159,14 @@ static int scmi_imx_misc_get_reason(struct scmi_device *sdev)
 	if (!ret) {
 		if (boot.valid)
 			dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[boot.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, boot.reason),
 				 boot.orig_valid ? boot.origin : -1,
 				 boot.err_valid ? boot.errid : -1);
 		if (shutdown.valid)
 			dev_info(&sdev->dev, "%s shutdown reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[shutdown.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, shutdown.reason),
 				 shutdown.orig_valid ? shutdown.origin : -1,
 				 shutdown.err_valid ? shutdown.errid : -1);
 	} else {
-- 
2.50.1

