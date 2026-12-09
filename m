Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796803979;
	b=zTNc+UWcP4aq8g3qFOXUubac/YokedO1kW40BF41AXmWKJ2mqpqktnEeKaOzRSXYsn3c
	 s4NxFI/Nr4Jyf06F0vQlEIdN7RH7I1o/qfKD9SFcr1UskFzaoDKXzPyX017XNt34YhvBT
	 5zWjY9i4jamEni+jVI99FKfAZAIq8BcCPKEg3jPPe8nQPsPGnSkeZfII2TMw4UkWGun6S
	 HMtqyMfwazPE68U4gRWgQDwWr7Nd/tivGmWHBhDu7Mw9VYPxmOifVGwbodjQAAscukccU
	 diOFY5ecS9SZ+0n+r7ZWTEHHeZcfr+pGaV83KQoAmBnKAQam25+PY28WBjjjq5m/C/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803979;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=F/bgtGnnHmWbOqjqsl4stubsunwDFc2pdIdO8rKnyi8=;
	b=JKmAwv6hGcllBJkKMvdrdKDaFOGhE3meUCzeW9xTH7uw49ZwxKnSK5ybhx1WU0HuzIRQ
	 KQyaWLz9BMF3uFt2mkSoFiSsFSfDHs6RtFfOPKrnmXXucmAi1fTh6+GqyaSlvF0AYMtFj
	 6QFdSlHtEkSuXviXuhe0PQkrLbuvMe4ndh+E7yVm4YEtCmCspWFShvztW1p4dd1+fLyJw
	 O/pnhTMKdg3DOzistBWR+zqKD0G6KbwvCziGvaYGhTQFET6L6Oabby4zZxsuu2fPIYIJO
	 9Wbju+O158pjv7Ahb3tt4PYRPFyAUvVIV6BJBblUqp5qlaMWvU0E6rhpKsOwsoWveig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JZjID0Y+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.28
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013028.outbound.protection.outlook.com [52.101.72.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C01606A681
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 08:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C01606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JZjID0Y+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g6MK+Y4H1b99QOKeGjXZcLTLvQJ/ERtoiQZefzDLKdj82Eicqs1/yJvftEFxJVb0AUNPudj4jrvaazjT00KlxGBqgWLWQv4fE0rQV4zEP2tLgCQZ7bCMG286VgvFz9x9gAuUkoIl6xZKiH/ha6TSBk0O2UqaXEwn5OJe0C8vezt+6+Wxi7LmeSzFVWXB2R8WYLYmkQQlaNwR98+gFD/R8l1HDBUkwQAP7wyDd0WKC6V+y1hfCeAJd0g4yUeqAV/iv/x2ciiUblla/aYYLPGF99d2PRrWY0VNfkQqxY7RCeA5X0wlHt4dnUw9EOYH8rXHWyENRNSLCyz41SpAY53oxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/bgtGnnHmWbOqjqsl4stubsunwDFc2pdIdO8rKnyi8=;
 b=iDCXHF+Fv0b25SH3rNS5AIW20zwcLlaW2COhKxEFDqzibDn1URyAT1p0SVar2zJHiVVRJnfb2tY5zFn1CRsSOPeFZQDPVufKucqBuP1jzTD4cm9MbWHzrzlInIiDHdXzqgsILvxGalx4Ia06HA5f6c7BEfZnZAPaCefi1rjvexrDBTC9qDEzMQle5OYUBatxV+26Izb3o/Jt+FbMgNO7I3PrSpUL+sAOkS1OlCb1hkgpHyIk6cTuF42XEhoJdZhoTJrQBLRBlmO6GUJIY/gLXmr9tqY+TobCLuD8in5jLW2lAmPHa3HzuxVSelbr9qsX3MwJ7Uvbv67xlVZcB9I+og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/bgtGnnHmWbOqjqsl4stubsunwDFc2pdIdO8rKnyi8=;
 b=JZjID0Y+40X9XislLfCX+NfGwr+Ecv2yZfzUwv05ihh3OuhcV3akBNLUGPI8SfwxenqiRzF/aGsArdyeGzX0dj/zjTl2HGjWU4rmdruf89dQmVBxxuxqCvHqFhG6mgPblSuhn/eGbwcwHSzT9BAP1kM9RW2Wc/Xh2m1pLMkkarn6//M28Bjl5+MPsNyAzcqH+xTSEHXmU5MsBg3JKprD30G983MGWivJMmknzgYVdzNV7XG2k55h/ZMlh+pQjxfckNJSQ2ATafKrONDmRBi+qe+IZCcve0LHfSLiVc+sfx8Er+vCoonsSPRcY7/CNreZIBaToTOt7ZYjS4hpGesZrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by VI0PR04MB11615.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 08:12:55 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 08:12:55 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	LnxRevLi@nxp.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] Input: imx_sc_key - add wakeup support
Date: Wed,  9 Dec 2026 10:12:41 +0200
Message-ID: <20261209081241.206089-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0132.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b9::10) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|VI0PR04MB11615:EE_
X-MS-PublicTrafficType: Email
client-request-id: 382a4228-b07f-4dc3-bd4c-4f2d35e6ec97
request-id: 9172c7b0-f835-4609-ec88-08df55cc3a2e
X-MS-Office365-Filtering-Correlation-Id: 9172c7b0-f835-4609-ec88-08df55cc3a2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|18002099003|10067099003|261026121527099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	IsCGmTuZHy+gkAy999K0GckA0VxLojukG3+QT/dorCMVXr53NyHUlYfo/2ck0GRPqIRYcCtNJClDYlLgLTqvRctLOOIVtfEMSxl0dK4709xCLa89fs5ymHfrj0gghCGdH3cAQ3NDw4FfSKskJN04GD2VVHhOuoO+zgB3oAxH3KQfD7ZXTXeNTrOH0HOrdBiU0SgZIwBvsWAAtV9ypFP2t+Nl5Zbh2HakwOGpvDMHNTTckp5QJsdxXJUG3hfyLK2ppLHoLLYBRsFKdmQ5jQYguIphZp2Z2pIfYQIjhO3rxpotDC9nDuhZyYPbfretB9kv8UG9LzWh253vpij7Vy7IDRXTR+rUkp+rfeZKjBhEUi5VKz/ID1GC+REYPQ9MsyI6PKQdhxfP2DoZLgmYgGc0yVxVTIkqsCqiFPv1s70tKEc+sGgLWoSfrN2dYGmMq+snbGxwCBjWOM7wngVfdpRq6/67BzUvZ71jbwj9wNn08f3TwK7F4CfL484FN4Dt10HgJ4Due9zLuegkcAm3vxsPB7ufhKgDS/32SfstS5KzO/8HgI7RmHsDdWsQf5K7/7LQbh8do6+Mywy1268HJoGjuXNZTTQsCSMBR34nLeudtFW0aIlGUzCXpYCB7NWrWLQ7igWFZUTnIJqc0LlgFX4OZDAQq1KihC2+2cCp498wV4g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(18002099003)(10067099003)(261026121527099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v+qGaLaxmwBHyd238OwTBn62hbUKyzw3pHng/6Mnk1PzJcot+ckHuvAj7ItK?=
 =?us-ascii?Q?9cq3leOzJoNcg/ZEF8/uQc8WKnOApEiMyxEsFwkinxCDKgIPdUGC+Tq9WWK+?=
 =?us-ascii?Q?G0mgQEq3dlafL6PLYWFP50F5vr1ZVTHweIsbfxyWe8yXb4AIg2HZXhRBkHoe?=
 =?us-ascii?Q?FDyIOyuj93/bh5w6K7gJzMETEIp/QgnYhhhQqTMpA5nIxTXuh4tXXer2vBdm?=
 =?us-ascii?Q?fEAz0FIiA2q3nx+JAmOk1CiuTocgkN2A/YyGEZ2Df/sqpnK6BLEsXPRMZ/e6?=
 =?us-ascii?Q?teJWamgsrycgCdUjy/BSoccDwMwu0JRoOWFjlS1ogXFhcIM/76tVpU/5F8qE?=
 =?us-ascii?Q?fYOjvgmYsGIVNoAtwqITKAPggP+NOy6nOOXtyNhvqeaF7j0AT33c96LVrVgc?=
 =?us-ascii?Q?r3ypq9Z2bShIAwYZb9FKwO1LbXYcwrmPyExvYsU/M/Hu4rygtcr06510v3OW?=
 =?us-ascii?Q?dzzpeWXK5QqZggCi3QYfI9TwBE00dyEGdkB1aEe1tfdj2hbt1hxdxRmvZ0KR?=
 =?us-ascii?Q?+AGAXv+oLoD6LjjE0KqrUOblYTYlyTaMgZw7WkZeJyC3twfEWsyZr12NnHTZ?=
 =?us-ascii?Q?Veh9lvoWT3wvC7zu6IrJOhO2Px14tjxCGw753ASOreo/25H5m2xtFEL/FxRM?=
 =?us-ascii?Q?KNziptY4zQApCYdEzArh/SqNMoBy906ZZ2071TajIJi+5h4ieaSuJdyST1Hi?=
 =?us-ascii?Q?2uGSlN//igLoON8rLsJVfpAYW3k4C6SL3JmAAeg6W9ccP0ebzBL82rosI87y?=
 =?us-ascii?Q?zvcQ4QdvEu6KFMt4CiO0sVAXTOcJmodr6jq1VeaSs22fd9cwcWsgK2/P/ZCk?=
 =?us-ascii?Q?QT/3CzMGsbUkEm1vzWb0xssmhN19EubYXmCZZkZW30qoaRshO7Lw8lSMhZpU?=
 =?us-ascii?Q?h4ghDFz2uiljoCSYK4DXbBID7qh65V/jTMcPBKRjtAns2Xwn7XUUHvOYx2XK?=
 =?us-ascii?Q?jD/erg1/fXqRt/TdLGoi7MO/oLpLJMARl4iY3A/2wWXm+SgaK71tdyTX8NSj?=
 =?us-ascii?Q?zeDRNk7uUwHn9YRCkkxFtLUPL+Z0hRD55ruk2RAD6EIm+6oe4ty3UiBrp4iQ?=
 =?us-ascii?Q?Hg4nWTX8dqZvC0OAEj10z8FHd2cTRqnctX84EuGkSapvrXQqviwflRen6ckP?=
 =?us-ascii?Q?35A5mTdQ/X8iOSSRSK9eSXzrHjwcAZqGa2ZyXFK/IOzXhnhTfKpmlIXOhU2l?=
 =?us-ascii?Q?Venel7msZaI96hWVmbJB+sGSyDN+r1KqwCb80osly7a+1k03UfEbUE9syerl?=
 =?us-ascii?Q?7FupHzMQzSKVbv6fLNY+nx0Cd0rnEUloAmBX6kQnFcWtLZEBof1/tAoTQEB7?=
 =?us-ascii?Q?tppQW5dSOxHtx7eyeuKASNII2x9lCwg68TUe3o4KMM2j1yTkxKUDCfio8elK?=
 =?us-ascii?Q?V4t7PZ6SieGvwLyBaZzK6PM8eZ3bPboarqEYK7riuO6w4thDWaGhw6iCfD+C?=
 =?us-ascii?Q?ox3mfSj+pMCPu9EM7WDdw5yLt8WFG+p+F45h0VtB4AuT7pp5TBhRe9MwJYqd?=
 =?us-ascii?Q?EbdaV+tKkuHLuqHVVlU0O5tgvD5Q9j9Oi+UiyU9GLuCLCtWtF+b3MJyeKmlY?=
 =?us-ascii?Q?L4erjjhD7WkWdoM8Z2DgchodrtC+uu/iqeUXll7G74P2UxGHbiFlVqTRr4q5?=
 =?us-ascii?Q?GSzvl2VFn1x16MkyZ6G15/TYZZES/ohePW6j5k6zfcNPtszw+2ZafY/Whral?=
 =?us-ascii?Q?2TKdmH7N7ZhrLPMi3oXajND+6dRidkrukpyR9fJ4Jo427qdVv6xKmkdSlf5H?=
 =?us-ascii?Q?p7NIJoEbOw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9172c7b0-f835-4609-ec88-08df55cc3a2e
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:12:54.9209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6/IoSZG0cyzsgYTGZ3ZyAkvNysg8Us8IoFVccbBnfPRXO1S/4w2Qlkmc3pi8fkZ23xsNJ1lJuvWzb175XCNzUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11615

From: Abel Vesa <abelvesa@kernel.org>

The fsl,scu-key binding already documents the "wakeup-source" property
and the driver calls pm_wakeup_event() when the SCU reports a button
event. However, the device is never marked as wakeup capable, so the
pm_wakeup_event() call has no effect and the key cannot wake the system
from suspend.

Mark the device as wakeup capable when the "wakeup-source" property is
present, so the button can be used to wake up the system.

Signed-off-by: Abel Vesa <abelvesa@kernel.org>
Co-developed-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/input/keyboard/imx_sc_key.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/keyboard/imx_sc_key.c b/drivers/input/keyboard/imx_sc_key.c
index b620cd310cdb7..418fed4b09343 100644
--- a/drivers/input/keyboard/imx_sc_key.c
+++ b/drivers/input/keyboard/imx_sc_key.c
@@ -151,6 +151,9 @@ static int imx_sc_key_probe(struct platform_device *pdev)
 	priv->input = input;
 	platform_set_drvdata(pdev, priv);
 
+	device_init_wakeup(&pdev->dev,
+			   device_property_read_bool(&pdev->dev, "wakeup-source"));
+
 	error = imx_scu_irq_group_enable(SC_IRQ_GROUP_WAKE, SC_IRQ_BUTTON,
 					 true);
 	if (error) {
-- 
2.53.0

