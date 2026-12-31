Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798722517;
	b=o25cDFD5KYo4XGMZHCr8UNbTGaF4PzHSMsZSD33/pqJ4aKaeXsjaCYmSJbtCUxaDTNVs
	 vGKe/td14nNBegGRilSky9c7OglacYHqBY2yrjqYkdgh3sEisk2V9mggJnhFGWYvFjWYD
	 +YUNyMt62NWIeftL7CXQVZxBjCkYCKuVQi2om4zD/JtJr09AA4cgc3kJTvD/3UmAbO5ou
	 LOFWl8cyT2fy+Em8d6N07he+qteyrTASd/DneFxEnrAmQVsGzRDZ3TMS8oHm4JV2EABgX
	 uicMp57YRJguRNY8wAASleA7JC5prS/kRgmu5/m3j1W7wM3F6mx0qK0gaOKDnuRIEOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722517;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=;
	b=NjMAu6sgGiXINfQ+e+fx09Nb1XYSX7qlpRSLNeT4iEDNPQoFJJopwAzjZ/Yekv70Eb83
	 MsolJ7av5RfhcJgz5XSFj2XQjUpSFygQoxGtqa9uzFA5sYpK/yhxw3InBeOzAp/J8KcCA
	 kPg5RdOGFxWGeG2jrfKP6a7MOOPlK4QKpDmu7TinIBOKiXNAhabi01qf7/tI+ODPEFvfD
	 7pueKDIWsvp884JvTzICuxyujoG4vrqfPOYbOREg3TLMlCbz/CYD5ilqmrsNBr5TZh4P0
	 Vo/OjVujghvLLBkO4GR+o5PDQ5l5y/tKPkJWtzAgrC+gLOkfCclXlMfJYiFHjdBbITA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=C0RgdxeI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.49
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013049.outbound.protection.outlook.com [52.101.83.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7102D606A31F
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 13:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7102D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=C0RgdxeI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jVCYBuQa1cJ0gVkoXmYaxt5kK3erSeFNtUTSj5B9UDasho9ejG4+gvz4SJk9p7nJwPp8CLLCQR1mvuynRWj3Bt7cM77oE1iPajABzoUuED+iB9Ffm5yfIfarteYTDf74SmdPEjw8gXYy2pdFwGvx9C38s8MCV1G61Qnvifo81UCzHsfwhPIUcnqqLZI+O5cqfW5XBgMAoygrj9fduvos2w8QKPjdsqdmIc3m2YOMRM2XQJcc7ivlL+GyKZfEwdv3c5kA9G2Ff3qOe+9aUjgVtb623SBAt/O4dTrHOEliEdSuZuT/+5Vv1fAu+VMypRQZwRDkpB2JYhT1oh+o2gaKKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=;
 b=UF8QdKKUTW9yhI1yZZMvFX/S7WxJEr0xhXg2gBZB7/yvZ/i+Lxtn3U+sDf8Xg1NR6FsNdMPmkmmBo2mE55lr+kNwLAjw8wR23bn3+jNIhXE5Upyh3KFgv16wMEmQVaUzr1oxGiwAl2B9lml8phpls/uRxjcmhlMvJ3tfgzo+hlesy3zCddTVL4FRcc59e9k3TdHGVuRC2JdxhuKXc9N20p6GrYnMa0Zeoe2ZVrNwsuHD350RhJtqZupSooHS+2PBZATlmP6MS/HTcyE+pSXtT+xZ3g7a4v6SswLOSv/JCrQBoCQSjL5bD/Itz3kgQijtGrcKbxcFNp4R2VEETvW/kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.linux.dev
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=;
 b=C0RgdxeI9y+Ul/lDPvGC9rSvfH7dbo6BGJUeicpuHkp7hhCClGF11+Rf8JWe7410PyqRzEDV6Yajm4xFmPw5ZwXZnKotcT1xXOHGviJOGwSji3hHnxklhmKub7pBQqFN6juhMDYQD5JAkiP6LAWT/l+zSvPPlOZp6bXoiNCTzt4=
Received: from CPBP307CA0022.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::11) by
 AM9PR06MB7937.eurprd06.prod.outlook.com (2603:10a6:20b:3a8::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 13:08:30 +0000
Received: from CPH1EPF00000530.eurprd05.prod.outlook.com
 (2603:10a6:380:2:cafe::7d) by CPBP307CA0022.outlook.office365.com
 (2603:10a6:380:2::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Thu,
 31 Dec 2026 13:08:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 CPH1EPF00000530.mail.protection.outlook.com (10.167.241.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 13:08:28 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Thu, 31 Dec 2026 14:08:28 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] watchdog: imx2_wdt: Keep the configured timeout over deep suspend
Date: Thu, 31 Dec 2026 13:08:28 +0000
Message-ID: <20261231130828.3643484-1-johannes.schneider@leica-geosystems.com>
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
X-OriginalArrivalTime: 31 Dec 2026 13:08:28.0552 (UTC) FILETIME=[06F62880:01DD9928]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000530:EE_|AM9PR06MB7937:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 837f42e4-9b25-4a82-63f3-08df673f2995
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|261223233116899003|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	LncH0O2oiVON88yP4yI57G0ueLRUEWaMOnlkCCJxSRZcD6lZ3/Vh6k1lnBzLiJ/BaqKrCwCqBhkK3FOuCj0gzl41eDpRFhvjWy/KMaU7NUZG/igPWqqC9T0xNq9dKD3QnoiU5r0TsTGT/scynO2MDqG6XnmZlL5D9lhYd7ZFiPo4/P6OHRAD8kE69+NP0HcqLDrHsI/oIm8wvjDAdwXHTmMsHHgzStb/JYdLOK6NW/0eK1MQseWJdVex1Bdevrv9MQyoXsHYXgCjyf3ta1STze8UEN3juVZDS6stVPKOfa9NrrblACIYd3xyQv+94rVWu/6nU4p+JQNuYIjCpTAQhIAibfF9NzA9StrKEgKU0JAadefUcY+wl6FbsdCyITYfAW/YFaheRlCgOMTv5lALuUUeHU4kaU33JsnFxb0nOwriJGW9ax+ze9LAZw70JSISh2K+C4P0ggc/OUf8Efjn0qfkt/seywLPGxZSYqkUQ7EloRcFZgaHQMBGPZVt9A4c6emD2MKzAKK4jR+XDW4oj2zBU5hOHEzYyW5cfN9UicuM3h1o7UE3t8vUHs07gBXNKnrA3FSDj3WMPU6FJ5/4C8CM7cHCS3U986bqFWJdLi8ZrgPfh7RLhJpaY4hjX20u5ej822NitRCj/SF3UDA98QSDTBe59k94/7QSdcjwZwf0OGR1fTxETM+bS5eUG0/Xtp4Skj1Lj553f2C6aUmYyg==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(261223233116899003)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MWTAbDsjqyr2hI3Kw1wroJ0ZEG30eTqniACvqdX5y56ag1DUIT8dqm7UA7br0YUNDOeG/9MSXakJX84JmM//XHgp3Ap/aHvCbnOppgKiYHIbesS2GBPBZ/PQWgvqDZ0/ohYGPmh9u4PCjiivAINQTgE/tVlotMKxkrxKtRthHTvL0fjmkfriXsPTEPdIyq6zF0/aOzAXGGCz4YjAmcbDP4aut2OteyiiyJ/qYhA0lI9QDmFT4qIb+Wx9+Wg3BcmhzivmBeVm74Tr0pJh8srEfdKd0/6jJ7/zef3eQee3YzKo/8HFP1o+FMIYj/G3lMmP3fm70ZthHxcSWO78X9n2Gbn16IXOiMOEeZkXK1W5VX7VYivlq39JcqSf8IU+vFyMkaHAP5VojNYFHvP+Jbubip9RIlywKh2sZ17VLAiQyyFe00QHgGSi33nocOwjdVbb
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 13:08:28.7718
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 837f42e4-9b25-4a82-63f3-08df673f2995
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000530.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR06MB7937

imx2_wdt_suspend() always sets the hardware maximum of 128 s. When the
system hangs while it suspends or resumes, the watchdog resets it only
after more than two minutes, whatever timeout user space configured.

The maximum is needed where the counter runs on while the system
sleeps. With WCR.WDZST set it stands still in deep suspend, so there the
timeout has to cover only the time the system is awake between the
suspend and the resume callback.

Use the configured timeout for suspend-to-RAM if WDZST is set. Keep the
maximum for suspend-to-idle, where WDZST does not stop the counter, for
hibernation, and where the bootloader started the watchdog without
WDZST, which is write-once.

On an i.MX8MP with a 30 s timeout, a forced hang in suspend is now
reset after 31 to 34 s instead of 130 to 143 s, and 20 suspend cycles
with a 60 s wakeup alarm complete without a reset.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
Tested on an i.MX8MP on 7.3 with this patch applied. The v7.4 version is
only compile-tested, with and without CONFIG_SUSPEND. Other SoCs and
suspend-to-idle are not tested.

The hang was forced: a network transmit with the MAC clocks off. The
figures are the time from the last kernel message to the next kernel
start, for five hangs in suspend with the patch and three without.

Claude (claude-opus-5-6) wrote the code and the changelog and helped with
the tests.

 drivers/watchdog/imx2_wdt.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 8ab25505b69f..7f6618244b93 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -30,6 +30,7 @@
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/stringify.h>
+#include <linux/suspend.h>
 #include <linux/watchdog.h>
 
 #define DRIVER_NAME "imx2-wdt"
@@ -382,6 +383,21 @@ static void imx2_wdt_shutdown(struct platform_device *pdev)
 	}
 }
 
+/* The counter must not expire while the system sleeps */
+static unsigned int imx2_wdt_suspend_timeout(struct watchdog_device *wdog)
+{
+	struct imx2_wdt_device *wdev = watchdog_get_drvdata(wdog);
+	u32 val;
+
+	regmap_read(wdev->regmap, IMX2_WDT_WCR, &val);
+
+	if (pm_suspend_target_state == PM_SUSPEND_MEM &&
+	    (val & IMX2_WDT_WCR_WDZST))
+		return min(wdog->timeout, IMX2_WDT_MAX_TIME);
+
+	return IMX2_WDT_MAX_TIME;
+}
+
 /* Disable watchdog if it is active or non-active but still running */
 static int imx2_wdt_suspend(struct device *dev)
 {
@@ -394,7 +410,7 @@ static int imx2_wdt_suspend(struct device *dev)
 		 * Don't update wdog->timeout, we'll restore the current value
 		 * during resume.
 		 */
-		__imx2_wdt_set_timeout(wdog, IMX2_WDT_MAX_TIME);
+		__imx2_wdt_set_timeout(wdog, imx2_wdt_suspend_timeout(wdog));
 		imx2_wdt_ping(wdog);
 	}
 
-- 
2.53.0

