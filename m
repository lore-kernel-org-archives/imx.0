Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337046;
	b=UXBpVAkHtNAPU73DO7H39zXuyMC7qF9kTl7gIeaBP+rYhDdSeoLl63AnC4+FnoaylheM
	 aG8bGsbNrmp8OANU4m3v1afvAV0s72GvLAlMfaN9H+Jg6tmA7q/rNWvxGghyVBtS2Xy+N
	 Of7mJw/qPGzEzdkA+QoGSYiE1ebOw+iV+UL0yhuR4z5tRqccNejg6kLe5kuG9yMxYxNwC
	 PxJ/nTlcLESqfiYUkSCU/ugTm2spn4wYJia3C8+0ikEgqdOLdT0wTk06DyZObtrzuRMjs
	 Mkg43ougxQA6zl0kw37qn4odb2ylb0im/E4ndNWgQHXUWlfCoMLUGhVJ6qI/23BDVwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337046;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VmvR1rDz2Ubzz3MLxszFmjASvcouwmSgMMa+JJ62mFs=;
	b=sSAmhjRJp9ezCe6rc8GjuR4CWHZUJhVAiXKYa/wKGlxkNMFlqE4lL+cw/sFJRHoj9zAa
	 a9X0txKx/kSM5MRzDXwyMDXCEMruFS/gf/Txy51j+q41mi5mjERqedIYxcyWiaA8bHQ36
	 v8mtBwkWYMub0OjU1jfcykUuVNbMLEsJJq+TzglQvEl3DMVxgAIBFvHKqVm0fyeUqebVv
	 XU8tEcK8jorDSM2vkMrd1Uh/2oxtuaMX3Gnz5/FPU8PNWy/aQ93oVs+MmUn/eERxbY91y
	 /Dix4fqlZrRVuEBR7vQ9/iEvmPGdPNJW8GkcKdO4K2hw4ursEDNuZJto+91KIh30Jtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=aW01+iJj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.45
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011045.outbound.protection.outlook.com [52.101.65.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23A6606A337
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 12:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A23A6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=aW01+iJj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zy3w+VK+OmPXPRDuH35oPcTi0T9ZQHX11XuNwCs3RXVwISzlo7uKpfBPY/1JfmvjTkB07bxMZRU/ysnIQCIr5H7qdYFTw5oxyeF/Ig0ssKf7iZt6u50+vHd3QQL/agjNZDrYpqH/ZYGwRv6/Fk/wnS8gJ1gF6jaSbNvA3MGOSuQSh97yCYzsxgwKEsPKdU3xEUNwv/5cCD/gtPYmxzJGAExcA5uflwl5x+bQm4lcaZhepHNcJeEj2gcoqywwT0QFVNjirtiSwEHbpD+PD3QpzGTgce1f4wDWpYjhx+dZ6vVQl78BUp7n+r/7Fy6bfi+j2d9qHm7AE80KgDxKHZnK/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VmvR1rDz2Ubzz3MLxszFmjASvcouwmSgMMa+JJ62mFs=;
 b=pXqyp/8gdlHf9PUAWFk6aw1GAzdJxJUJr6oQjHuSKoU4ZXrC/bXqpsnPMBD1NfoHnT09NEUpncwruJFfuaE7rV7uFDCeTIUz6Q4R4qNKe3f8ccbaUq3z8AdYLbSwVnnP6aGL0bpaLbmQWAb4GagktE0s61JkzS6f1VMvvx0CBeD+pfuSpt4zkKQEMStP8jkC3QkYdYgdpK3LeBrJ6wy6j+sCvB2pV7+c0dVQNF27KpPoP+Q0wNM8Hxr7dwj6j64yJwzH92ASYqe7wUVYVd6UQ6MUtpTkMsYXawcrRrD87/8uRX/m+/xxHFMNP+Z166ZqmfcybADxfYV086jbWUn28A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VmvR1rDz2Ubzz3MLxszFmjASvcouwmSgMMa+JJ62mFs=;
 b=aW01+iJjuLqSkh0lVA+cSytNvU8/ahVNzfrok+vvqeYhDAioKK3sbBGB8qwLTasK2hOj4BH4Rx3L3PWQXMG2QWBK+gVVwxzDffaBDafUFFHuElNs2JQcY+V32FP7b/EqYTglN22ZnbHAIjrho/Iv14frQAID16V4NazoknBtsVKDe7ZiQh+LNxmHOMsZAcXiEHBIvBha6U1TxbD/jnPpjrSz1IFGVazJj3/pCAZMhw6beyJl3zoVjZxA9yyPM+ukJ8GIsD/fTNTZOmLFNHy+To9fkS+J4sY1KZimQi1GxcDmxr9DGxCX1Ea0xBesZA8hbwzUzuPnDrBf/9z34IoasQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DU2PR04MB8552.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:17:22 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:17:22 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com,
	linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v2 2/2] watchdog: imx2_wdt: Allow deferred probe
