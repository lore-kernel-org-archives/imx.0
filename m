Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581460;
	b=Cua7AhdC435oTAbN1cNa03gxAupK63ZxSq9gfZWH3CyYdbHGizQH2zQcoZ9v8Nt+lt3b
	 fC8bkqgIfcrxYASOLKeQyUdJ2w+ZTKSNM04wFVJy+YvyUeaBJI5jRRahIST6VW8I4y7MQ
	 e+gWvO0ffbjIoY1jwsabTgAnZYMqc/Z1083BmkB0YByzF88Jda5O/Br4nXPtGi70CHxnS
	 3ThwRBOs99wuBVWKjFZe3tvArBhgYjlpunhrzeGl/Q+bfRzbPqqkbhy9O/piJ+7XE9Zze
	 bzjMWhfp2PNfZBYfaAWnJPzeHHbnV0Vvxbuqo7Qd3hMFs5iZ+snpbE2umquLV0wpjuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581460;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=TY1o6UR0eUnVYeS+tTP0gQtdXXnR1mkE8WKQJzR49yw=;
	b=uPpmXlSdE6WJWHhdBvvtGROER8/ep1F9lb8Vr+Cw/CMZhlZjEU3tWoD9ouOHbRUg/KDw
	 xMPCif2GbwCOPPcdkhUZNSGmOrnEfTBjiLdmxC9h2EPZDY1PXf/sLbK1MBIDOJrexuuLD
	 8HyZ6FAJtM7X/Fw64UIMCM8zCBqiI/B9DVDIVXmk7Bw14D3md+EA3yYXsuQ/s81okTJvT
	 mNknzCquZvlpMCFzbLDKf3w7dcOCnGrjijhYBurbxX9ZqCwMbJTZlfoPMdtb/eVoytluk
	 JPoD5TTMhQsoBsV+P2n6hmXbiT5a8r3fJ5l+ukb6YYksuuFBdlKwAvEEBymDUv+zbag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tpYnZLHi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013001.outbound.protection.outlook.com [52.101.72.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE88606A32F
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 08:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tpYnZLHi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FaBDvt4XStQKP0uMt1zz9FmVLPtqugbbcxbANLLkR0+0ZV1aAofIKUYSHpmaXEkAzzMRjiJa+r0I9DLhH+vqPUHU4u5PT5k3RzqfKD67AXEtpin4/8o+32JrEi7xvd1k9xgqUDEpWIBIi4oB+FW7GlPFNakaD2V4zMIo+yJDKiTpSPkI6wv3GdmZR/dhVFtrkODgCDJaEyn1Hhn2w+99gRfJe8sAjCnDA2UUQIOTag4vKPeuovRCY+xjFmiqwCT0KvXoGuXLobc7yyuijW/y+8wKUCCY+HiqwQW/8imxvKI6Pbf94/bz8vsDA/vHPp01LhStSupIU7LU5GDhLxMavA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TY1o6UR0eUnVYeS+tTP0gQtdXXnR1mkE8WKQJzR49yw=;
 b=h4ZMW2p01Esc7iKDK2wepfnFKsApQjZnRjaiFe/Pgrujx7mP6djFLcfjbfDvlR8U0lZCigtHje5S/K5J0BwnAJjT5vAUbjLPKj3lR6LIK6yZhsi+f4CDk2HtGfV8eLZ1z2UxKQX6YSBxDIHm+I1kwL34xNrwXg1rUqKnE099gYSNTlEcBln1C4RdrilSBUHIA1Ow9JyLvro7V7jv88MTm1/bHkiI5mWbv1+Gm2o61fOIEJALvJzOJUW2kEAiGBsPT2hG+QFnZMuqz5j/CDWmymMSdPcdw2ty04AkjGRDbvoJkqSG2tiVgtS38vN43ftg72ChigkC6Dor6fpsXhKekA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TY1o6UR0eUnVYeS+tTP0gQtdXXnR1mkE8WKQJzR49yw=;
 b=tpYnZLHiNMEnKsrfOxmyooSM+mKlIrmUO7kSpQHWqSyRzGw5LiNdUk7CJ3hawuY67424MWIDZaHonCRSTh+HJsi7omHYw+An2wP8pkRwwxYVE8vOsG8zETzEx+NFJyr+gSZPOdLtme9F8besEQl6EORbg1eNGQ8KIg72gQii/hlZBoOtXHoj9ccTXknIe1if/f1y3mT7mExohKkj1KdHvzEwNO0rHkrO3b8iCF4JTVkFl4vfmJundMf0irZNJqKLhFSlpcNSVcTQajssxSL1GrdPzVc8/Rd4yfGkJ6lK2cxHDRorL4TuTbzCqlv2nWKXjwKhOazaf8m5mDIHSI9Vyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by MI7PR04MB919040.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 08:10:56 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:10:56 +0000
Date: Fri, 18 Dec 2026 17:10:45 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Chancel Liu <chancel.liu@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>, Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, linux-imx@nxp.com, 
	imx@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
Message-ID: <ayTp77KQfLzPFOYV@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
 <95758186-21e6-4cba-a18e-7a16a67ba42f@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <95758186-21e6-4cba-a18e-7a16a67ba42f@gmail.com>
X-ClientProxiedBy: SI1PR02CA0058.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::9) To DB7PR04MB4698.eurprd04.prod.outlook.com
 (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|MI7PR04MB919040:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3a25158a-3031-404e-a171-ee69857ee924
request-id: cb7062d5-9ffa-4bc4-c428-08df5cde7106
X-MS-Office365-Filtering-Correlation-Id: cb7062d5-9ffa-4bc4-c428-08df5cde7106
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|19092799006|4143699003|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FDzX3W3omxdZjxVp7i+lOzPQEYUIrZyz9KHOK3Ptco5WHRyWRQa8Ran6iV8YtPIbexLnG2G9T4af038Io+/1FhAwwlKSXY1CgA4vz7rnQXIfRGsjdOaCoryqN/1bYCH9+l92jPWF8QBGuHxPSYMw4ZA3rom4YqmJx8VBJ5UjpHhHQmSaRpxnAySdN/UYD4ANyf01+uOXbRX5W1gNTmPWqdLRd5pO5VsPMPRRaWK0JBoFID8x2Wzs2+1t0HV1LqTN2VZbus9HaiyzEDggnDlR27Oco7Iy5gjkCmipFZAWhDN1LnOXGmcQxhJ7ITW4YOtN9HRi6VujGWwe9cyQQhkTON28xjaLyWXwAPiLGvqRxM1C6rYJIwZuFuoxPcbTdtTIW+EoXm8pRnq+9+u8WOr2XMTrPUfVJ181i0PuSFo30DAohhBLHazwLb3mYQe9G2ODetX1fnnW/trHYKpPR6Xyplsg8XZ+mmOrnFzcBhhCfxWEb8aHSxciMTKJLi2uqfFMBLSdzT4n/2m4WUsU+fj3c44kqJbbgjRTmhP6p0JyrDq/iQoCoTTD/KfRzwVXErtBUUntCFdBDxlm+xwjDwjr3Fm3+fuHAoq7A/ldFctCJ/w2uvqrIHCS1XuWNzPBsse1VbpG/mpI7OfVvCQVe1IOUA45axZ894RyunPhwnFTEwU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(19092799006)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hEjLtgqrMfcJKuQPWXUzHJQ5nKUDT4MWq3n0Ap8AAx8rYVusmcYphDi+1HLc?=
 =?us-ascii?Q?0GwPJnsYM+61Btrz4eb9t4Cl72oB/hQ1a7/Orm7GM1gbqFvZFHSTcU+MiBf9?=
 =?us-ascii?Q?7DGa8TXLSLc9ah3zSiPAlOdMeFUCKH/O6DQgCXaitstx46/BKsJAnG1WKnMX?=
 =?us-ascii?Q?k6egD4VfHgRUecP5i2CisypDRvWOZXiG/yeP20MnPbQeq9qnEolNz85mF6PU?=
 =?us-ascii?Q?4NqmAx49Ydo6ZjA3DSHR2/I3cZpbbXQl1LoaaBCOHiz7IoijguGrR2UP4Q3J?=
 =?us-ascii?Q?u/prCC1hp5sK4vQ9mBBaN94aC+m9pdTDlTA/kg2CCD5Ho10FLzFPL0wfg20E?=
 =?us-ascii?Q?qyqc+lHYIDcm+ktrNVo7XOdH43kEh4JSYjbK76sZ/gmHb8oXJMiyPYFDR14F?=
 =?us-ascii?Q?u9G/ZxHk1IVz7bBHxsmIXqr5PvUAXSNygmS+Ygh3Dd1n/Drlu5bDwafSq1DU?=
 =?us-ascii?Q?kSfIYcDew/tnopz5yPEBzKoEUkVhV3oZds63FrIYJB53n5eO+wsHicAG584I?=
 =?us-ascii?Q?lhasulxLGkn2Vzu5fbg0iwvNfll337JBl8EZV+Ck9usg2TP5FTJf42LIh4/F?=
 =?us-ascii?Q?/QAFqG5W17TLjOADiDrbHi7MH6HTgjkdTiASfx940wb05wojIxLsnpxbjDzv?=
 =?us-ascii?Q?1+CRhkQIpMQ0pWIF7y1GBMnoGYj+Md2o4H7B491QmeNXWYnNfTkkuMlaTULD?=
 =?us-ascii?Q?YVDqJVZtJZQMgBhNd0YPUpiPrus5bJvejlbOqMAJs7SaRwOQYy2jKGQSImHO?=
 =?us-ascii?Q?NLdHVT6V+LEXepFHW2/E0h+eCvgqXWLjOssbCC/+tksS03MSUIkNvDOBjwyn?=
 =?us-ascii?Q?TgrQP4laS+6YS+DtEkFE3xJlZWsTYnMoE66ra6U85D53IZbKAhyUsu9DzgV4?=
 =?us-ascii?Q?l4AC4lHICUcLtD+yN9O+yWRixBQAmIAwUGtAWod9gLTWZspF9mPg/VpWMc0v?=
 =?us-ascii?Q?1Z8NSWgnWd1zhNyR727WerkhnAttEJ3VMwKo8eUY2vPpvUtrEBvO8XblxLza?=
 =?us-ascii?Q?OEAIf0H3/7v5if5/bGs45VigifkMP/cTCcuml2j2R+oNLo2uolRcRPLi145n?=
 =?us-ascii?Q?a786Xy/YhxTiMV3MIqCtz2JEP7gseVw7Tf9QexbD1QaFxxVaf8KOymi5BHiP?=
 =?us-ascii?Q?4IMLV3/3PvFtnWLlnfKR77KVMW1ofK5K8NxhBiGquZUoPQ5ARRAIOfU1HKyL?=
 =?us-ascii?Q?bzVa7W8l7/Z6fX9BIyTnpFuGsQ3HnAkwBri9MeOyBtVTPPQOKrL0ePpkYONG?=
 =?us-ascii?Q?up9h2gSIv9inyWU50DpV/Y5hm92d5UgAWyaKOEWewALHNQDaQ0RrWrxpWx2W?=
 =?us-ascii?Q?PKRCW5hMnSkz24mY/o416cyVr6EPOCLMdv5FW8vbbKP8UCHobJssEfrxygK/?=
 =?us-ascii?Q?zX+lYsnFhSHuNVnvGyJRBu5MEaHaXxIFdHncaU8tRicI9wfoAKDbAr7/A5et?=
 =?us-ascii?Q?cPuYuFFDGBLhx/IeP4v2t2wJgaS+kH+iQl1S2dweMyvSeehyigKRVB5cfe1K?=
 =?us-ascii?Q?PmdEqq6Yg+MqsJZ5mmQCCyD0qM+LAmjJBQR9BZwpz7MVRTl1D2BvzHsAZKPh?=
 =?us-ascii?Q?kLGGJ96i8DjhdlpA3UyKOIfa261vA883towyKv5vURi/o94rZaxDSveaRItS?=
 =?us-ascii?Q?n+e1j+J6hrFRdfocSL9k48qHIzw7MhWmKOyeK+pSWNj6Lr10mHH7/VEvAoom?=
 =?us-ascii?Q?5XInoCMiSi5TDOQI8lf1Z5DL4IclFQXFp8VUO4UGUWhxRlLkvIa6iZ8iOTGN?=
 =?us-ascii?Q?Up6XDq3ihe+CXOCzszZ2RpJBIuQqw03/xUd+30x+PXUC64CWrG9t?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb7062d5-9ffa-4bc4-c428-08df5cde7106
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:10:55.9945
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r1AwOvKSetk2/pAvVqQ86o6RCFlDsZR3zfEcn5mG1v3nIfpL1zN6rCvJCJbOKaOcCR+Ztc920wKa6K6wqto8423TT84+tmVGphA0S+lW0poKU3oxx4gBElgCBgYtwvmw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB919040

Hi Chancel,

On Fri, Dec 18, 2026 at 03:51:09PM +0800, Chancel Liu wrote:
> [You don't often get email from chancel.liu@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> > @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
> >       pm_runtime_put_sync(dev);
> >  err_runtime_disable:
> >       pm_runtime_disable(dev);
> > +     vpu_core_release_active_resources(core);
> >
> >       return ret;
> >  }
> > @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
> >
> >       vpu_core_remove_dbgfs_file(core);
> >       pm_runtime_disable(dev);
> 
> You can use devm_pm_runtime_enable() to simplify code in probe/remove.
> 
> Regards,
> Chancel Liu
> 

Thanks for the suggestion.

The probe/remove PM calls predate this patch.
And the new cleanup relies on runtime PM being disabled before it
releases the core resources. A direct conversion to
devm_pm_runtime_enable() would defer the disable until after .remove().
I'd prefer to handle the conversion separately so we can preserve that
ordering.

Regards,
Ming
> 
