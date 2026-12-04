Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381248;
	b=vOnKxtB9CYBXVDiq5QZRGHhV720zX8FlhTJ6+9XVCwRIgdzY631mj7QYAWkP22mkzgj/
	 hZ7pAVilbql7Nx37MqsK3pQid6/QJlWKRjRBbP/4WmlIcKkVmTAQdSWMjnJNH96yi5l5w
	 0ozmGwVZ1oOP+KTL1I5DX90o59zrMQLwY8S+eWd7eFXQU6+qlGp8x7tiM3EsECUVDThSe
	 C00kKdtB3TGGN45yh3UEgqci5KYT0ykwsVESWdZvoj5p3DK7PrwkvEjy9PUbR0FBUXk+y
	 LsaCLxAM0lcHm9okDTlCqb75DU6Z7yazs+jewmDmDIBIC6ZZwVNQJOxLjCGukL1ycng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381248;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=wT6rhUEUuXJWpOJIxlY6P6H4ASEk3AcXtHmKLXOcodw=;
	b=mzhzs4OFbWkOpZdcFEY1TSMJ/rhy9uq50pXoc/KhEGvKMLgmWz0E1AsyGRlW9YJGZq/A
	 Yj7eS5ANjWY/lv4CZ4KYVy4sBxucJC1UwNhttD14258lXsOVstH6TdGKA3TAXJeusnlMZ
	 okOhUKUfnlZETh6hcgB5CBdahIgvaG4301xRwxU90oqrAAXnJK+pDNMEe2RmTF+UeYrRY
	 zuwnCSkYNaTcEB9DaJZAfs8fjACisgE71KxjtKVHd31AgKUiMxjc3UXmorUtVhHHmoSj6
	 e6Xk8JoGN8noi4i9evT7u63o8x8HK79SnsWKF0JjJHoIdOlp2ALxmL3irGsf35v8PMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qxDeyTix;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.50
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010050.outbound.protection.outlook.com [52.101.84.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C11606A334
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 10:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C11606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qxDeyTix
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aVFZsT8gzzj0rokHQ8yVKXL2kT5Msj+fcHpe7y3mVbAcWpWzwiIG8IfEZbkWctzv0cZTIG2z50Z313WvCoLbrS2vNCAUpA7Ffay3q0wi3pk3jVpSD2p2pVXRyymPMJFX+ku2JomZmAm+MgBJO4xbaEwRYfAKLD8Hvb17R6r5jb83nswDzXtz33WXsy0GOifEJMYf7owcvUQsEYlG2RW55f4eyuwrAyrefb2ZAXXK2oj8NWKcJlPAfydijQr6rqcmsbVs0lCX5SSh3E4Dht3+oPmydG/AiVQky5oQH/28JktwRu0QyqZu3GsTD0v7I2gvtsv6fZXOrFJb2iJH/9vQYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wT6rhUEUuXJWpOJIxlY6P6H4ASEk3AcXtHmKLXOcodw=;
 b=ftt7W4CnpwE/YyJZTS2QiwL2754HNUF1uaJft3t8elGWX9F/WrkwjPUPcKdHDZo3BM/8nxgKkCWx5fRwEGa9OJD7zcB/kAvK8Ky4UAt7s34kuIImQGtIbRs4Afh+WLx/9fz3kgHNDLgsNbd6of9UsLYqLqlsb0liAwsvvw3j25DNsKCU0yNDH95K0uuYL0U+NHE4pofGq20CfAJr7K16xsurk4KpiyfJ0CnDfbDMnKTcTE+0xomt/8UGz+S4EsoeT/r4jPmOnOABb8uuc467CLuKIuNlavDVQey2lUKb2F6bURfXgCsg2EH7G4CzxzSJu8/zrqNMNpBtydcz729xLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wT6rhUEUuXJWpOJIxlY6P6H4ASEk3AcXtHmKLXOcodw=;
 b=qxDeyTixK4ZHwrU/vnKAM+EjPamQj0LLxU55SxrHpnd9GgIL6MsnThqw+KjvLBcnLUpxSe7d2kHymKJgu4J+OWrP9shCWJIIIy9sFCKBG7LV7V3B7eSYFiVXe5vPNV+zvU0Vgf7CnlPBYZLQ7x2Q0Eu9uYhpbvR9HVoHPMPWNsAg8Zgz0Sef+h4FHiGo3NRoETkTTjwa2nPir0k49NB99BWo6fzQiNi5GAJcZ1koV29cvukcPmKiDqBsfVF6KKmIc5as1zFLmg3M8hz30feMzrsrScZtHeNqw4RpuEzXZMHiH33qbgfldm7Zupr2ETXKctbOf9DrW9uLvfVyDels7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AMBPR04MB416774.eurprd04.prod.outlook.com (2603:10a6:20b:788::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:47:25 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:47:25 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	mchehab@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2] media: imx-pxp: select REGMAP_MMIO
Date: Fri,  4 Dec 2026 18:44:05 +0800
Message-ID: <20261204104406.481252-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261203033335.57833-1-hppiscas@163.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0050.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::21) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AMBPR04MB416774:EE_
X-MS-Office365-Filtering-Correlation-Id: 21d01c22-3f86-453c-1980-08df51f3fb8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|11063799006|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	WOOofCbi1TtipRJjisrLqysuz5jXyJ6CO5jztIQ0mQH72FXyQS503WE1K9zL1O3G3jqIkGNzyQDGTNyOts7qENhGYeAeb99ETR0mu/iWkHuWsdy41oPCy0ZFBatmVUsI9x3n1uXvR/IUKEfm1DfrWgJ0kfWnvaVeWo4u3yERDhshKNPgPjkHnOSeIF0QSTRnvPDZsRaUOc15BMXyyEhEYi78n2yFdwtSAKzURmOjhdwY2FdGUQCenz/JbpDQIEY+Le4AxREnmDN6jXYdSEtXeyYnie+wVVYHDuEEBdLsbaJ8Y//KEmnmjuyFfY3G5VHyo4GSRbIcDNkE+Zkqe/9qnW1a34G9WWAv9ThCFI8cwd/4OlHdvNLqwmOu9NrfYDUI2dEx7dLBz9EEkedOl/S8LkW25AC9ahzhFqVIk2Fbxh02atARc+MpxjR/aRQAaN0J2E4LPBf6FYYFb4B09yXjrGsvQpipqWAJTOsms/aoQfyF3HNVLgqkaZMkfcrJNNUS0fe8U7XBWid7iBDodQpA83cU9XTdW6exT4vQECVPezpZJxCWAMFgnB7xKohln8ssw5+ckDQrpCqLgnexr45Pjo4hzVZJUfWfD5pD+9ToLXE7NVP4Du+wATl1HaijxQlStiFqpnSCWKXvdjdjiiMKEITeTGUI0Jwe1OQHM7psEu0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ieT395ak0yZSMfxTgEXQzp4dWzyXXjkQS1gRj71g6l/r31FHM5Q+4pqex5Vg?=
 =?us-ascii?Q?mEQjRCuBH+DpeVw+1GId5U3riIJLea5B8kP1BMABL6EuZD3fEJxu+bJqZs1u?=
 =?us-ascii?Q?DqL2QC5UQSGPyt743n7NJ2JWey98EEYBaFRaiLolQRcQ+6nyTnvbXgv12HWb?=
 =?us-ascii?Q?2Ref/v5zIc9orznixjv0UEtA24JLUZjB/uJrvxNxiH0hkDFetv26Q7srtYuj?=
 =?us-ascii?Q?+kwfjiEsNOmhQslO2TAbmnrvjJww8fRPyJHN8qRpH4HToKtwnY6Rs3Oku2c3?=
 =?us-ascii?Q?Yd1r7iKTBAeDshIF9tsG+zx5MPRFxOGPgGlUtnsZL7pPojA/eQiHslLhGJm5?=
 =?us-ascii?Q?G5Ml4D2m/4k72IUZ5h35yz3Quqx6iQBFK9XanMoDfa8h6hgQFhjJ2hYheqLv?=
 =?us-ascii?Q?02zBqLj1rQy1Mm4KQMp/aUi0BR9X4VFqlxgphsbv9xv5cUEVH0vJdRZfCZau?=
 =?us-ascii?Q?sEvGLMjHP6ThmpMG9u9+4nSg7hzK4axl43zSAZjnPbpfTrKaDQIx2p6GnBuN?=
 =?us-ascii?Q?3OMD/gZgXYKxUiaodQxyxlqp9cPF8No+vT1xmICBRS3TLnXPu1jEsdOaqxJx?=
 =?us-ascii?Q?M+bZKfCr8hmHbn7/qUGnRudZGwbr+mPLvAOo/10SJwBZZ6kQ06Xr8B4sulSE?=
 =?us-ascii?Q?JOMriOFuAd/Zd/L+JtIYnRE57iSye5cXdmWzd1TLeSUdtcUro3NBKFO4Vqz9?=
 =?us-ascii?Q?toz/w25QSkw/C63ffg2Sam+NeP2ZIlvKCB0h/zagIQjbFinZwQ5pTfGoUT8v?=
 =?us-ascii?Q?pIuiGsYMF2YnntaThD5iuEtgzllyk09aVqvB/ohWHvYeDnfTDvgYZ1BSen8c?=
 =?us-ascii?Q?CXA4gSbZBeNQ30iu8RVjhUGx/ygPdSEBu3Mz1Oc039s4N3Ak/RIHk3FaiZLR?=
 =?us-ascii?Q?w6R2aB6ehkzN8PFLuLcwJqMmgPVZMdcDu8CFVSn21Lgp7ppe8ibRlgolEtmX?=
 =?us-ascii?Q?6GSQhFop/9qyX9GcGc1P8DEdi/2HrhjOm5JFH6/3GlyigOlvZ7keNwvs51rc?=
 =?us-ascii?Q?cF4XTRBziRaWg6ZZ/GD3+qOOG2YPlyHqgdVdTfH7JIY7jSRy4MZKx1pbv6Dg?=
 =?us-ascii?Q?JhNxdVZrIgF7Qb8YDjZEYHOfJVR0j474LcrK+V33aGsNsjY9Trlw+t4SRmcm?=
 =?us-ascii?Q?IrK1PDoiCRdJcmYz2o3UvCzwjiw1UsZ73N6nwKiBZneocADRr8ACTISpRux2?=
 =?us-ascii?Q?Q+TxJVL3tEBQicHqmDfQR2r/ffWC04ZMvp9Po7uIr/RSg6y/o40iAYYdkjkh?=
 =?us-ascii?Q?bAmZ6AxZJ3tAn99bqTELmJ5PJFiUVWuAuEivdQvbq/H7SWDCVRWZxnaM1lmt?=
 =?us-ascii?Q?a6Exk936hCm1cWsXO8ZllOC4octSMxQN31xAx6vzfybORI96KowpakCihdIk?=
 =?us-ascii?Q?3v/p4t2q6aCOLl5MK6ptVYqO2jkOrwVlq29vC8iWJsCfB5DLdo1NVgg8bs9z?=
 =?us-ascii?Q?RZO0WuyMT0plOpaFMQWt/XBJ2TczjTt4lYqx+dIymGEkc6bR78grwNYhUHuB?=
 =?us-ascii?Q?GpShYSnD6J97QZFczFS9vy2f/raN2oZiCioiDXKMfsYRGWM7FoOU1qoIRosj?=
 =?us-ascii?Q?OhfwSW3cmMTQXhB+YrIdHf6MBgLkmE2YngNPCiVv1LGmLmggL4v6swpAV2D5?=
 =?us-ascii?Q?1Z0h+ISD8wpztNc6Xr7cWL8rT74VS0hL8uak6oHKuPCW2BfGkotfyq2JPC7H?=
 =?us-ascii?Q?6UgA6G+3abI8mjaUpe4KPs6kf0yopDzw1M8eufEg5aLGKg+zv8vXprAuKO2C?=
 =?us-ascii?Q?dRixqnQAfczc0/xJGTK9/nu1qr5fUzaEPNL9Q12qhiAlEDWZCFbp?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21d01c22-3f86-453c-1980-08df51f3fb8b
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:47:25.0998
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8dYHIs+qVcug/55yDZcIvlIBJKUk1MhdUbxXhL5C99rprBTgowDavfPqMJaIpCBZPq29CaZrEHgnTHDyLcK5g+W0s6LEpbN1VLWzM1POwENmH8zd5NBJCHLUFmWY+/FD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB416774

On Thu,  3 Dec 2026 11:33:35 +0800 Pengpeng Hou <hppiscas@163.com> wrote:

> The i.MX PXP driver uses devm_regmap_init_mmio() to access its
> registers. Select REGMAP_MMIO to provide the required backend when no
> other driver selects it.
> 

> The issue was found by our static-analysis tool and manually reviewed.

I think no need to put this line in commit message.

> 
> Fixes: 4e5bd3fdbeb3 ("media: imx-pxp: convert to regmap")
> Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
