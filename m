Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580596;
	b=l0WEOsNQGBkDtj5S1s2OebnIBWJKg63uQiBi3Xo6NsBTb0ZkbbtfDOUkIs6rNjXalQjL
	 fg8nUMgfDowiI+Xgo0DQ8M2kdn6fBEV6YTRId5nHHHM6bV6SgwuUM1NUYoECKglGK41im
	 mTlsgKkPz7GQOOUePbM94JT0v7hUCe55bPk4qFgKgqmjTr5/WUd1VaR+hDyDbEu+lhF4v
	 n+q9loK9N46STVB3PrN/BFX1x0YiJ0Ax+Tf6PlSWD2X2Ow9Drf7CeU6bHIge7pMMYzHVB
	 LMhG8zCYyLsuxUscBvfOEZllBXhSFPompSohx4w6g9gmebZhT1oyr5d2BE5jubevsYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580596;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=BjbO7jKPXZh6imhwp19sdpZ7KADCrJpXwyVpvezXIKE=;
	b=uebbxYXXgdwvIDVhjvJYNuBNLu9/QDTmX/v0w3NCbRlNPGAujaGw+YBdowQv3tHzUqDr
	 YSDzD4poaaFB3ffqTmhEk9lgGj2we6qY6zRigRDptZMn47JUql5r9+tlVUhrlHxxTP0L9
	 2T40CbVsX44V7m358tIWrmswlis9ooh06Jwkj9tcbsmiFfOTJmWOnAnH/tB54RLv3Ucgu
	 Ln56yZQbQccrHJrqgD5zMzYCa1ADWns4Xgep+g6WotHNgMZQIIMMxJjzY5G3nKrCxujjT
	 oytNLOdm95O7BMVpYysCNxmHvruRcVQDa/1fBDay5Lg/pTT5/PBmqfSyaBRRACkvfqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mA0YIKK1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.41
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013041.outbound.protection.outlook.com [52.101.72.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1A3606A32D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mA0YIKK1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pzWs9nabVklZZGEIU0xxFBMeg6Ju8S2uD7Y23mG5KJl3S101LBanqHi8MEFIuIfkP+cmqHKlbf3x9N0dGypBRWn0gbL8pQmHx6J9ENwkBrjnSwoU5l1lpW1XNhViXSb/qRJbmpOVxfPiI94XbMKpNdgwwHeu0SAZ836MweUdIadvlBX8KmsieSOtajREkHeYOR3+Frm/nUG/MTIKAcBtfv5EA5m1PbprOsW9bzbwzV2xmyGVX5UhQsQZrLs+uAMu3z0nyy8g2375dBkaB7aCAz85AqaqSUo+EqWyHiFfpErdvq6Dd2Wxfr1blCV/3+qeNCkI1Dt51FYNxAKDfvdaIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BjbO7jKPXZh6imhwp19sdpZ7KADCrJpXwyVpvezXIKE=;
 b=m4kJ2CX4yPZPn+ydNh50IloqEEb7LX45x/fRYjgdZq5N9rioCys7o64yyQTm9OZqCffo6IaaANY7mEs3exW9INNZTeM4NxvlF3LTSHfvcAMVV6iV/xjkJBbX6f7wW5uMh+qD6QBPD2zSo2ZHgiudLwOkbqjvKeIFuduSqaTNpfDhmHpcVhjhr5ck5Qtw6jM1be73rShivwziPW3Ygy3EKVE+MNjYHJ0NkCpebE/7X+9rfp1Ms0I5huZIpjz1j9/aoerYOcIV/VOAFLWTjmBBOgAw/auStuzEne2xUljShrlDGgfTwqW83Pj7W1DUUsYsmK4n/+uAF4Sn79sIKREgTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BjbO7jKPXZh6imhwp19sdpZ7KADCrJpXwyVpvezXIKE=;
 b=mA0YIKK1gKr9ePuzoYZ4oRPnoI1Kdl7lBu3iRYDlalQw8p77yrUCKdSUk1iTYr2c4743geMjWx4uZbZUt2aJ8vTOJIwniufJxIxWE7TgCkrMvdjuJMJ164EVgzTgDxVTIFZRrdhquMNPSqYsBLTGfnsf/nGibF4mNG3PcEH+90RXSblNnfSnWt8BftC0mVVSU+s9jjBX47Hr+WRGllI3llZGG4PVM1uI6oFBSIrOC/1gZQ3leAxgOhRiN8Mf7dAQufPJQSjIGfjSI5DNlS7ZyrPTuXU9IAWZErl0WHEWNzJ05R2q5MWMGiIrLoXWBevOs0n9eLdaeqKfzpuNn/B/5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by DU2PR04MB8774.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:56:31 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:56:31 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Subject: [PATCH 0/3] arm64: dts: imx8: Describe PCIe M.2 Key E connectors
Date: Fri, 18 Dec 2026 15:59:02 +0800
Message-Id: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMbnJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3czcCgvdXCPdxKS0NIO0ZJNkAzNLJaDqgqLUtMwKsEnRsbW1AI/
 4+jZZAAAA
X-Change-ID: 20261218-imx8-m2-abff0fc4c069
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797580770; l=1263;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=OTnf1MOYIdc/7JLi8Lg6R1K26Ak1cB4OlbO6upEU6qQ=;
 b=1beD2Q8+aBeqTkdfu/obkdDd2gzLeeqcNRRQGjjsnvL8G8VNCzm1dB2tI3Tmdd5dFANGU/FNP
 TuJNBBKrhovC9AwiHFgZzcNs0+Dn5HfeHAxPEO/ELUVG2ywdK5h4kZL
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2P153CA0010.APCP153.PROD.OUTLOOK.COM (2603:1096::20) To
 VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|DU2PR04MB8774:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4d385f63-1905-402b-8532-522611d21ba5
request-id: 7cdd8a02-74ba-404b-2715-08df5cdc6d61
X-MS-Office365-Filtering-Correlation-Id: 7cdd8a02-74ba-404b-2715-08df5cdc6d61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|19092799006|366016|376014|56012099006|11063799006|6133799003|18002099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ByXqQGUrmVgbRQWZEKqhaUFV+pS7C98RX08AGvJlEH+DE7v8ib9Kr/xyhqdbMfBB46GgLoSGjWH4dhFzPsllrfOSX9xL78uuEHBkTLH0BsxNNGL/wCvZBlhMrcQTiu4L1WvFgpDwVmOP/Na+6C8rYw1u0+pPFy6tn+8KeycrgtjysN+sKo11Pz1VJw32jLaXhUAlyy39eMmQSUIn4fqy+AD/EvKeX0yQ41FgfCk8CLggwVNro5er5Wz4qDvgSYoe0AtZDHcZUMpfGhGyIwmD6GDaU4VaG+AYqV9AMHwnYnlsK/LL584xSL8zw2hVe5AFWqHperJtN/TGWRLYOconzr+vaKK7CoJzmBLPLUWOblcWbS3keo8fI0C5kh5tyY/TnNi2OmyOMYoA+Qgxbi7yDcbOQ/Pq535tD+6IbhxXtQQUj5lHsMilk5jcUHE2lLhb8s1IJ3ILmN4H4ZRPAwj4HTKDW4UhLkCAeA8kObq//ywjH3y59p4Q+0+Ti3sNRxz+aqK4r+2pSsQ6sDCadFTuKso6vj94N7EuY+hAtLiZ+oFqHvAr2OH18Jv9E4/bTYDvQuqtGWBmNTvt6IAtY8K9Z23gIcmohpFe1Q8STREm8ELU4WeHRDgExilArNiHG3JJsuhJm3dFRpAdwhLJwbt6oCXKRjqGj3t0rmWXvaHqmD0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(19092799006)(366016)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?blZqbVhHdDJCUkhjMWRRaXBpMjZXYmhlcG1VNjNqdjJhazlXRnFSU3BOZUpW?=
 =?utf-8?B?Qklxd3JJcU91T2ZyVjBwZzZrM3RHWmJMRW5xbEZGSlZsamIwdXVmdEpiaUJ6?=
 =?utf-8?B?RUpiUS9jcnFpWVlvNEIrTjBDR0pBWUZMWWZqbVoxUW1ZT0xrVjhHRXR6Z2Jt?=
 =?utf-8?B?YmtMR0E5dXN2TE16enc0VUdabE8xZDNLcmR5aXh4d3o2R0R3WTFDM1hER3FI?=
 =?utf-8?B?bnNGdE5RUkYzS1gwUUVTZ3hmWVBWUlpnOFdTVUtzNThsTHFZOVVUU3JpTy9t?=
 =?utf-8?B?ZFFXQW9TampObEtELzBNU3I4ZXh6QWhBQ2dTNFFmc201dVJEdXE1V1dTbkY3?=
 =?utf-8?B?Y2JwSVZ6eTN6eGh1a1V1V1VMVGxGaVcweHVzclc2Sm9CT3hIQXdnYms4dHFV?=
 =?utf-8?B?ZGd6YkZLeXQyc3R6cmRleURLQU9ZU0FjQ3VpalorN0lXWXdaY0tiZlZRd1Bx?=
 =?utf-8?B?UDBnMVZDYUhZNkhvcEVpR0czclNrVzlNREM4WkNvOG5iY3JvWDlGY2NYNXVP?=
 =?utf-8?B?QXlkd05IcFRhbE5YczVNV2dNUnJUY25JYXVzeU1za1lhckhvRkl5NGhPa1NG?=
 =?utf-8?B?aXBibUNORlpERCtxdlNrNGlkWFBBYUNhOHBnb3E3Tm1QTUFydFZSUXVzRFR6?=
 =?utf-8?B?U2xXWHpQWUJWTHFQckI0enM1Mkd0MXhrRGZaSTFBQTNJWEM2b2J6bDYrTk0z?=
 =?utf-8?B?cXZucnR1MWcweDdWS1R2QXRiYUNNV28vT3g3SkVLTGJuSms1ZEZscDhnWG1B?=
 =?utf-8?B?Y2xPZHZOVFVldU4xZVBWOTMyd2M1QUVCZCsxNTVtNnpyK1VzTzRKWHNiZTFo?=
 =?utf-8?B?V0R3WEM3MjBUbHJqZlJvRHd5YW4vSnp3OGcvOUI1dnQwYlJSYklPNGtOUzZB?=
 =?utf-8?B?NVJaWmEwNUMzWWI2MjVIYkhUYWRYNDNXdUhTbVhPSGxwNW56TE5pSlNqNzY2?=
 =?utf-8?B?amR5QXE5NUZQSkdNMGt1WktEcjRZMGZzWGxTQm0zek52RHlkQ2doQ0wxWFl5?=
 =?utf-8?B?QzZYR3JlWGwyMnI5ZHMxMUYxeXdya3JLbzdyWWgvbE9YaENVVjg3RHJhelE1?=
 =?utf-8?B?Tk4yRGxIWkdVbkt1QUdXb0RsZE5nQVZ6dTBtSEVNclh4S05BZ1lUZGkrYVkv?=
 =?utf-8?B?eFpxNWt2ajVRZWtuZU1rWVJvajBxWVJKZytnaVIyQ3E2SXFPZFRLaEVzb3pT?=
 =?utf-8?B?a05FeFZ4TmpPV25qUlkvZTFRZk94QXcySFE1NVl0T1BFNUQxemwzaGZzSTht?=
 =?utf-8?B?dktFU3VmZzVUWnZjNVlRVkVpVndXRzNsQ09iRnVGNWNBVG1wSUhLMTN4MnE2?=
 =?utf-8?B?OUY1WTdoajQrZjkzYXlPSGUreGgyRzdwc1ZQaVJnWmpWNnpHNm1tNU54bjJW?=
 =?utf-8?B?cVBDaFZrTGp5R0ZIUmxqY1dFSTdWdlh3UmM4eVIvcFFwUG1iYWY0aGw4ejAv?=
 =?utf-8?B?NkZxZ3FVQWZ3T0l4SVNpUi9PcmQ5cEQ0MHJZenp1TjJYdVU5SzlDSFdtQU5E?=
 =?utf-8?B?VWxkd0graVFPWGxwbVdpeFR6cEF1M1NMMUpYTUtrdENoRS9neXpXSEdKUDlX?=
 =?utf-8?B?cVZVM25zTnV3em9IYS9MU1lPT2NZK0ZnNlRJaXQ5bGs4bDVXN29IeFcvWkNI?=
 =?utf-8?B?MkdlVVdoUWVqeEdybE40UG1XZUk2Qnd4T21hOVhKb01nMTVDczkybWxHMm9G?=
 =?utf-8?B?cm1GQ1Q3aHhScHhJMG1pWXlSdmk5ckNCcFd6S2tlYUplckJ4ditGNHU0NFpt?=
 =?utf-8?B?WGd6UWRVd1RqbGV6N0JXT3RKTmJRMDRTTFN3Y1IycUVrTnE2MGtNQnZoWWR6?=
 =?utf-8?B?T0ttQTd6azBUUkRCVlVIdmNTNGkvQ3dUOFgvbjA2RzNpRzJjeU1CMHNLRVdT?=
 =?utf-8?B?OTZOUHpOYjZOalNocGRaTjNyL3loZUdlcG0vNGh5R0ZSZ3VYQS9sbjhHSmRn?=
 =?utf-8?B?eTFnSDdkb0F6R3hwZFhwd1NPcGUrTWQ2NTkzK0FncGI3WEw3ejN0MkZBUDZ4?=
 =?utf-8?B?MU9paGVWUHg0bjVyNUZuWVM3N1FaaFp3UGh1KzN1dkNTaXJnVkRNa0U3UWFQ?=
 =?utf-8?B?SWh2YlJTY2FCZUllWkpGajRmSlVMUGdNWmFKUHBlVzllV1VwRmdsVDBCUWVv?=
 =?utf-8?B?WE9nZUpqUC95NjVZZnpvNHZkRUFBNVpCZjNYUmZOL0FWOUhONG0zT0U0QkpJ?=
 =?utf-8?B?SU1ka0hzcHo4RjlnMW10WCtEb2JMMnZML3JjSmNDSm4rYzcwKytUODhKTWdy?=
 =?utf-8?B?ZzhLRm1FdnlKbWRVRkZNWlg2MUhneFVlenpIZmpkREVtNnh1N3BYVTlzbGYv?=
 =?utf-8?B?TUZqZ092NFIwcjJ1aHFoSFlhWjQwQzJYaTYzWmVoaWpqR1ZSekE4Yk9PM0k0?=
 =?utf-8?Q?XW6iq9LxHzbp5jAKeVLWre6M942EmeegTV7R4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cdd8a02-74ba-404b-2715-08df5cdc6d61
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:56:31.0556
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RjiLalg3A66iNPo8Kw/rfxuYTomZA5CPWdHuhtCEOQIQluXMQ6+R0nf4oBcY87AQ/h9VcJt67bfiEvAawoHhh6fPNVx5B2+jG62Ebp/WztYcX/szZre7XBMx+qqf3Muv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8774

The i.MX8DXL-EVK, i.MX8QM-MEK and i.MX8QXP-MEK have M.2 Key E slots
for wireless cards that use PCIe and UART. The current device trees
describe a specific Bluetooth device on LPUART1 and model the slot's
W_DISABLE1# GPIO as a PCIe regulator enable.

Describe the connector on each board and link it to the corresponding
PCIe Root Port and LPUART1 through graph endpoints. Reference the
board's fixed 3.3 V supply from the connector and describe W_DISABLE1#
as an active-low GPIO, which reflects the actual slot wiring.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
Sherry Sun (3):
      arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E connector
      arm64: dts: imx8qm-mek: Describe the PCIe M.2 Key E connector
      arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key E connector

 arch/arm64/boot/dts/freescale/imx8dxl-evk.dts | 59 ++++++++++++++++++--------
 arch/arm64/boot/dts/freescale/imx8qm-mek.dts  | 61 +++++++++++++++++++--------
 arch/arm64/boot/dts/freescale/imx8qxp-mek.dts | 57 ++++++++++++++++++-------
 3 files changed, 126 insertions(+), 51 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-imx8-m2-abff0fc4c069

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>