Date: Tue, 15 Dec 2026 14:17:08 +0200
Message-ID: <20261215121708.2242505-3-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215121708.2242505-1-stefan.ghetu@nxp.com>
References: <20261215121708.2242505-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS9PR06CA0404.eurprd06.prod.outlook.com
 (2603:10a6:20b:461::24) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DU2PR04MB8552:EE_
X-MS-PublicTrafficType: Email
client-request-id: d3675254-3fe3-4609-8003-2da2dfcdc352
request-id: e542b6a5-9d6a-4470-5d88-08df5aa55efd
X-MS-Office365-Filtering-Correlation-Id: e542b6a5-9d6a-4470-5d88-08df5aa55efd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|11063799006|261009221727099003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|18002099003|22082099003|261028144727099003|56012099006|261021121427099003|261026140227099003|261102123227099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+kfX1Qqkk6WZGgIKQHEwJYBiGdW6KC4HatTIe3bckMd5wZHu4Z7FTDorkKDJE7jHTgJx+vXGRevAo8EFu6EeMhgY1CEapzgEXUKFFxwZYaSe1rPPdkkSyik73U7sH/1QU1E9M83AUMUfWqeWdmQINhqK3YnFbD/MXyUh9TadcoqSVRGRrHADsmHRKjdWgBn5H9z4xp2LuWfqStIiet6btXn9Lj0bqA+D0fM8Qi5IjQVq8AvP89wwX+8MtcCnDm2DtL1MgOk97jezHfxewAcaLRi6pLJ0/kFF2ednm0nFc6VbrHJRTeT/xuE0VxncqcmnvmriA6xpkZwvFB2WLW4wLF5cJA6x71jITIOVhYXoan6zuj0htd6wOWDi1gyZMERcx+7zpDRZwez5msWjzunAw5I5uqI8nMfn8MYbg0Jx7oJX/AYoo0bjWioNS570BEsKb6vMBg74KM+tSZx6NnwDK1hAxMyUQNIr8p3ifsUJ25+eGZ7GUsH+YEqgzQ7c+XBLoqq++F/Vm9ksdH5L0jikRE765Yp5cJmQTcYnLyyKNOH1Lvk2dbHlCUp2R6gQmEwP6ja7ViGxqLPY8Fy2/KPCTeTvG0raDHmZYj3nX+vwZpcLAgSzVfFi+ZWYGWhJqzFKTZI6AD1AmscVnSkvLcuRVevFPL6oPf+NMNTP7Or9r5I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(261009221727099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(18002099003)(22082099003)(261028144727099003)(56012099006)(261021121427099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?V1Md00QcH0R6NkVE7WkEknc1p0IamBFedrBG6J+BNozos6+yKM4TKm2MVJnk?=
 =?us-ascii?Q?LxCg1SC9MoU77NLJwEtXiq9lQsflFwufsmRivliYqCnby3aE2tAlolBku974?=
 =?us-ascii?Q?wtfrD7FgVvZHTlxO32qBeOdY+lQYrB+bga5UZmNCZ0ArVhZIQvQfBmUOK3GA?=
 =?us-ascii?Q?yd4wYJK2OYBfc783AJSBVPwktD+6FFFeD0c68He7zsXczym+vDuT+/28OWk7?=
 =?us-ascii?Q?u68+rWrlckcLTsf6A9IUx+/f/U34GGKQSpm4kGnBVI6OWl+lrGPni9ujyKQy?=
 =?us-ascii?Q?vlZxResssLa/UWPQ3pLDBXGMQQsYVy3GTFYFueDQ5299IbP20owREMLoNvPI?=
 =?us-ascii?Q?857+O7gnjJWfT8w6O1PjaMbfy7xvR6aBDqfWJsgrwZrG7ezTMUu85vhXstqT?=
 =?us-ascii?Q?8/C9XdY5CDahTePLxlgaj6pW79RK8GASlWnbKJ8kEylYnA/5DjieDoEkjf9k?=
 =?us-ascii?Q?EbF05Kae5wJ/4qRG57fTTk/PLYrgdM7MuN5mDQeOA2wtHJ2Cjbn+AzNxICUA?=
 =?us-ascii?Q?BvrY+0jxLuIlFnCRU29VOw4PoTeVndOkT8s9VY6K6C2fE5Qv6fN6pLUXFo3h?=
 =?us-ascii?Q?Vq5ES8TfircB2Ttp10w7/VM9nnRr2sH/BsspvpyE9Lnx/3RITK7y82KCxwTs?=
 =?us-ascii?Q?C+dmHJHfrelEbvQe306Exn4v35Bas0tj9MR/HtrtA6FBNCuIXZh8iiQOrWIe?=
 =?us-ascii?Q?+umRpxG9+Y8bpHpVur0R+N9ykAClGoWhRHKzeza3gDMYAJiSf9qB4hbFnhUK?=
 =?us-ascii?Q?hDDhQAg6NJqmkljFgXbyprC59yuVM+BPL8U2vSvg260IACTOJBehdYJfP9tM?=
 =?us-ascii?Q?aUCSd8d3XQ9nKulw+UtjcsHn3caG0bT6cT3L4pY8gzhCEOMIy3SMGpQ7eNir?=
 =?us-ascii?Q?5CVQ4Lu22oVc2a1G6CQfpFaI8k3De14hPumezySoid9vbwhzg1iukGHsRLjV?=
 =?us-ascii?Q?4dtDevtU3Omhre1bo2zT91lQjbveQXSRhIpkPguRzvlUqEh6A0d5qS5lbtpN?=
 =?us-ascii?Q?04+3qzx7fIDLt1LDdJ8D9rFJFGUHz+xaQieE3oyY5wTmGqE9ty5skNHe8mC+?=
 =?us-ascii?Q?rAL980mKUkd7DCI0Mq1RDWEPP/qAPBD4rzgw9h0+sM97grXn8snlMmGJ+Ck9?=
 =?us-ascii?Q?zZ8AgnogIKpP0MZI/PU7etV4Uq2Daf3a00HG6nG+kE1w4BMaX/zGFsvsfUJc?=
 =?us-ascii?Q?xfbao4LB16RVIjve0gqqVr8oZPJFimCEopQhytOmEslUIrdaWbT1SL7rC03z?=
 =?us-ascii?Q?ZG1GQuF9s5UFjJBW7MO3QJeYApMwSYxC30yf5vQm8TlR8Tw6tmVDRmTCa/Dz?=
 =?us-ascii?Q?P0u1YKLpS6wThgIud7nOcaxJ8baqoSguNBkQBa3yWTROOkHGOolQw2BSjkQv?=
 =?us-ascii?Q?yQUJIYIGd4sW9Kqin9EXGSzvqEFUEdobOx1LYe5oz/+wyCFqZeBhA/z/BIWC?=
 =?us-ascii?Q?SiD96HR/xHNcGMedgWU8OyxMUrLcfCA4GNwZwHq3F6KUyxdFhGZ3IWQ9qA1L?=
 =?us-ascii?Q?5uF65DiAC7+acLaV0cKwbDh8+EuCFheKoR9hnvF5DF5VBcixvZYCAtmkprPi?=
 =?us-ascii?Q?bd7+99Rk8h6hGPsonM1ytQJd4s6s+yIap7iQylakxpN675Zhprz8si27OML2?=
 =?us-ascii?Q?E61PziReCS5BLPU+d9F8vFKZZxTP5P9IhQ/FOpz/9iYiemr6NpIly+7j2qix?=
 =?us-ascii?Q?3wWmFK+4JMWuXtkS+20B04DN4MU5Qt0ZkOcvdtIvhRqMZgVA?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e542b6a5-9d6a-4470-5d88-08df5aa55efd
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:17:22.1844
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6WL+J74xdxWH6DCSyrEf4e5jELCHtZ1/Mr1xF7QYM01iIrtifHdsUijObiCH5A41xqAB+D59dtKZ6EGXC2YdYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8552

From: Alice Guo <alice.guo@nxp.com>

The driver is registered with module_platform_driver_probe(), which
tries to probe the device only once at registration time and discards
the probe function afterwards. If a resource such as the watchdog
clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
the device is never probed again.

This is seen on i.MX8MQ when the CCM clock driver is probed after the
watchdog driver, leaving the system without a watchdog.

Switch to module_platform_driver() and drop the __init annotation from
the probe function so that deferred probing works.

Fixes: bb2fd8a844d3 ("watchdog: Driver for the watchdog timer on Freescale IMX2 (and later) processors.")
Signed-off-by: Alice Guo <alice.guo@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- Fix the Fixes tag to point to bb2fd8a844d3 (Sashiko, Guenter).

 drivers/watchdog/imx2_wdt.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 5edb9ef8c7cd6..a720362ab4fe5 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -264,7 +264,7 @@ static void imx2_wdt_action(void *data)
 	clk_disable_unprepare(data);
 }
 
-static int __init imx2_wdt_probe(struct platform_device *pdev)
+static int imx2_wdt_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct imx2_wdt_device *wdev;
@@ -472,6 +472,7 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
 
 static struct platform_driver imx2_wdt_driver = {
+	.probe		= imx2_wdt_probe,
 	.shutdown	= imx2_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
@@ -480,7 +481,7 @@ static struct platform_driver imx2_wdt_driver = {
 	},
 };
 
-module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
+module_platform_driver(imx2_wdt_driver);
 
 MODULE_AUTHOR("Wolfram Sang");
 MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");
-- 
2.53.0

