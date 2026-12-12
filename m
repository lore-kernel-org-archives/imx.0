Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797044568;
	b=vyVCMLQSThjY1vNQS0X11vjFMJu3yXb9KrdPEKDDmxbx3ekezTlkpbQS0Z4OQFPNmkvN
	 DBzv0XSuyN/xgoXC+zr1weq40UqY77fy5qnSL1jU3Q9HaE8dPbzpdF3KLLo2PmC+4pTkm
	 PPxbHp8T6manxan2ZGwF3Dpqi8h7//IyXJ2TTKE/hqUfVoTpXL4OHaDCi0dFvX9259wP4
	 ztdpQNv30mHrBcKq3fAsZlq8qej8KNTyO4NJSO7YbmCjPM3q4yl1FGk7s+oocUoG4nWV2
	 fbFK7raRvAezSxxsFYB2SgyQ/C2mgzmiVSrXyqFyBxVRut5thcTpld9ygCNONpHNOAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044568;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=s6HJyY7H7aCrqk0GCRMa9FLrumKekbo/87JSPe9E/2U=;
	b=4+PjfvMkXcxFPeBsjqR5SXJZbWc/nAJinh8prV9wJXggk3GwD6G7YwRM2AGZcBnCXEi6
	 Zgyh+dZIotaSOYK5q2Xmu9lea5fU+oASCYL/KH+G2bvmANobjsn2aPGym122rYEYjsIdC
	 bQ1zD+7S7RntbQ6z/AwjJTTgw8Gwyl2ywFoo84+CVby3tbji5SD5ew+k7ZABATIs9RgxS
	 Z7FC+UApzFY0+7t8E89pCA6LcbvP2COZzCn61iX0ACiDT6cDUir5yEV9uRVWCTe95TTjd
	 yRCwfOppnuYxDZnuzWrr38dPqyaUCU78MQd8a9A1wO5w4U4BGruA9E1Wntbgj6K75IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dX2cMiPh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.59
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010059.outbound.protection.outlook.com [52.101.69.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439CF606A32E
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 03:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439CF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dX2cMiPh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sl7h6yHmaSStX9oTGtgoOTfPwrNES2tzTTSiNzMso51vnXz66vLSl8RhWqByQ7EXobsEiaUAX6QzyrquLMAeK349qssEjEEIgPLqHpGhU6R3ZOyoE6J9u7YKZUfpV6joNVaB+0HUIFF6OmSwiM/Z1SxU891ZAvxbhhg9hFElcggkEqoeQtMnUiwjsl1eh6GObymXFt5ZoWXU6q9N8S+AgC4+idUsdsoMNIH04K570zxWCDkfbeJgztjvX5uWHfgCyoEg4P/c6Pv00vYNUtNizzMZm8BuWS2Xdgx6SDP4jzrV+qupVgUI2ret8BN91zgfIg5lkeMBQ6c4ikJFFhvXBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s6HJyY7H7aCrqk0GCRMa9FLrumKekbo/87JSPe9E/2U=;
 b=QV6lhKgKVh8VlLznNVXLVMox8VpQ/tUWezKl+kKgAYkKTtWc0Q+Z5OSlyuDVLEd3QeK9yJpAy2gCzHRMO7uuoHSPNdj9VEV9NGdrxoCVfqSsp5yTPF5gvvlLfCzCMzEJDkm3xQwh2Tq3p0sj+HqwVpntey/DxiO7OT/ypzA02BKPj0p4KPDHvkvPMjGV6NF7G7dY981Cqomo33119/vIooE8Mx9XvhmyFl2vnpc8YhWxakdGA/Dm8dYVfd76p9VFtbjF1hNBz7CYbOWpyx+SnlV678oyoYlSbQx9+aHcpJMXjmUZFUzesxj3jZODGDsG/aZNAUNYeprhq6yDLS/rag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s6HJyY7H7aCrqk0GCRMa9FLrumKekbo/87JSPe9E/2U=;
 b=dX2cMiPhllQ9n/WNpMid3nlkFVJ46aLYQQWFgj9Va+hTCDmkVkJVNLh3BHrB5gekcnLINsPq6/WdgNfkgW/0G+sf6caIJRLocziSp1T0aYLBguCInfDfWffIGr0Y7SVk6Ct+TtRL33uJTff0lY4gNyPB7gef91EuKTs88U+hwEHOvgVKwyt19DtWoneiKlEVa6yMkawdQEMK8Ilwv9CHb6V7mGGkHg/mHE0tXGfEvNcxNo8XkpioS/kkb/AudZkOfZOdkctxZgdEbbJdmehZ0SSotHLfp2gaG7601PCL6DwToeEJPdiWAcOkiydIvsKRab5aQkyEMiCWkBH59qk9LQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by VI0PR04MB10231.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 03:02:43 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 03:02:43 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Frank.Li@nxp.com,
	gary.bisson@boundarydevices.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
Date: Sat, 12 Dec 2026 10:59:05 +0800
Message-ID: <20261212025906.1479710-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261211155536.916824-1-festevam@gmail.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0002.apcprd02.prod.outlook.com
 (2603:1096:4:194::22) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|VI0PR04MB10231:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4e22cab8-6f64-426a-80ab-79571acfdf5c
request-id: a7e31a10-aa2c-486f-6a52-08df57fc63bc
X-MS-Office365-Filtering-Correlation-Id: a7e31a10-aa2c-486f-6a52-08df57fc63bc
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iLuqosXmn1FBW0F37tdHZ6xXYFbYcVUSFoa0urbw0No/b+lavbUdWyThjYb1bm9auAyRmUAWnMFN9NWUvShnp34yNuDdr4Ci/U5cAzWWIPt74rOfRE1FAuGYGl785+Odg42UtBBanqLMHfc8H4UcGdswlTPVh4O8AaONn73FeJP/djNF8eDQ/Fn0ilT0LLtNxE9nRs3QWwf5JFH8SvbaMqtiuG8dWg3Az0ygCFv4Sy7RdGryJewwC1xtsTCiZfdld0Px9+XJ/9LwlF7i5g6MY7DrQZiauuwlPhwahjQveATJ0pu90slV84A06ycp4D0h9WhtnRf82n9nvlrVq5LlPrZy63xR+p49Q33lcIM770GwU5A8NG4banHSAxC/C7EaYKnzTXGaXDkq+YimuJm9Z4wKnCS51WCAMn0ghTIrGk8NFKt3XWkJYE76mDy4r9IgivkanDwkUh8R40De145C/v19Orw9Uq2tizJhAgsaNTtfZdLxq8g6sM+ciTlcVaXtUgrLBBQGcbY1YBhAXFINR2/xpev0kn6Jcux+cy1Y0cz6ZuN6pqRauOvNva+iSm1kYwML6c/Nx9FEZ634Kx1mGt0GvSMrggR8kmKiDIxMiB5HHVgZJ5p06SU0lMeAtr9/
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PF6Eo2wFmM7WLwfEiCYWKN1wEffF8NvAWxJP6P0K55eI9NvPnuxLaMemEwwU?=
 =?us-ascii?Q?sUr2LAJdrq+pXnpbabVDF28n3Vzdb/bEMvwXLkvKRpXz2SVZ9Lg9oUG+Xmfd?=
 =?us-ascii?Q?U9N86uEvMyoY33bnOQ2rUI9TdVd8xQ0rUrKcnK66IS/9y+oggGQbIO9cLb7N?=
 =?us-ascii?Q?pKkwLjdJPvCcQ7SJDVkBItRIfvwl1Cd37DjMA6Fvb9qbo+xby4z/J+E57ZnM?=
 =?us-ascii?Q?toRzcup5cDcCqA7L8RDKfU43uqIeNxMysuKr94cZ1WE9xlW7E/AopNrOtb3R?=
 =?us-ascii?Q?7fiPGmse1xGa85myVMFSEERCbM6t0/j8pXuFIM1ZR06v8vFJS/CFVkW5O4vU?=
 =?us-ascii?Q?NWGeiaBy95MaxcdsJS8aFEQ8200uf+oEgyRjPV6YK1hK1InMOkdh25zhmGDo?=
 =?us-ascii?Q?aG02kzqQCQPt/MBP1kbxLuMe9N2geR/Lh6ccWfS8OZEcPgtS6aptlq883MgA?=
 =?us-ascii?Q?wfEEatQ7RgrYmWuEN+xcYNg+HJ6RYtQuAJAtjPmxI+mXeI+Pvx7GlWDxYOd4?=
 =?us-ascii?Q?t06IU4uQTfb85MOSHI1CDxBEwMU6S48fTsKmJSfWkBezh1vcWS+Fm5QUNOqR?=
 =?us-ascii?Q?JgjxcYBywJemCVIK3XkQdO+DLNbm3OlYz98YFV1KmrxfIW0A2gS4lJiE3KuB?=
 =?us-ascii?Q?Ov+7yq1NefhhPW+CGRqiiwET0gqRbjKrxekIlXt/VNdbkiTfOZ9xn1CAXlzu?=
 =?us-ascii?Q?b5xmuLBo04EsY4wXzpwymHpr7yhepTgqmWzCs+/zojfa67YG0q8QHqxM5zAs?=
 =?us-ascii?Q?P0DZu5LNNrmbzBcDZwhskLGhWvskDdY2mgtBZq8bpK82LGOuJmwAhr9OMl1N?=
 =?us-ascii?Q?rzVtjAAk18IjC+Q/30mTLbYud/PlF8esVbYeeu2lQp2fsuBaGfu0jsy4/0bh?=
 =?us-ascii?Q?BpHrKWJagTqHfX+SAOJ4bvmhoVeMFHdwACmTRfRRtf+M6mtfCVNN9dr98wun?=
 =?us-ascii?Q?ZefttUB/cSRmkzyPSNutX1xqqw7NVITnYOrccrzmTHhdTE+sP+SpdBzagjlO?=
 =?us-ascii?Q?h2Iw8uBw6fZJNJpHE7waGp0KoJsWZcIKIq8SVS1ukfqSrU4jYhN5+uLxpQMl?=
 =?us-ascii?Q?sPC6FYqJXiTUD8cqikqmfcjG2JLdZBB5ytRFLsxDCIcW3BXChcCCTtQzm7Wt?=
 =?us-ascii?Q?JhNv2Vq0gRLpo8kVk6neHertcRGdBQmuZXTGBK/UCGCEZ65Dw9HznsARwlcL?=
 =?us-ascii?Q?7FH2U5Vw+J/no4VjH9dKsMTMMDIY+FNy2HFBg7n0QM2kU90bjdVDCm5JTBX7?=
 =?us-ascii?Q?kCLIRCepde8mQNEabCuvvwvTWKwhba6h0BJ05G2PK9GiywuiTnmg7O0hBYvm?=
 =?us-ascii?Q?VkmE0fH98GXpBrlxL3c/ouDoHOiX1sr969u1wcJvNZxSoOyQCi6Gh47cl8pr?=
 =?us-ascii?Q?DxRjCL975LGkb7MhQ96hZAVRIbXgOftKljsUJvdYCvVmZF3mjkmFxAPF6/S4?=
 =?us-ascii?Q?zTZLTIwp5r/ETNBEpAovpUPJl9OK4LAs4/hKlyJpjU38kYFyXKN6DIUpXrBw?=
 =?us-ascii?Q?fomBhhlFbhM4BX32Te+PzQiTc5bWlpjZmY7lNd1L6mU8MiTVOFp03IEMEq9H?=
 =?us-ascii?Q?Hm/X1hsFmFnX+HuKX3ed/M3qBtWjSq31ZFC2rnZZsYm3lPRhGp+n89tY0AB8?=
 =?us-ascii?Q?ABtq9HE6tYmX5LHdMWsugLpBfkwx7WzYZH10JuO2zCWeCkO0VeWnk201VoMx?=
 =?us-ascii?Q?Yn/5EL0hhrfi9xdJuErNpA0FWqJqhe7nHaoMJyPDauKRCWod3o3314JSUDCR?=
 =?us-ascii?Q?lePBTLW9cZq+Z//g/asEpTplDgHBJjbYwJnTP59wuXFP2ZVVKXel?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7e31a10-aa2c-486f-6a52-08df57fc63bc
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 03:02:42.9860
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wnDkwoTeYfZbsYv9Nk+W+Z0PG8mULD7DY/zAv7OFfiiXmC3DhZH+jYarHOZ/Hr4ZZq2T4lUXHJAK5JiTaqbv6+EsdpmThZs7251mhvbVyeW+/2mZ3O8gZbJlh0TSjzgE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10231

On Fri, 11 Dec 2026 12:55:35 -0300 Fabio Estevam <festevam@gmail.com> wrote:

> The Nitrogen6 Lite, Nitrogen6X and SABRE Lite describe an MDIO PHY
> without a unit address or reg property, which causes dt-schema
> warnings:
> 
> mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
> ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property
> 
> The PHY samples its address straps at reset, and the jack LED wiring
> can affect the address. The mainline U-Boot v2026.10 nitrogen6x board
> code has a probe mask for addresses 4 through 7:
> 
> https://github.com/u-boot/u-boot/blob/v2026.10/board/boundary/nitrogen6x/nitrogen6x.c#L287-L294
> 
> Describe the candidate addresses in a shared include and retain the
> RGMII skew settings at each address. Omit phy-handle so FEC can attach
> to the PHY found on the bus.
> 
> Signed-off-by: Fabio Estevam <festevam@gmail.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
