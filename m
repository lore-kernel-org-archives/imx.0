Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.159.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796871016;
	b=1jJZYcW4QgRQT/qLTZlxeFkUy+7IiAcoi3o82kEZxtInLTeRu7f6PVdsSnnArQcAritj
	 8wmLxAuKz6xXtKq5ZUhggXVKsISJn/KKDCSu1YRjUssjELwb3vBOUWju3ePxLCAR2+vVe
	 pjTIK8W+R6Yz5PGMonHNx6JQteEKl+FhI5bJFANIh3KGyoUP+EAlNw5idZr6MD6ulWKBe
	 nzp55E6+xNLHfcCtpQNBaQAfjIY/l/BDDEQo65K66p+cKNYu9tYtxNjE8dHx9Z+gbsJQQ
	 +UviwdWsK91nuJANf4G+EPePLwrJQugZOYaOZa/nq6JiYmFjpoOOBd6kakUH5/smpFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871016;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=BINZOF38Ij/aOQbhZ0WQ/JOMVuRuuyqMhb6ugDH/Nv4=;
	b=L/PQ2Od/BrJZM9bEuzY6lnMF1MusBgwh4kIUbPzF1t/+8nQxpqitRkaSBjT580AyiV6p
	 snnFlMfaTWV74KNipWRyC0eTbQmt+/z+/joSxn4JqawIvdABB07I+rSNMQGqaoV9xJ8aV
	 B5vxXoXo8bT9mUO6q9hC2h0+ZAjErk/616Wvn0DL/S5CqNztvz7YCopUBnQb8S3v23MXx
	 rVMkuokKbo49bGvoZ8HakvSAcQKqs1C2Hs0qDYFsRD3obh+KKlzQaXsGJo/GFglHlXLYv
	 XxtBS0irwJoNbPhbTW/i781JdJDauZs6s6cbX6eGyjnSbUqVMK2nfVin6AcMAPQXebQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=q2JKiof3;
	arc=fail smtp.remote-ip=40.107.159.4
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013004.outbound.protection.outlook.com [40.107.159.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA09606A31D;
	Thu, 10 Dec 2026 02:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=q2JKiof3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k9yKWQb4Mlr8fIO8OP3u7fGewJxTZ8tOrp64QIr8CZw07F73hered0WNhSAAPIoZC1THOkMYILY50ZgOvtp3c4hyKR/PyNKn2rD0fy+O9gSu2dbZh0DYZKkZW7R/f5PgoyimQ/z1bLyCBSiWZQHYNSLVmqJKhNf7peq/JPmO1ROkMV1oN/1oztsIvBki3MVGHNyeIjRObHp6JvvB/fbMTFPGzJ0DU7CM6O08/KLj4xfPxaNSEPJg+4WC03MQkJCNhJ+cbdXAI4BfwmwIS0GhTaeQCnjdtwmampMs1icRGfQISyUemRr9jt8ByiyC2+aBfonYK2eY5xogwyugPZbw5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jLh0DSrv3Iouh/8Hlq1z5J42rSmPBctjnH4tGlk3/yY=;
 b=iqWP60V3aHFnxTlUt2noN5po2qUvURx6c6oRl1V8SGY0ggTrYQV7ZkfkjZa89OPIx9zRf//OkqwEx8MLa0DvXhPEzUcERxzFZSUQhMf37jlh4JHnmyXmtbdC3okPvJnyoOwhP7MOOByxwuZbm5pCGXe6phFXhPx0hlZ0NKJQoX9WpsD9OVkuZkhLA1PiJhnqkgNPrkTUIuYT7S6i4pjGTwViYEox82LSSbizUlo5/5LtRRnAmBtyvCucbWAdAsnQdeVMzGil4iUz8ohRkFCR6NZtoZpTmmOsD2AB1MsYZJ7yfjcCf1CW9TG8hWlfFJXhvbYNNhi6N8K5CSarcHnV+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jLh0DSrv3Iouh/8Hlq1z5J42rSmPBctjnH4tGlk3/yY=;
 b=q2JKiof3ueLpv6k/kynYRv94YUt2X8V1wo19bToh4YuILOyn8E7nrAOgkdQ63LxcwagpV3d43WHDAS3oHywbwg5tyHBUn79jB1fWK2FR+zXAU3cnoa3kzL98jAe2wtiPvY/ntk4OsSpchjADI5F/XmNCnetbaHfshzrUc8Jg1Us50EFE6oiteoHT/sJ3zV37gXZoumErIjkotdcMgVjAVNPu8LXb2WszvODE2e0TApzOx54BMl6eGsbYiMxijC+5Eg9LZokKyBUN2uqhuPDoy6aabeWd2kTy/j5/yOB0E8C/ulzB0CLSrLRfLJhha4cTEH9vB2tJZ2WBtPboSXfurw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS1PR04MB9456.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:50:12 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:50:12 +0000
Date: Wed, 9 Dec 2026 20:50:03 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Kemnade <andreas@kemnade.info>, imx@lists.linux.dev,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
	Frank.Li@kernel.org
Subject: Re: [PATCH v3 1/5] timer-imx-gpt: avoid UAF if requesting IRQ fails
Message-ID: <axoTW_YBFHmZjv6X@SMW015318>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-1-802ae284208c@kemnade.info>
 <sashiko-outbox-259692@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-259692@kernel.org>
X-ClientProxiedBy: CPAP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS1PR04MB9456:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1b5e186a-6888-4fda-863d-4e9763310b0a
request-id: fdfc2752-b0b5-48ed-564c-08df56684faa
X-MS-Office365-Filtering-Correlation-Id: fdfc2752-b0b5-48ed-564c-08df56684faa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	CPy42uB6lUvepBsQrhyd+/maCC9ueUEBY43goSwMFXNrxC7S2bg2ZVFxHydgKtV63yfUkkIGJK8pPEuYAmCR9Oeqc5VScPrcv6e1M3EyHUgaZWgBQK09nPitnzyqElo3HpegqgDCQ/SCKK7ua9+WlAw8GQ20G8DFdB7APihPZJKKpYfc3qSBQRBXa74SIOD8U8N0S70Uql/1HpOCirvI3dYpgPZ7FUsXAh4sV8Oh9hwUJci01B7Umivux/J9tORxYpJxR1N7fKE6MykejBSGDc253qBDMbs9i/rK9JuOEdEuDQC4pnUHFcNblPG3ubs/W4uk7w4E5sLOeUixiBgYoKqRb26jtgYYSuzxikovF2j87kpj5d0US0aCa5EaLGFPSk7eKmExRfz4OGBYBDJ0lPIFVZL9C6gd9WVgHW2CdU5Q9k/wNlC89LtYstPd0/z4YUmFU+/AHuYK49dCV+WvZ7QGRSoGUmtZMZFycKsnYguBvCLkJPSBfBq6FEpwZPuu8iA90w6htatKm/VEnzLrBT7Oqvchm9GnRU1zzGQjStPk8p6Sqz/oGy4DP7UqVcgvJv1wjIFyW/O24tMidsyWAudnSrvEYA6zj2wzrj5x+No=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?da9c0Vb7ADOBCNXQ0P86YRaHmIXBDoaWqrtXMJdfv9WHJNYfzEORCdQw7q?=
 =?iso-8859-1?Q?IHIzCf73tmRTyFURQ6lxIlxl6OzukHIFILRybprRUC4cmb2qML4L6GJ2Lu?=
 =?iso-8859-1?Q?7rAHSh+L0egd8rhnY/ScSLFyTgZEIUfccko1w37GBzjh2KDO9BZyXI0HJi?=
 =?iso-8859-1?Q?w/nixcEhNxlYkQ/zoLmzzEe5uMslF9Sqz10PU2PLqtqsimsLE/RO+ZxNTW?=
 =?iso-8859-1?Q?nHdkDJdFUmtQ0saKhhLFDn7r9Y5URbEfy8ApRT4XiAbX9tsKU3JK4IIw3B?=
 =?iso-8859-1?Q?A1W1NjUIgypTqfdIGnMitm5yaqBHDjqk3bfEXRYIkXmtrCR+3F//FTd4EE?=
 =?iso-8859-1?Q?IQmuh9g5WwP9aBPMHyl5Q4JL455vXV2h74LoNBFfmK//S2bj0uymZJD0am?=
 =?iso-8859-1?Q?+VMka4rF9BNGRbBxZIrh+WIHuZ/PzbQDwKJSWReu3C6UcehEpWUrPcRf54?=
 =?iso-8859-1?Q?rsMFu7OYKDHLkNK4WKKwy5C0C5/Xdu/o/SVxwFucYPuAvMWNAr9GlQmaf0?=
 =?iso-8859-1?Q?6OGs229p9SIS5wp1+9QYs4rw2cUehCUh/U8eQiveUxE5M+QC91Ghn0a20n?=
 =?iso-8859-1?Q?63RHXP2KOGGnjY4JiP2Q85RvM+HeP4TZujsfwfJiWakkyzNiHqWMbW/wNE?=
 =?iso-8859-1?Q?w/fx0O4VUmebCgKG1YsV+/sp3scGTVnXw4Kbb53uerJ30YIVaCNX1eO+ZU?=
 =?iso-8859-1?Q?E/6ZF0lW/horJcP6dHkaq6Z3JIf8Eaucd+nPmt+GmwzQokOW3AQ+CpvyKA?=
 =?iso-8859-1?Q?lg+afArlCgpqLDGnwEqhMiaURbyl2SQk4LZsfHObhlGGhGM5t0wqjkY/T6?=
 =?iso-8859-1?Q?NyccdqZkmM3eXz5be5i3emCenR2Q93/oXvGSQyH2Vrt+NqjHKlcNaDb7c5?=
 =?iso-8859-1?Q?WDoTHDdAoBRrBT8EeC8BdulpMW8mHLJE/d7doqFMbtYZO9aTIAELFK/M3Y?=
 =?iso-8859-1?Q?TEPxW5QdNDffO1R0Dy889BgS7bjJcqQZRPh18Jd8l+eaqmvE0/Y60tSXHY?=
 =?iso-8859-1?Q?JXr+uBv6l/tEJKiZYM0IUQ47hfQIiKa5+VZBz5rzS2ZCWLf2n6hytcNrlE?=
 =?iso-8859-1?Q?XkqaLZHE7oLprvNxIqLXojlEOS276mZOA8J9FP1l/pNwJsl8ICKGLj8d0e?=
 =?iso-8859-1?Q?3+kV7PB/zvrB4pHT5G7oC0kpFPCIRruDvgMEdJeJOnRhqg7m0C+ahm8t+q?=
 =?iso-8859-1?Q?4XdWaQY1xbfSCuSPrC2JAoekVWB2hjaJdtW9hrQ9puLB+m/Dvk3zRVQxCw?=
 =?iso-8859-1?Q?S01J6bme+efpTvkqKe2yRawe6V62CliKOB9RbFEw1Kb2vXZXhiaIjofDm+?=
 =?iso-8859-1?Q?jkBfCRGyX7DzFcH5e9Ji7WVAq3jCIk22t1rb8MuCV9a7pju+t/1pX1dh5N?=
 =?iso-8859-1?Q?FZ6PVhcVdbzlC3sxBsw1V7euf9aGPIMB2Kf/bLQGwa5zgFlxEUxoZlZCVn?=
 =?iso-8859-1?Q?KX6/lA4ftJCqkECrI2xWPWG+8jX5HK3iXURv295+psD1Ubroxxzu5u4xv+?=
 =?iso-8859-1?Q?XRDq5irRYCr7HEjTnparpEEToF2SBJrkE3cSHchyygEvaul7R8SEDpDZIv?=
 =?iso-8859-1?Q?Jcxp+eKM6RJDKXgWcXiJELJ5ekQ8CBxMrkMKavJULy6VfAb1KvRSszttqN?=
 =?iso-8859-1?Q?glbiGReCqcnPMwZZTEC3M4a4bDzD2N0CHGun6MvyidpqWRgEcbHuuTqwkt?=
 =?iso-8859-1?Q?hnGYmiw8HFZ0I/6AxiRShs36U0iQCPt1bJJkqmRuN/iwwLOtzvs/IY5DAB?=
 =?iso-8859-1?Q?aKbN5Ud6Em6mfPfwMCd7yJMU+xRFf0rrPD7XGiPCm7MoyNwnPP39w7dbjX?=
 =?iso-8859-1?Q?Kyt3uXIiE1rkfBBTCKfxCZ3rVuYR5+e3aI6kJ7529ARES+Vxw0pb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fdfc2752-b0b5-48ed-564c-08df56684faa
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:50:12.5538
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UacKZVsLoulsjmubuFXrwh4UMrDb7QkTiiozyPVcqqe49foWwuR28PlH2E1/8nKNHeeCRKQ38JQ6Sv8QCLuTuHGxdgMrnVKNoRdmX+xtPYez+/feT1f9EuefQ7P64fW1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9456

On Wed, Dec 09, 2026 at 09:08:16PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] timer-imx-gpt: commit message says clocksource instead of
>   clockevent
> - [Low] timer-imx-gpt: Fixes trailer cites wrong commit e510d2015d38a
> --
>
> commit b2d9cb77f903c4bbbc21359f6c01525d7a4f86e8
> Author: Andreas Kemnade <andreas@kemnade.info>
>
> > timer-imx-gpt: avoid UAF if requesting IRQ fails
> >
> > If the IRQ cannot be requested, the clocksource is already registered but
> > imxtm is freed. It might be used from the clock source.
>
> [Severity: Low]
> Should this say clockevent instead of clocksource?  mxc_clocksource_init()
> only passes the counter register address to clocksource_mmio_init() and
> still runs before request_irq(), whereas moving request_irq() ahead of
> clockevents_config_and_register() prevents a use-after-free on &imxtm->ced.
>
> > Fixes: e510d2015d38a ("ARM: imx: move clock event variables into imx_timer")
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
>
> [Severity: Low]
> Is e510d2015d38 ("ARM: imx: move clock event variables into imx_timer") the
> right Fixes target?  At that commit mxc_timer_init_dt() did not free imxtm
> on error, and the hash also has 13 characters instead of 12.
>
> The kfree() that introduced the use-after-free was added in 8051a993ce22
> ("clocksource/drivers/timer-imx-gpt: Fix potential memory leak"), so should
> this be:
>
>   Fixes: 8051a993ce22 ("clocksource/drivers/timer-imx-gpt: Fix potential memory leak")

Please fix this one

Frank

>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info?part=1
