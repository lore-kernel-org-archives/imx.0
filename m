Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067833;
	b=OJN/XVDVyvDUmVPKqDYs51rsxKNoZ6fgWQh5L5K1s1ubyDBa5EWWnMJXR7pOO3epTD/0
	 CBPJ0dYQdGgXviGsclau25vJxqvaEfsa+DtTRoRDCTKtEH7lVmoeBazMY0eDOLRy2gIgH
	 z249Dqw0t+8bg/gn/YjXkqv6TfgN4DP0mx6r7hT4YUysbF8kvDIzfp5DHfAdqvJve0QA+
	 C4VEmTVAZgCIes6o7gDY2eNfVbYF0gqq4ehE+1DNf8NqGHeB+wKJQcWY+yKPS/SDd62pX
	 lJ2uE4zKDH4+rluCjfTlPZ1jnLNGTfFC2sqxDxbTS/wc28k+FZ0V8DMfj9BBinQ/C3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067833;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=kZEbiVXS03mNnRFv56KGSZsebbrIWHC2wq7zAdqh6ck=;
	b=lETim5Zdg50JiLsEdQ7xWRoYAHU9cQp5MNr3OjO+nO6p3GWK9SdJ3sze+YxzFwVoDtol
	 p3mSzsGyz/w/X+hU9f4Fik1wVNed20IrmlEUF9wmuU33etaK75yGLEgT0/CvNTonSrpee
	 wOM2lrA8ti0wGerT0j4BP49l0KUOX19YUgqXfikYMGtbzwQc+SSuj7R90VaUiz4ewsC+q
	 xAtBC945c8278IA7kiiKmDIHLKnIepUvyyYH0P2E6/eHZZ6cCPXie9KM1Iyi6/BlVRW6V
	 GWv7ysY65xxqox4WEMT1Dfmhy0oVoNmoUmBXcYlNkjAB+kng7arddpfA3DZOKGr2Q2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="r/fMNrfR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.59
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012059.outbound.protection.outlook.com [52.101.66.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346F1606A327
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 19:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=r/fMNrfR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ihqAy5dSlTSGjyZNB+2iZdhjkLns9bhGjAVzAE9IPPI1eP8srQ4bRkre0697jOdPL5PPcj+YSWdXzE/gMoktS7GGeWh3H9moJQ0mccrc2PnCymGbnDlNMCkbM1+zjFv71JFkBZC1lPLqeG9+Lk5kKAKxuVZsNyCRTaXTJOB5UyxZT9n5byFddIHrf/a9BbBsAHs9ZDV4ES9Dt7Nojy4vYtFl5yVq7XkIWYMKx2HXkrm6knU+MToqzC50Xi/xtVeUO5tk3F2zTt+y/eWXPJ7o2dsfYImeV+/zz0nG3ggj0Dp6sdSTkZErEFdlrgzF3A16IiYLANP1+p1qsLTz5z1woA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kZEbiVXS03mNnRFv56KGSZsebbrIWHC2wq7zAdqh6ck=;
 b=wu4OyoZKJRlF/KyPETQIzeVn2sbiD0+NPhNWPwYdtjKTz4nfcR9P2S0biFjvlp4XgetTGGQNlKAbuK8dvP6NItbZmoeFEiQ8RhhA9nSoO++bZEigrL8po71afLTYINZKjNum1ZGxUqlaF1ckMo5WBixk8EbU8GzGHZgA9VhvWA+vZ2zb/1wKpIpafpAKb1uo9YPzuuMhn1mD+JMP327oQMYnawjb6MY3cY5H1rlFLVvK+jCHmGbdh6dXD/V+YCkc+tAYzaOq+vUCkrhVrmpYZGrS2ZINPsDk7UM4x1Lr458n2ggwPJlKY5iy98J4bmfzu5aamlYkRBpnFju56ll2Cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kZEbiVXS03mNnRFv56KGSZsebbrIWHC2wq7zAdqh6ck=;
 b=r/fMNrfRWWQyHVHg8z/slqVQCrEUFbBVSbHGeu2DiLkFzmVr99+7SiwuZ+0joaf9CuNrq9B0zXpMRV0wLIXl2Kfxch5R7mkZ04Sk1BnjokpdCt/LR8zENSF8Hnbmn4SjjENHzMd6s/FVcRgSG6coizIwX2g2umQRdta1e5z1dyI3M+DBcqGLpA16EsKEzNUIKomq37pPlHmXy/Wu4OOfOsQEijgBSGqhxSYexdCDahsMWbceP3bqRNJ1xzSfU/k1D8PUKu7+7iFgFOXYqxB+iDSO3eJYXL+0kZi8GP0JiCUAxcDGB1a9G4Rjcu3VfdnQlc+k0Lu+Dbn51Vs+rNIbxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB12230.eurprd04.prod.outlook.com (2603:10a6:20b:759::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 19:43:49 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:43:49 +0000
From: Frank.Li@oss.nxp.com
To: Daniel Baluta <daniel.baluta@nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	qijian.guo@oss.nxp.com,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	francesco@valla.it,
	f.pflug@pengutronix.de,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Steven Yang <steven.yang@nxp.com>
Subject: Re: [PATCH v2] arm64: dts: imx93-11x11-frdm: fix ethernet PHY reset GPIOs
Date: Mon, 30 Nov 2026 14:43:42 -0500
Message-ID: <179606781175.2091651.9884040394080220376.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127111508.2091413-1-daniel.baluta@nxp.com>
References: <20261127111508.2091413-1-daniel.baluta@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPAP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::8)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB12230:EE_
X-MS-Office365-Filtering-Correlation-Id: ed8ff84b-a337-4b4f-2e06-08df4f1a4135
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	csyI2U8AMdCdmSX8sD0PgGyhwBXqGpr1/IMg/a/1ul2Acsq6u8nl63cm0NcU/M/0h79uFQgcSCsI9yPppBq8+fd0OYJADlsFVusfCurTo3NW6sasDzN5TIfr/vuVC8li2JgHcRAWph0/1pegFhR8oWTPE2VxSvgD7jDsz71Lmu8K8LfmSCymSQSbnxqpDeTKPnxcN6tVMnRI0egEM02JvZ0e5Yvu9EDLDZM1MiYmJAMQQk8IeP/rw1Rvye/mFmvyWIn0Zzs5Z94pkk2XJAVRdGVWMGoho9vdNCeQ8qQ2e3Iq2w4mLoDa1hA2DlfoIh6FLZCT+Ysj2Ih50poYhC5c8ODrNcvJf817jHVx/dBUlcCtFIVH659yVveXoXWarnWXIrduRzX/Wgg6tySdY3Bj+ZpzFR64tOGOCZDFKv7hYQbHOHFhv0DNkYOHqj4AI+LCGCXtjjJSPM9afjq/pcrZwTZA6eZnJs0gy2PNVv9e3dvX1T3aJQcr4RRhf+SjeMy76f2jIIGKRl4XKBL+zE07quxxfqS+Zg/w0X5LKt2KKbpeFHZuD3+vqdJ7uUcmPYuunXPOTh5V6nWqMd66536Zf990RbFFe6w9GRlkbBOlAv4a5EZC57xiw4FiSMXHk1BO8BKBGqMCc84tPJkWx1KXYnWqWo3mAHPuUZPlMSbccQI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NXRFSWJBN3FrbU16d3BLTERrbWtnQlhiTXpUOEZpOUNKQnRzVU1UVVFrcm0w?=
 =?utf-8?B?WnNVbkt1OHZhQVFZVWFQWlI5MGhNV2FoU0EveFgxcmZLSXRxc2IzTFU3Smdz?=
 =?utf-8?B?ZGwxMFdpdjdUQThqSHkyemxJUHpVd0ZrZlZScVJ4b1EwaGo1WmdTeDhJZ1pq?=
 =?utf-8?B?VnArbDFJM3BJbm4yRSt3cTlpeU0rMTRSMGhUdStneU1QTXhpQk5VbWtBdUsv?=
 =?utf-8?B?cXJCbC8yd0hTNVVuRVhRTXVxMTVXcjFyTllJUytWN001RE82OHNCNHVxeHd1?=
 =?utf-8?B?N0pxVjNmVW8rcFVMZ1c0VnlyY2ZNM0lySUtOWWU0UG9tT2hLTHNNTkdGcytl?=
 =?utf-8?B?U2drajFvMi8xTzlaanhKM2FjdWJESHRQWmJnYUxIVkVBeHRXY2FxOE13c1Z3?=
 =?utf-8?B?eFJLU0NDYkVCQ2pFeWJzQnhYc0pyTC8zVTJtSGNUVGhQcDRqL0dmWTNBVTBn?=
 =?utf-8?B?KzhWcUh6RnRhcTRuUk5KdlhUTXdDd2E5Ymt3cjZhdG9DY0ZtNmZpdjR5WnlR?=
 =?utf-8?B?MldWSGtFUCt4d2EzdVY1eFltTEVoQ0trRVVtMm52UmlscXVRZVdMS1hlNk9i?=
 =?utf-8?B?aGpoSWRpcFdiSXNac0RTMVRwbTVibEFXS0pmczRWbnpDeDFBWGhNcnd3aFE0?=
 =?utf-8?B?U3F3bGhTNDMxZldhOXZacU5zUktPN0FpbDJieUJTR24rNXRWS1prWjRMblpJ?=
 =?utf-8?B?a0MvTmV2L2FYaHZBUzBZNEhlVGQ0QjA1MmNja00xZCtrSExKcDJDUXE0RWUw?=
 =?utf-8?B?cTBjZFdDcHZMS28zTHBqSUVFb0RpYklqdmNKR3kzZG5rODBWbi8ydHhsVVcv?=
 =?utf-8?B?YktaYUVjS0ZiRmxRVlFxamdhQ2lnWS85R1grazNjU0Z5Nkd4amY5OVY4Ni9H?=
 =?utf-8?B?d1N4QkZBUTVwUjNvMVlZbG5MV0R2Zm5IZTdnaDNoL2daUWtrQ2xBYlRqVHUx?=
 =?utf-8?B?TVR0U3hzbXpNQnNHekQyNkllZXQ1ZUJ2eTlVVlU4am9JUUNscUNpMXFxWTYx?=
 =?utf-8?B?cWw2czZZM1I1eVFTY3piaUJUbi9xaEE5UUNISWliS2JNUWorbXFPbklOUnps?=
 =?utf-8?B?WVRFcFhBQXN5dW80TE5VVHM1aGI4UGxhS1BORENRb29mUitueUh6bCtaL3lZ?=
 =?utf-8?B?cGc0YTNrNjhJMDNsWlRNbHpFTDdncGlFT3JxOVcyNDVtdFU5Q2MvMHFPcTNU?=
 =?utf-8?B?ZHdZMy9iSTZkSVloOHJPQzVZdkwrZXlPVjhZTE5DbDBwY25BQkFoa1pZQWVO?=
 =?utf-8?B?dEYxWVRUV1RXb3lySTFuR3R5Q1VYRkpyYXM1VjNrSWlaeDJ5ZWR2ZkFVVnVM?=
 =?utf-8?B?YXoydFdiSlBCNWhyTXdyVDlTWjFsZm9WZjFxWXBDa2d3aGMzZjdjVzIrZDFo?=
 =?utf-8?B?QTBBMWFzWitUMFQ4Tmszd051bjhIdVFhazlYN3YzUmlNU1NQdWJCNkNvTzZY?=
 =?utf-8?B?RTM2dEhOdWxCL0tvRHhhY0ZmNXVjVTRVSU12TGh1dENVUUJjcjhkREFpeFJC?=
 =?utf-8?B?K0pOT0pPQzlNYUUxTnJsTFUrbHAwbHFhU0dDczRWc0NqMWRtbGxnOG1TMnBu?=
 =?utf-8?B?SkRGTHZLektEZmYxMHEzUW9MYTVUUWlNVHEyS25zbEJYd2pQSFcydk9USTNp?=
 =?utf-8?B?c2wydEQ2dnliOWZFUWRPQlVCZXlpQ3ZxOGtLc0k1ZG1WRHlKY083aFNyWTk3?=
 =?utf-8?B?YWliOXlzZ3IzZmdPSzR1d3VaMkxycGFuN3hoSnhKWnZPUDg2NldsNFp4SWg1?=
 =?utf-8?B?VUprN1FZaEp0UStJNCtOUTBYYjN5b0ZicHNaeHdyNzIzZjZnMGRzODBmMnM2?=
 =?utf-8?B?SVVvYzNBZldLYk1sRm1kVEJVcVBHbml2elJoUEZsSWMzUXZrZDhrK2dIS2xk?=
 =?utf-8?B?cncrdkMwcUR2QlpxMjZhNlZFeDBtc2lQTVRCVFlsSitJa1hWdVBqblN5NEVR?=
 =?utf-8?B?cThwNitvZWNaZVJpMVpBVjdPT0NUNXhRK3pZSXdGenlzTjFXTnNHNHM5eEVD?=
 =?utf-8?B?d3doT29JU1RLSUl2R1d6SzlPcEJhekt5blNKS0Y4YWRZMjkvd21EYy9idGtI?=
 =?utf-8?B?dHJXTjE1Ti9oTk1yamU5bXRQL0dPNDRkeGFRQSs5UERrZWZTeE9LSHlkbWRB?=
 =?utf-8?B?Tk0rUGlQbDRKTDdhanpCS3lTaXFEemxSdGNoeHVMTVRBbFdLeHRQU0RhcFJr?=
 =?utf-8?B?L2ZQTnhFMTBpaEYvUTMrdFBUUTBZcURxUk8xbyt5R1MrOWw3UXJYL3RQOHdi?=
 =?utf-8?B?eW9NSjZVby9VbzFXbFB3UlMvVDF0ZW9PS241TXFlQ2ZPb1pJcCtISDVTYU9s?=
 =?utf-8?B?bHYrTVI1d3ZETklZVjFLUER5YzV0K2VQa3RsdllrTDZNMTZDSGJoR3d1WWRy?=
 =?utf-8?Q?01XcrZRrYhZXSuORFm2+cZUjc3aSZ4GuYd3Rr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed8ff84b-a337-4b4f-2e06-08df4f1a4135
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:43:49.2564
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ctFidSZL0/esRQc3rssqiKgbcHRy7BQegL7RGv0E+UGSjLLI8tSv/3/e7UMpdJe8WsD46aDxLCngQ1RmYWrOImwftwsJseTPWjXFeaiQ6VhFNIdRErY1gBeea+Pb/vwz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12230

From: Frank Li <Frank.Li@nxp.com>


On Fri, 27 Nov 2026 13:15:06 +0200, Daniel Baluta wrote:
> The reset-gpios of both ethernet PHYs point to the PHY interrupt lines
> instead of the PHY reset lines.
> 
> On the FRDM-IMX93 board, the PCAL6524 GPIO expander lines are connected
> to the PHYs as follows:
> 
>   Expander       Net name (rev B2)  Net name (rev B3)  PHY pin
>   P0_4 (line 4)  ENET1_nINT         ENET1_nRST         ENET1 RESET_N
>   P1_1 (line 9)  ENET2_nINT         ENET2_nRST         ENET2 RESET_N
>   P1_7 (line 15) ENET1_nRST         ENET1_nINT         ENET1 INT_N
>   P2_0 (line 16) ENET2_nRST         ENET2_nINT         ENET2 INT_N
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx93-11x11-frdm: fix ethernet PHY reset GPIOs
      commit: 4fc23166c048fec61d94c26a0815102cf995d394

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
