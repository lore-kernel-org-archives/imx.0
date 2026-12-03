Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796268328;
	b=GTyk9QFL8To/HCCTa1YkWKVmJEGobyHtxzsqhKVSYrHcFPREo4GzjBZ9SIyWV4tmW85P
	 5veVVMt0PcTmWX+DMnEQH6dYtXVzYac5KgRj41zoXQ5O8de0JdjHupLLplJESvTgvlIxc
	 uJ3cc4kxu6Nr5K8NqdBemz3XK0uZLUh97zXNJArcLrTYAomrOca0McFzx5ydt8jobWZ2r
	 JHlMh5OCpbq3nHdsV7qCz2NKLWlAznnpl+5zKSdfNSS11Tkb0Ax9awvlc4jz/0RvOu6T+
	 j7EcwPIPppZRFIUijt4D3EiJsL1dVjc+VdV3y+uPyKmVtB/uoocN3pe6yNwPGjuRC6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268328;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=hg7J+K98du3umgG6K18dPIUrsYmzudQLSVEgnKh6U20=;
	b=FT3uNDBxgBF4GNfuUS25PXR85xWnOaDX961R6H/RNUzRcBnBVxyBZH7lKN01W9/Z4zKv
	 Q3ZiteESLBPybLBV4iALQJpsAV3PeVEX4WMv8nM2Q6lT87chUj0bUuSHUw90j/7mUfs2I
	 b4LEynmXdEin1bFNNNB4b02YrLEpAj8LZ6HBnHcepEbHm6GpcXHhTQENdHzz402kOWcsO
	 vQloToEfFqbbBu36msdxbEDn9BRH2d6hG7DCF8ymVWKy4FWflrrrljJIqi3eW693IqJNV
	 HAPFUwVURo8JDkbNUxGCwFmy/DFbn8GPOHLB8zwXlVxKlNBCFsTm7Y1AXZWAWAZ9IMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="Y3ASa/9y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.2
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010002.outbound.protection.outlook.com [52.101.69.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD543606A32D
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 03:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD543606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Y3ASa/9y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wD/MVzuHdzGyW685n9CBMeJvFwl+Bn5wUE0dsBmsJ5Yh/ylxDZ063CDO3PZcK3P9hReKI/M+VVicOgsDWo1yoW7e4mjNXz+Pqtq3u1DPCtEnBzYNrFDVN59Jkh1tcGanG5B+54yfB52hBcjHtqJFhseQir4Bdfh+O7paQ+d4CsD8/qN0Wz9ksskb393UfuuVS4OBK4KmQYNB4Ge/J6VdKe16oyW73sTwNtGVTlhZasyj2qO+nhzo/NzM9HRh2Vr6I/E52F4oY7j6aLjjNCLQkjvmiCMHn9LuX2FPOL1/x4bGd92GFxiXNPxsJComLBuqmrsywICgvIw2lkm1gifF8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hg7J+K98du3umgG6K18dPIUrsYmzudQLSVEgnKh6U20=;
 b=BNJf6bUSMddVr3RSEaVlokH4IMUCweIFCwXu9MsGDrcmJTkj9bRbmal1drsR0PqpVsJNy0a2WBV4MRAtP8An63qV0mTFgsQ0CAQ2l4tM6A+Ub51PU/q0HARt8K+GetTpXoDlAbz8mNanpBDSC2PzfNcBa/R/7sDBbm2twYYvPY9ln9y3pAL4oKUcs+5bueYz84iO3KG2AcRQdTriN6bZdTtRpuvoX+u4DvO8CCcMnU4Rqjwjtc5WpAI9Nm0pcSN84cAxY+lJpjRzyDiFEA3N2bfGv5yt9KOVRPzJ6ZZd3Lu/qvRHbKE+cpCMkuj5O7/NEgKXNHkJ3mqYPuQ3IjKIlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hg7J+K98du3umgG6K18dPIUrsYmzudQLSVEgnKh6U20=;
 b=Y3ASa/9yOeFdSP2MEQHyPOTpaIGB8vHvkqy+N/jvwvsTe4jDEi8opb9DNoysb4HXY1gaufnMo4DdedOtLnOl2jjq9Q8UB0JnS1hLGCLrNKVgcXNk0L9SLXhBcfEfvL9uBJAoo0qY9Zeb13y1z+9Pzy/IrAaRoMDVL10LtbqMNCflj9itoIEfFkht9vR42tn1BjtU+dtCMOtqLJ4dTzFzyFnu91nWg0MSj55gPbsSeaTWagpqsOrfTxdi2qurweJYXldiiHjr6exUWvc7xps+CrI0DWLGQXlmxteHELQKescr2hGA4c9VayK8UGc4A6jdOPRAqBjFjj31mwLLO8zg8A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by DB8PR04MB6954.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 03:25:24 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:25:24 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Subject: [PATCH v6 0/5] media: imx8-isi: Add i.MX952 ISI support
Date: Thu, 03 Dec 2026 11:29:53 +0800
Message-Id: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADHiEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyzHQUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNjXaCK+MzcCktTo/gyM12DtJQUI2NDc1PzZEMloJ6CotS0zAqwedG
 xtbUAMOCHxV8AAAA=
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268633; l=3471;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=tTSM14DJLw/aYGNpe73bNiQ8R3Etfw/kpX/VEK7Zr0k=;
 b=QZC5TpKzMYvyYuPQfNWqeL/b8b0dXkL79AfKhzhZQ1lX7y+oakE3K+IgdnZhIbuyFL0BFWPlg
 gEE3Mk6bqz8DJL6mgoZAv0FD+U9m22MtABOR7gVbdzsegNJegYBHwVk
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SI2PR04CA0002.apcprd04.prod.outlook.com
 (2603:1096:4:197::17) To DB8PR04MB6667.eurprd04.prod.outlook.com
 (2603:10a6:10:10e::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|DB8PR04MB6954:EE_
X-MS-PublicTrafficType: Email
client-request-id: 74963c1d-f1b8-4b57-a67c-f5fc3fa745d5
request-id: e18a8fda-094f-4b86-73e0-08df50ed11bf
X-MS-Office365-Filtering-Correlation-Id: e18a8fda-094f-4b86-73e0-08df50ed11bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|376014|7416014|6133799003|18002099003|3023799007|921020|56012099006|11063799006|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|261009223027099003|261021121427099003|261022115727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XAPgWoCfvXz1hLvEumAsfqwamXIGAcYnlk8SvESgEOhNq7rDBl/XC78bhUvOwVVdFxtvUMJQgY+U4cnPaxl0IaL1xBOD/FF27AZRx9oOftzam77b434j6EO23c9aeGi3sitNaZtdzn2ex7gLsXdCVx49+A7PlPCeRMNtx0bdtBoBPRmSKpNyHQDrTPsfK8ducoG5ejc0h582hCI0juk/OvOx4Y3dvh791PzQUeALkf1KbBD+++4foHj2BiTfPfmYn3dZ90s28lWH6crz6rCL2U8iMENv1uun8G/RhCINGpbveztU/pzHeN7tDfyCoHvFfApHUOl4wC4NoMBXDTBU3Ji7uCiaBe71XK9muMXeRivBUCopzago/9sOsWMpl5MRBOmQBxnmDizSFoTUCEEVYkLIS11tFrjaxYyCLPJYoF65D0SIUEYR+YqU/vbYjisxAQVQWfioFyMo5mXk1R5lkP8CawpRYI0D95Qa3dn4ZcnnArFUqRby03Fa9+6xPdTJcMu/wtEJnKa3quOTCZTc2yRos3nQzK1jDSnVEOEqtEiMWwmObvv7uigB68pT6tlQRAPRhj5UP5y08Ijuw5lAaYX4qNskmW6xq1WAobwcSBjfqUvH38kp3flsYQa1nGcZqc+ygbw3jqR+LQHw422uCNUWQ0W/yp3E0xTVdhQj+WY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(376014)(7416014)(6133799003)(18002099003)(3023799007)(921020)(56012099006)(11063799006)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022115727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z2xIa3E4cHNHMzNBbExaMmxoYVFQR0dXMHBxdXNic2JYdFVwMkpwK0VUSUxD?=
 =?utf-8?B?RjNkTlNveitFZWlscnhsYUtZY2JDZXUxcXduaGdOaUJKOUM3ODNXbXhEVE1T?=
 =?utf-8?B?T1RQc0tIWCtPNTVhditYN1VCRGJVY3FCNDdXNGNOTUM0UWt3K09aMHc1R3hx?=
 =?utf-8?B?N2YvOUFrbnBsdEVMZG42VFIzaDhIeHc4bWhjWnFQcndhRG0zR0ZMeWxZbzZv?=
 =?utf-8?B?RUxuTzBTenA0WTFGZXdqRVExMlZVN3FjRlVrdGNDWVVGbzdSQlQvRmpBWDl4?=
 =?utf-8?B?SUlaSEp5dms2UTUrc1ZteVMycWlDWkVCT05xREJBeHdWSVBOWmw1N0YxalNW?=
 =?utf-8?B?T05scEZGQStES3J3ZkZjY2d1K3JYUVJZY1pkWWpubWkxalJnWjhuVnlKUDQv?=
 =?utf-8?B?ZGZRYTUxVStXY3RYdDNzMlgrNlVYSkNLanR2c0lnVHdwaDZPVnh3T2xKTEsv?=
 =?utf-8?B?MHlBNlBBeFZ5ZlRncDBjUU9GTXdzdDlDTTRocVIwQWxXd2sxbXlRMmZ1K0U2?=
 =?utf-8?B?MTJvbUpFNTF6U1dCTE5TTW9DZWlxbGhjTksrNWNzckV4U25GT1VaeTAyMCt5?=
 =?utf-8?B?OVBBVmxLTXBNNXprY2phdWI5U0lYZEJoRXpTVlUydnJVc2Q1SUdvaGRjYUps?=
 =?utf-8?B?Mmh6UVhVZmtNWkEyeWdiMmdYa2k4TTZDR3RwWCtqeHNvNzJmSGdPRy9KSzY3?=
 =?utf-8?B?YkhUOHdEcUdCYmhUT0tZUFUybDdkQUsvUEFXUFliUlduS3Z6RDF6ZCtxTENG?=
 =?utf-8?B?bk1lajA5dWlXZG1WNXdDaUZWWWVGNUw0T3EwemRveEdCdmkyZVg0YkZKekV5?=
 =?utf-8?B?MWt5dG9id09SR0xsQWRUanNqWnRRMlVWcHROWmdWeXdLOUZLWDdvZHkwbUNq?=
 =?utf-8?B?OFdYWDlBaXhITEVoRXRDcEQ2N3haUEdMSDZydE01RjBOZVo2NnVOZ0VmTXVo?=
 =?utf-8?B?anZZZVFLakJmS1BXN3pPNU10WnhQbXRTWUthNElmOXc2aHNVU0NOd0FOeWlM?=
 =?utf-8?B?My9wNkVGQmdGdE1udm1maktpdnlod3I3S0tzNFdPa1kzbHVJK01TQW1jMjBV?=
 =?utf-8?B?TUp5YldqV3NFVThobkVsSFdvN21UY3N4bEo4YzJpM3JEdUhPWkpOV0Zvd3lN?=
 =?utf-8?B?RG5aL3pzd1ZSL2t5cmhzVXFBcExESDhaNWdadnNyK0FQRG5LdzR5UUxQZjdL?=
 =?utf-8?B?S1VPZFlhbWljUDMzU21UaTJzV2R6cG4wa2Y2VzhzRE4vc2g5NXJEa0JGQXhG?=
 =?utf-8?B?OGxIK1IrMXB3T2dsRG9OR0FYNkxsUFd6RE1vZWJ2am9wcmhpK0Ywc0lLaGJF?=
 =?utf-8?B?cUNMekIwWTlIOFhrWW9rOHYwLzdBTUFad1V6a01rS0V1SmRHaVE0L3lCKzlQ?=
 =?utf-8?B?azc2Vk9PbERJeUdNUjJ0NGxla2VIVE5vSmNZelR4TGtIYkdiSUlKVXAxbXJF?=
 =?utf-8?B?blRwYWp0dU9PMC9qcjZ4RFBUQWF1ZXdmOGx2VDF1REdRQnl4T1hnVFdDcnM5?=
 =?utf-8?B?d0dtYnpSNHBpdy9IeU9NS2NlNmZjTVBpaTM0NVNnbFh1VWNCVWhLeEV6TWlD?=
 =?utf-8?B?STVoWEFoaVN0MjJiWHM2T0NuT3VLblkwUDBEVk80dU9wQW11SkRndm1aUmp5?=
 =?utf-8?B?c1NFbXhma3Y0R3lqd2RUU2dtOUF0bFZ6OXZ2Tk1HTHRlTkxreFZTbi9JNElj?=
 =?utf-8?B?d294ZWdIMnpMbVFaYTRHOUMrQU85cy9lVlNqV1crakk5Skp1cWNoWHU2Mjhl?=
 =?utf-8?B?WTJVTHgzelR5V09FeXRvaHpkMDk0Tnc1UFNLYlRqWFlkVzZQb3FRWno4MEVk?=
 =?utf-8?B?RWxacXU5dzhSaEFxRkF5ZENRc2Y4c2xLR3k0dFFrbUdMRWJDZ0tvMUZPS1U4?=
 =?utf-8?B?RjN5UEdoVEU1S3lPcER2eXoweEdkNm9nUzZ5Zk93UkJVa29pL1lDL1ZhT1RL?=
 =?utf-8?B?dlBicmNHVDRraUlhTXpjZ2Z2d1V1NXdpSWhrQlFBd3dwRUEvcXFPNkVRWDYw?=
 =?utf-8?B?c1FIazVDNGltejRrS2FtSEtWRnhteUlDVGVyNE5WbThvL3ZPV3MvaW9IQng1?=
 =?utf-8?B?OEtrcXFSMVVTcXJjTndBckNTZjJlRTdBUlFLa1pmcWtmOFhtM2oxcVI3clBT?=
 =?utf-8?B?S2JsY2hwbnZaZzFIL1FKcmYvNzAxTDd3NUI2S0ZYT1o3dVo4ZHhSTHFNL2p2?=
 =?utf-8?B?ZVlQQWpQVUVPclNWWHpLNE8rOGtoOVozR0tpYlNBMkJQd1ozTTB0Qk02WVFt?=
 =?utf-8?B?U1NKemNDdEpnalN1dFBLWFdERFdJVWFVV01EWEswYk5sSDBqVlVBVGdocmtV?=
 =?utf-8?B?amNOMUhvK2VhbG4wcHF2eHcraTVTelRHcDNuMGdqbnV5YmtoTUhnYnZ3K3Bx?=
 =?utf-8?Q?slzvJ+ZoSMgxlNfQu46n7PV/5egH5eQGtZ9gB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e18a8fda-094f-4b86-73e0-08df50ed11bf
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:25:24.6249
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: naBSjBDuPET3ykZjwDDUIHsMNtMoyqZu60VMqd4nUK30Yacn1IckOVBscxPmcsjPEZIxUBwdJHzkUaKiddHYTVKrb2Y08MkkpjxX0UWYerzLiDOj9z62fYzOauL58wvC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6954

The series adds support for the i.MX952 Image Sensing Interface (ISI),
which is a minor silicon revision of the i.MX95 ISI.

The i.MX952 ISI reuses the i.MX95 ISI core with the same 8-channel
pipeline and 4 pixel link inputs. The key hardware improvement is the
addition of RAW10/12/14 output LSB alignment, which allows the ISI to
output right-aligned RAW data directly, matching the V4L2 format
requirements.

Patches 1-4 from v5 have been applied and are therefore omitted from
this revision.

Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v6:
- Drop the following patches, which have been applied:
  - media: imx8-isi: Reorder mxc_imx95_data to follow mxc_imx93_data
  - media: imx8-isi: Extend output format mask to 7 bits
  - media: imx8-isi: Support mbus_code filtering in format enumeration
  - media: imx8-isi: Reuse mxc_isi_format_enum() in capture format enumeration

- media: imx8-isi: Store native RAW output formats in the format table
  - Update commit message to explain that RAW16 is no longer suitable for
    newer ISI generations, where RAW alignment requirements differ from
    older platforms (Laurent).
  - Squash the former v5 06/11 RAW14 format definition patch into this patch (Laurent).

- media: imx8-isi: Exclude RAW10/12/14 output formats on i.MX95
  - Pass struct mxc_isi_pipe to format lookup helpers instead of pdata (Laurent).
  - Remove the NULL special case for M2M format enumeration and use the
    actual pipe context (Laurent).
  - Rename the format filtering helper to use positive logic (Laurent).
  - Clarify in the commit message that i.MX95 cannot produce V4L2 RAW
    10/12/14 formats because the hardware cannot shift MSB-aligned RAW
    data to LSB alignment (Laurent).

- media: imx8-isi: Select MSB-aligned RAW input from pixel link on i.MX95
  - Move this patch after the i.MX95 RAW format exclusion patch (Laurent).
  - Drop the isi_raw_in_msb() helper and inline the platform check (Laurent).
  - Shorten the code comment (Laurent).

- media: dt-bindings: nxp,imx8-isi: Add i.MX952 ISI compatible string
  - No changes

- media: imx8-isi: Add i.MX952 ISI support
  - Update register field comments to include i.MX952 support (Laurent)

- Update to latest media/next(0b19af378cd5)
- Collect Review-by tags
- Link to v5: https://lore.kernel.org/r/20261116-isi_imx952-v5-0-46de1d24efd4@oss.nxp.com

---
Guoniu Zhou (5):
      media: imx8-isi: Apply RAW output configuration at runtime
      media: imx8-isi: Exclude RAW10/12/14 output formats on i.MX95
      media: imx8-isi: Select MSB-aligned RAW input from pixel link on i.MX95
      media: dt-bindings: nxp,imx8-isi: Add i.MX952 ISI compatible string
      media: imx8-isi: Add i.MX952 ISI support

 .../devicetree/bindings/media/nxp,imx8-isi.yaml    | 18 +++--
 .../media/platform/nxp/imx8-isi/imx8-isi-core.c    | 13 ++++
 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  7 +-
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c  | 34 ++++++++-
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c |  3 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    | 20 +++++-
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 81 ++++++++++++++--------
 7 files changed, 134 insertions(+), 42 deletions(-)
---
base-commit: 3c180fef3c03502be9e0b6f901886756dfad5311
change-id: 20261203-isi_imx952_v6-0fdd231757c1

Best regards,
-- 
Guoniu Zhou <guoniu.zhou@oss.nxp.com>

