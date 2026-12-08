Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.162.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796744723;
	b=lOvcN97M55d4ByLR1FE8P92u+ieHAbZ17hiwhUBTZ9DZ37ugI9bZfgZkhTNT0mcgH0xr
	 1FDKYd77S+kOG60AkU9YO0olPryHWjZbNCKtng5hlqRdto1U7pvQcIISJMpVp9obmktBa
	 Rfvxb1eWlHwCmgZdMVhayPbZioiTOfQ4KISrEIV+qCL8SZYdYJigoShFk8ikvrDjjFzEZ
	 gYCXDrqWzre6tQOAk1G/jOD3JqogdANP9E/OTJumPGmHhLG5QxYLO/h3dAIv1zhv6PsxB
	 vPg9MVfaiuUdL9+PIakHgBCxMHTDw8d04oJB6SyYoiB8NTtfHof6nmMUZqHAVM+GlNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744723;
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
	bh=N8VIRP+mBew9vlZmrhIP3Gd9KWA7oBWX9qYkKjWEu6k=;
	b=i7BS/Uf7t18OJtsSwVZmBVVfg+HLoJLssSJhbaejL+YglM5L+2rBoYO7BjMuZlykVutt
	 YGPr9DfnrdGlEV0zsTBJtKTW4OG1APJH4hppXXSw4O1oyfe/LuX8TBTIuztzt0838ahPO
	 QjHBSTmopLVyHZDz8RTBJeadHN/RFOdwrGVYnll0GrscHHlIBuRjspnspnQDdOITMSaPW
	 1g4IbvSyg9O0rjddrrh6Fj+UF4rG+dE8BWnHMeyX2iCK3VfaXt6GlI3cQUm6lVVyrliG4
	 9h3Jk327bQEPiz5Oq+OlF8OxmJlcs/g5Y86mRGujYIxWssXtza+7Jw5Lms1MgfXqToA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mrxGPxmT;
	arc=fail smtp.remote-ip=40.107.162.34
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013034.outbound.protection.outlook.com [40.107.162.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CD6606A334;
	Tue,  8 Dec 2026 15:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CD6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mrxGPxmT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HQaDq63MmtH2w37E3lPkxCNBhS95Rw22t3VKNM5lZHq+PfrSyzJ47I8eI4qXkQHrBJjChUtB7DfoI7dOHnNVs9tPjNGPatRZaVmEjVBvjOjVulriYPBIAY343hO1eQviyqz+HVTcGTQHbP+O4pfVb3mi41HYFte0C2xYr8jwUCBo3SKmEFPHkPv14xsAjIqHe8JzACHTjcjpUBoCbdb7oukfe0RpFBXEHDnE4/V517jXlcEjsJaVaYr/Nud0gNYuY9/G7Fcw3m/co5lBXk0m462Gyomdx0mz2jM8olqrUw3tGTTPKvKyY5lsODSzgb3q0poHxpHj9YhNNLueGCXSig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CLA1vWGFrr+ELyqHcMifiiFCmKE8kX55T45v0fEjIpM=;
 b=N9RrZv3QAbFLdt6eN2rAEirqY5IYlF+GJ3YjhRDhkUTorCDQmekH3MdYTLRrVYQxcjf6y7UUG3/PnAQRw5YRBob5rM0tfGKprNFB+QTxW5Q2Jt0SUCINaExLfcF6uYXVA4WEWHHHgXeNq1IIOejQAq2Cb+ZD6l1F8JLp/Ub9ICZRqKSMuaKpP3CFL5RfyCjTqjIr1vUu583o66NgQjY8rrxfAwEALX+Rechm6ZPVReq+9qysG4MKELI3fHGxWpwZ32vNxznVD9tv/RalW6FvPOOuhDGGXV2y4ojK5C65co82oVhtUYfm2CG5dKf/YRHs8mzqlhDYcEjSHxtf+aD+iA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CLA1vWGFrr+ELyqHcMifiiFCmKE8kX55T45v0fEjIpM=;
 b=mrxGPxmTAHqbkf5npJ1lFB8TjsyC4MHpjkVRaGSzSVZAV4aQjMY3yHyaRVqRGzk6LIYBE0qKlNdyJ1lOAk0RFO9OncjnUhjjyXnH3qohxTXmlkvIvY2HR/xs94qUEUMJD4b4i2heY5JiBbMHM3xgx+z0SpkxI0H/MdXRNDxD//eOj7bkkRJ0sUdaUfzFCBTsnJ9txEeVS67d8/tTFNScdF09g32oiR+U2b+ZxXrQ1ANdC5qai8fVvRZXVpLHTaVVHLmxluM/pxGEmwVw3B5l+xscvIjN3urxCVwMQKyuKgwPftk59UrgpPxpdme8u+mqklqP9UgtmbhhSYYKZz53zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB12198.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 15:45:17 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:45:17 +0000
Date: Tue, 8 Dec 2026 09:45:07 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Nas Chung <nas.chung@chipsnmedia.com>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
	Frank.Li@kernel.org, media-ci@linuxtv.org
Subject: Re: [PATCH v9 02/11] media: chips-media: wave6: Add Wave6 control
 driver
Message-ID: <axgmAz5wwMWGss1z@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <17d114b1eaaec96dd2fbd95941f9bce9ca4d9c06.1796632836.git.nas.chung@chipsnmedia.com>
 <sashiko-outbox-255509@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255509@kernel.org>
X-ClientProxiedBy: PH8PR07CA0037.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB12198:EE_
X-MS-PublicTrafficType: Email
client-request-id: bdc06653-c491-49d6-ad16-2bfea537388e
request-id: baab16cf-b9f2-40b2-7af2-08df554241c4
X-MS-Office365-Filtering-Correlation-Id: baab16cf-b9f2-40b2-7af2-08df554241c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|366016|1800799024|11063799006|4143699003|5023799004|6133799003|261009223027099003|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261028144727099003|56012099006|10067099003|261102123227099003|261021135927099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	mzcCG5xZ8AOypBJOcH+cbjBf+9xBpTdfaZE99Q2IKA4KkLp1umkKhDY1kxiJRJYPDi62dNfYur4pCVcknhUCpXvCc5i9ry5Gh3uQPlLyJFtxwhlYlyi3z1pY6QxSlg7jm8/znccL+/AuJzGQn3q59D97CImn3+lI69mAxE2blRkLkvgZaatMwdQTWuDMNLfcL4chrhIQqNh1rRavXMK2dimojYefpAXd8o9jeVK7hpXTPSKAXAyEqXNswEpMkbfKvT/LnEEhkxKpmZOT7GXbwvtUmCnazcUbM3zdLKBkw1rHnGWlsvelxLL566eG01MppQcTQlDJFZs+Naex2/YP2w1/Ic4yAvixmPmA8tA+phKgwmS5yU9IAEMqv66ZNKBBN2tAvvBNc87V0es9JAXrygNcvh4JUDF7Au4MJWK/p2kDjtfNHrf64m4TnAFPti8aZCaDMI07nc/UfCBtyQjJcGmRCjOjmaGmsr9KUC8ZdoZjf54J3mcIWApzUDNuRUJHZiAdxb5t1wJXsO+2yp86tNm82o/ugy/12r5T8MTM+ikkJcYy38PgDl9cePxc2ctTOrvrB+NLZNdBs81fqcTd3r69+DDKyfxBvMEWcEtNYqk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(56012099006)(10067099003)(261102123227099003)(261021135927099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?Nu5Uc5eLH9rnB3/8C2MDF9fFFTkoLlFN8hd//gSl93ksDMgkLk01o7cO4X?=
 =?iso-8859-1?Q?ytU9bzLr+Hq3kJu9zBDTNN1NPIG3Xv7St3qQ7KV1lB/TAgyzE0khiQhpWr?=
 =?iso-8859-1?Q?GA3HlHLaG01bsctbOWvYxJ9O6M2SsO2/Lh0J1AWE4DYIst7T0OlosBLjvH?=
 =?iso-8859-1?Q?lrhGf+2W1yQimoxlMnoz125yaZR+0ifwhl86KZK82c4qN8cjSP/uHMJ5q1?=
 =?iso-8859-1?Q?dmie8qnw8570W1Rt3meGMP4eTr59dhEyTVqoMoig8QrIZlJwiEwlBzbvMe?=
 =?iso-8859-1?Q?HIqk16cNaTXWsuU5vbO2PMvVE1ImCVjY1KsmqkFiKi2vj5nZqMYuAggIW7?=
 =?iso-8859-1?Q?V0Ie4yPWJOAMCLz+zNsClVU6vTc5Nw3/37t5T01fMeuaTyiCWScesiOJQS?=
 =?iso-8859-1?Q?7SQkFIVWGlL/QQOhuybl/wm+ZfL3jYUh9WzjhANxN/q1kAM9qohMQJ6u6z?=
 =?iso-8859-1?Q?plJwyHVFOLf3uybIzZwiDsePGkU2R77iav+HI1N0W8GD2pD2jLA3r0DSdW?=
 =?iso-8859-1?Q?R88NpVITJtgMIKWZcRLc7/CBUsI07JOmIPHquKb9f9QNvOiSVpCW7a7zXD?=
 =?iso-8859-1?Q?5PmYOBXwJ0BQ858ov2nMLFAUEJwG8jYrzhr+PLD6sAKljmuScArMIiER2k?=
 =?iso-8859-1?Q?fdHKxiNrct3nMoEWb93+Jh0qq7YUwnLtNAcXaXqpVCP+7f9yvtYewLJVnD?=
 =?iso-8859-1?Q?NnGrh+HLf/eGChG5HbrKRkveOe11Zbb703Ttz7NiOnjTwnVnjzrAMiYXw+?=
 =?iso-8859-1?Q?UOdkI0DdFSLNS8/a0VYjNU1nszojnRXh2EjVNDewvWZAx9rVsOZE82g0ln?=
 =?iso-8859-1?Q?LKyV+POHFjWS/G6p0zUZP3+KUe64WkUe+qKhYv3rBsU/pb+os6SA9vWMbu?=
 =?iso-8859-1?Q?ioC8sSB43cNZsG7Hiddp9r6bSxhPlGjGJmTHRXhRFyZKwcQySeR/2tAon0?=
 =?iso-8859-1?Q?hOCd7yyyETZmiE8M/tt3FKn+rbaA5XFqOT9teN5fk/mgA9w+5yQB3o5zmo?=
 =?iso-8859-1?Q?+VVYuB9PqtmPAqh6EXX8CIgniI8TPDmzkCeQA9dNRcC6YDHqCVBgildBcy?=
 =?iso-8859-1?Q?jvMHQTTWB6vEJ4S8ktITg4bQ9p4eP9v19S1OA1HNOTjYQvugFv1xiGSGm6?=
 =?iso-8859-1?Q?fgzbw/4+ayLIXSvYNbSD2GwlZr1EhNVu0NMKHaTtvfZam9GTXw5fd/fTvk?=
 =?iso-8859-1?Q?3vrJTY+XihX0sMbW6A9M6XLcVe56mAft5Cz8FlXxM0fUuGc+PRFgkHqBp0?=
 =?iso-8859-1?Q?2Z84N99SMSGkvL2qVdTuPslxEUYXlLf+62R79Cxtoo3yebCRRPQgwH9Jqr?=
 =?iso-8859-1?Q?t69K5+lPTtvu+4WW1NVB/C4Rxa+ZrYX62lczB/I7wNGSl3wZxQB9mhy7QJ?=
 =?iso-8859-1?Q?Uf8EG4qzsw/ZiSJcVLtGmsG3qPcNeKGoYzBPePccqzp2Y+wT9DQbEqyeUO?=
 =?iso-8859-1?Q?jdYYvQ2Pf2lIrZogZzZau1e2DLsnMp511oKekWTAKUIWMAvgf1nMUJzoAo?=
 =?iso-8859-1?Q?K0ewoKSdLz01padjilvG5eq2oxRBlB1UKRdZrATlwgmL8QyIkEGNbefWgw?=
 =?iso-8859-1?Q?Jy2OQRPqAhzxYPz30hlVf8FOOFzI+nL5ozAZU34GwLPD6Do79b/m0q1dHH?=
 =?iso-8859-1?Q?sSh6ylWkNWEVAkc+BaiWa+1ocjOUD2ck7ZqzDUn4En5VMtvwVHpOfi1sAK?=
 =?iso-8859-1?Q?4suFFgOil2qqbPJGSqbgZdp7Fl4rKsLSFUCjKbFioEfnFOP4hjCB/ShWFy?=
 =?iso-8859-1?Q?RWm/8MtATmsCoZ8Y2PP8nApcLkdKvXF8Vfws49EKOVU0Oma8/+9ybhW1vP?=
 =?iso-8859-1?Q?tVzu3zSd6/zHIrjnWjReNtvzWvg9cZe+wyVz/Lmn6StTWZrelAPi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: baab16cf-b9f2-40b2-7af2-08df554241c4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:45:17.1698
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2h4fiXi00T1OzfSz7YzNobIF9badLCHJAd3IxMfDStXY8qBOgC+oDnmc6BdY50K39XHRXAMd/XWVjLSbDhiiVQIGcy/QQMKT+yjroc/nmsWYiXWMCkpR9eZuoiwTG3/s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB12198

On Tue, Dec 08, 2026 at 01:07:49AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 13 potential
> issues to consider:
> - [Medium] media: wave6: deadlock holding vpu->lock across core
>   register/unregister
> - [Medium] media: wave6: unaligned code buffer size leaves firmware tail
>   unmapped
> - [Medium] media: wave6: wave6_vpu_check_result() masks failures with
>   zero reason
> - [Medium] media: wave6: ignored dma_set_mask_and_coherent() return in
>   probe
> - [Medium] media: wave6: race on work_buffers_avail in
>   wave6_vpu_require_work_buffer()
> - [Medium] media: wave6: stale addr ack and WARN_ON in
>   wave6_vpu_require_work_buffer()
> - [Medium] media: wave6: wave6_vpu_probe() pre-allocates 48 MiB before
>   firmware loads
> - [Low] media: wave6: wave6_vpu_release() skips dma_unmap_phys() for
>   address 0
> - [Low] media: wave6: fixed child platform device IDs break multi-VPU
>   systems
> - [Low] media: wave6: wrong format specifier and limit logged on
>   oversized fw
> - [Low] media: wave6: log spam on -EPROBE_DEFER in
>   wave6_vpu_attach_pm_domains()
> - [Low] media: wave6: wave6_vpu_detach_pm_domains() misuses
>   pm_runtime_force_suspend()
> - [Low] media: wave6: wave6_vpu_attach_pm_domains() logs dev_err() on
>   -EPROBE_DEFER
> --

Anyways, missed 7.5, please try to fix sashiko report issues,
- especial lock/race related issues
- easy fixed low issues, like  -EPROBE_DEFER at dev_err()


Frank

>
> commit fc31f88919084c7e9e228446324e9fe8207eb329
> Author: Nas Chung <nas.chung@chipsnmedia.com>
>
> media: chips-media: wave6: Add Wave6 control driver
>
> This commit adds the control driver for the Chips&Media Wave6 video
> codec IP, managing firmware loading, shared memory buffers, power
> domains, and child core platform devices.
>
> > diff --git a/drivers/media/platform/chips-media/wave6/wave6-vpu.c b/drivers/media/platform/chips-media/wave6/wave6-vpu.c
> > new file mode 100644
> > index 0000000000000..2466507b4986c
> > --- /dev/null
> > +++ b/drivers/media/platform/chips-media/wave6/wave6-vpu.c
>
> [ ... ]
>
> > +static int wave6_vpu_check_result(void __iomem *core_base)
> > +{
> > +	if (wave6_vdi_readl(core_base, W6_RET_SUCCESS))
> > +		return 0;
> > +
> > +	return wave6_vdi_readl(core_base, W6_RET_FAIL_REASON);
> > +}
>
> [Severity: Medium]
> What happens if W6_RET_SUCCESS is 0 and W6_RET_FAIL_REASON also reads 0?
>
> All four callers (wave6_vpu_init_work_buf(), wave6_vpu_init_vpu(),
> wave6_vpu_sleep(), and wave6_vpu_wakeup()) check if (ret) and treat 0 as
> success, so a failure with a zero reason (or zeroed MMIO reads after a
> clock/reset fault) silently advances vpu->state and desynchronizes it
> from the hardware.  Returning -EIO whenever W6_RET_SUCCESS is 0 would
> avoid masking those failures.
>
> > +static u32 wave6_vpu_get_code_buf_size(struct wave6_vpu_device *vpu)
> > +{
> > +	return min(vpu->code_buf.size, W6_MAX_CODE_BUF_SIZE);
> > +}
> > +
> > +static void wave6_vpu_remap_code_buf(struct wave6_vpu_device *vpu)
> > +{
> > +	dma_addr_t code_base = vpu->code_buf.dma_addr;
> > +	u32 reg_val;
> > +
> > +	for (u32 i = 0; i < wave6_vpu_get_code_buf_size(vpu) / W6_MAX_REMAP_PAGE_SIZE; i++) {
>
> [Severity: Medium]
> Can wave6_vpu_remap_code_buf() leave the tail of the firmware unmapped
> when the reserved memory region is not a multiple of 1 MiB?
>
> wave6_vpu_init_firmware() validates fw->size + W6_EXTRA_CODE_BUF_SIZE
> against the unaligned wave6_vpu_get_code_buf_size(vpu), while this loop
> truncates the count by integer division with W6_MAX_REMAP_PAGE_SIZE.
> Rounding down in wave6_vpu_get_code_buf_size() (or remapping the partial
> trailing page) keeps validation and remapping consistent.
>
> In addition, wave6_vpu_init_firmware() does not reject an empty firmware
> file (fw->size == 0), which would create child cores and boot from
> uninitialized reserved memory.
>
> [ ... ]
>
> > +void wave6_vpu_require_work_buffer(struct wave6_vpu_device *vpu,
> > +				   void __iomem *core_base)
> > +{
> > +	struct vpu_buf *vb;
> > +	u32 size;
> > +
> > +	size = wave6_vdi_readl(core_base, W6_CMD_SET_WORK_BUF_SIZE);
> > +	if (!size)
> > +		return;
> > +
> > +	if (WARN_ON(size > W637DEC_WORKBUF_SIZE_FOR_CQ))
> > +		goto exit;
> > +
> > +	if (WARN_ON(vpu->work_buffers_avail == 0))
> > +		goto exit;
> > +
> > +	vpu->work_buffers_avail--;
> > +	vb = &vpu->work_buffers[vpu->work_buffers_avail];
>
> [Severity: Medium]
> Is vpu->work_buffers_avail safe against concurrent hardirq calls from
> multiple child cores?
>
> wave6_vpu_create_cores() registers up to four independent core devices
> sharing one struct wave6_vpu_device, and each core calls this function
> from its own IRQ handler without a spinlock or atomic operation.  Two
> concurrent requests can hand out the same work buffer twice, or both
> pass the zero check when work_buffers_avail is 1 and underflow it to
> 0xffffffff, reading out of bounds from vpu->work_buffers[].
>
> > +	wave6_vdi_writel(core_base, W6_CMD_SET_WORK_BUF_ADDR, vb->daddr);
> > +
> > +exit:
> > +	wave6_vdi_writel(core_base, W6_CMD_SET_WORK_BUF_SIZE, SET_WORK_BUF_SIZE_ACK);
> > +}
>
> [Severity: Medium]
> Does jumping to exit on error acknowledge the work buffer request with a
> stale DMA address left in W6_CMD_SET_WORK_BUF_ADDR?
>
> Because wave6_vpu_allocate_work_buffers() treats partial or complete
> allocation failure as non-fatal and nothing caps active instances to
> work_buffers_alloc, userspace can reach vpu->work_buffers_avail == 0
> during normal operation.  That triggers WARN_ON() in hardirq context
> (panicking systems with panic_on_warn=1) and hands the previously
> written DMA address back to the firmware.  Clearing
> W6_CMD_SET_WORK_BUF_ADDR on error and using dev_err_ratelimited()
> instead of WARN_ON() would avoid both problems.
>
> [ ... ]
>
> > +		info.name = WAVE6_VPU_CORE_PLATFORM_DRIVER_NAME;
> > +		info.id = num_cores;
>
> [Severity: Low]
> Will fixed 0-based platform device IDs collide on systems with more than
> one Wave6 VPU controller?
>
> Platform device names share a global namespace on platform_bus_type, so
> a second controller's child cores would fail registration with -EEXIST.
> Using PLATFORM_DEVID_AUTO avoids the collision.
>
> [ ... ]
>
> > +static void wave6_vpu_release(void *data)
> > +{
> > +	struct wave6_vpu_device *vpu = data;
> > +
> > +	guard(mutex)(&vpu->lock);
> > +
> > +	wave6_vpu_destroy_cores(vpu);
>
> [Severity: Medium]
> Can holding vpu->lock across wave6_vpu_destroy_cores() cause an ABBA
> deadlock with child core power management?
>
> platform_device_unregister() acquires device_lock(core_dev) and calls
> pm_runtime_get_sync()/pm_runtime_put_sync() on each child core, while
> child runtime PM and system sleep callbacks acquire vpu->lock via
> wave6_vpu_get() and wave6_vpu_put():
>
> CPU0                              CPU1
> ----                              ----
> lock(&vpu->lock)
>                                   lock(device_lock(core_dev))
> lock(device_lock(core_dev))
>                                   lock(&vpu->lock)
>
>  *** DEADLOCK ***
>
> CPU0: wave6_vpu_release() -> wave6_vpu_destroy_cores() ->
>       platform_device_unregister() -> __device_release_driver()
> CPU1: device_suspend() -> wave6_vpu_core_suspend() ->
>       pm_runtime_force_suspend() -> wave6_vpu_put()
>
> wave6_vpu_init_firmware() similarly holds vpu->lock across
> wave6_vpu_create_cores().  Since wave6_vpu_remove() waits for
> vpu->fw_done before devres invokes wave6_vpu_release(), neither
> registration nor unregistration needs vpu->lock held.
>
> [ ... ]
>
> > +	if (vpu->code_buf.dma_addr)
> > +		dma_unmap_phys(vpu->dev,
> > +			       vpu->code_buf.dma_addr,
> > +			       vpu->code_buf.size,
> > +			       DMA_BIDIRECTIONAL,
> > +			       DMA_ATTR_SKIP_CPU_SYNC);
>
> [Severity: Low]
> Could this skip dma_unmap_phys() if dma_map_phys() validly returns DMA
> address 0?
>
> 0 is a valid dma_addr_t value; checking vpu->code_buf.vaddr (as done for
> vpu->sram_buf.vaddr above) or unmapping unconditionally avoids leaking
> the mapping.
>
> [ ... ]
>
> > +	if (fw->size + W6_EXTRA_CODE_BUF_SIZE > wave6_vpu_get_code_buf_size(vpu)) {
> > +		dev_err(vpu->dev, "firmware size (%zd > %zd) is too big\n",
> > +			fw->size, vpu->code_buf.size);
> > +		return;
> > +	}
>
> [Severity: Low]
> Should this log use %zu for unsigned size_t arguments and print the
> values actually compared in the condition?
>
> Because W6_EXTRA_CODE_BUF_SIZE and the W6_MAX_CODE_BUF_SIZE cap are
> omitted from the message, it can print a smaller number on the left than
> on the right.
>
> [ ... ]
>
> > +static void wave6_vpu_detach_pm_domains(void *data)
> > +{
> > +	struct wave6_vpu_device *vpu = data;
> > +
> > +	if (!vpu->num_pm_domains)
> > +		return;
> > +
> > +	for (int i = 0; i < vpu->num_pm_domains; i++) {
> > +		struct device *pd_dev = vpu->pd_list->pd_devs[i];
> > +
> > +		if (!IS_ERR_OR_NULL(pd_dev) && !pm_runtime_suspended(pd_dev))
> > +			pm_runtime_force_suspend(pd_dev);
> > +	}
> > +
> > +	dev_pm_domain_detach_list(vpu->pd_list);
>
> [Severity: Low]
> Is pm_runtime_force_suspend() appropriate here during driver teardown?
>
> pm_runtime_force_suspend() is intended for system-wide sleep transitions
> paired with pm_runtime_force_resume(), and genpd_dev_pm_detach() already
> disables runtime PM on virtual genpd devices before unregistering them.
> Using devm_pm_domain_attach_list() in wave6_vpu_attach_pm_domains()
> would remove both this call and the custom devm action.
>
> [ ... ]
>
> > +	if (vpu->num_pm_domains < 0) {
> > +		dev_err(vpu->dev, "No power domains defined for vpu node\n");
> > +		return vpu->num_pm_domains;
> > +	}
>
> [Severity: Low]
> Does logging dev_err() here duplicate the error already printed by
> dev_err_probe() in wave6_vpu_probe()?
>
> The same applies to the dev_pm_domain_attach_list() error path below,
> which also logs on -EPROBE_DEFER.
>
> [ ... ]
>
> > +	ret = dev_pm_domain_attach_list(vpu->dev, NULL, &vpu->pd_list);
> > +	if (ret < 0) {
> > +		dev_err(vpu->dev, "Can't attach pm domains, ret = %d\n", ret);
> > +		return ret;
> > +	}
>
> [Severity: Low]
> Can dev_pm_domain_attach_list() return -EPROBE_DEFER when a power domain
> provider has not probed yet?
>
> Logging dev_err() here produces spurious error messages during normal
> deferred probing and defeats dev_err_probe() in wave6_vpu_probe().
>
> [ ... ]
>
> > +	dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
>
> [Severity: Medium]
> Should wave6_vpu_probe() check the return value of
> dma_set_mask_and_coherent()?
>
> Every DMA address register in this driver is 32 bits wide and written
> with wave6_vdi_writel(), so continuing if setting the 32-bit mask fails
> risks silently truncating DMA addresses above 4 GiB.
>
> [ ... ]
>
> > +	wave6_vpu_allocate_work_buffers(vpu);
> > +
> > +	init_completion(&vpu->fw_done);
> > +	ret = firmware_request_nowait_nowarn(THIS_MODULE,
> > +					     vpu->res->fw_name,
> > +					     &pdev->dev,
> > +					     GFP_KERNEL,
> > +					     vpu,
> > +					     wave6_vpu_load_firmware);
>
> [Severity: Medium]
> Does calling wave6_vpu_allocate_work_buffers() here permanently pin
> 48 MiB of coherent DMA memory even when firmware fails to load or the
> VPU is never used?
>
> Because wave6_vpu_probe() returns 0 before asynchronous firmware loading
> runs, any failure in wave6_vpu_init_firmware() leaves the 32 x 1.5 MiB
> work buffers allocated until driver removal (and suppress_bind_attrs is
> true).  Deferring allocation until first cold boot in
> wave6_vpu_init_vpu() (or at least after firmware validation succeeds,
> freeing on core creation failure) would avoid pinning that memory
> unnecessarily.
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1796632836.git.nas.chung@chipsnmedia.com?part=2
