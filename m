Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658198;
	b=OCbkmVIjVt5XBSs0SyhBx7W1BBOBtjGMStAxN0Bv4wNCVThhWzpu0RT+MSYqXWe07D73
	 YgUvwu7mYqB1ZQaM3+PAQQoujgPEjgcErL1VbEbxwVO11F/FsUeHB06dWeP/93XFIz9UR
	 cuTsCBneNhm9gOqOGggoKnCqhybNaXXPXDM5nP6mn0FnjX/FfzCDZcq63+kxhHibhaJvD
	 JmWQjiMI8TLx+QRgO2KmgzhUHzqWt/1Kso8ckZGQdS9q45CcSzoxMzyyOMq+gUuVyW4HY
	 Dr2uOKU3y/J2UtMHwoLl23Fcu8+YvGIZEv0o+yD4+R6sNEcyXfZPVe0UNw6D8kRKfsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658198;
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
	bh=3WRZTK9lEX2nIrYlcXFxZut2SKS3HUVDD31oHOiNBB4=;
	b=4LBmj8HGk2mKdEVdW652NV0yKmkmEgx3a1Ms3bmlCwSZCQfsLb6CkIuq5B6FwqulEDtm
	 o/i2uoeO2LVlqEbvdKQKWUtyTTl0RGc51vdQAGmgXxfh3j5YSWY2um0IG/o+ivFcBejOv
	 /MPNcq4dq7Z9dJZJU2rgrK6HbIHlXWR9d31iTM5cFE4pRrBCP9esdTy/hNHJU5Uvwlu5z
	 D+81W1yJqGJoWFMg/RurL0kn7SsL9v6YgWbQB6EMbxucxoHrq1/nHoAltze4ABLMMi9vp
	 CF1o1HD2J8LyzmEW2GR4R80ZjS5YNP7FdIeiBLqhuhmJ29fe/JtEP7qpgpiFD5XCu7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ddYoD4Xb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012046.outbound.protection.outlook.com [52.101.66.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE26606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 15:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ddYoD4Xb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uyYZ9GDd8pZPrPlN08KAz+QhSCbPdHZVNwvC9muebgxmkgCVhDwC+xqifaYbOMkxxMpRstUVLabgoAoSbgorgDa9054YoJprHfrBaD/WCZV1vuyiYzG03ydVIbw5c/jGsdSLmKh+tZuwwVjr6hM/XpfY3tYAA9//N+DgpP5KlIwvlivsPLozdPthqiJDW04KKLyG+L+aDbooVl7PwV3GGP+xBWOaAepal4FK+yq/3RCQqu+ze5VP92EDNDF42Vbl5x8MI3xo6hePsISsW8D5esR49Od0TF+oIRJ9vmtY13wr63YQCkLkH8uh4Frx/tdUPhuL0nshvYz5dWsG95dUbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3WRZTK9lEX2nIrYlcXFxZut2SKS3HUVDD31oHOiNBB4=;
 b=POYxITabvaGrLjY+9s3fKs8+gpZxy4gJBwATF+B74Z5Z1/d6H/6kgkucj85AMsfWlXi58MwrE7SFLlQlekPLmdygDxj/bDAA6MQlpHOrDT6Jzr+hCWngqAaXHlLWXemJBjadsXpvQjL+mWMEsJsLNwuSO644UBgXk6sU0iFP1g3IEr3hgRl0W/t5S8p0Ty+v5izgy7tcvQmFG7uQ50OHV3AUE0j7111FE9TdfLQBJ9igqqvlkL562CuRXxHFcMFzOuxYo1Vg5Guqt5eN/FLbRV4SMRsRA1KbaqHNktEhb70BcHI9A8zN75u9PVdZo50CT7sQ+GMVyDOPWJFAgo4AZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3WRZTK9lEX2nIrYlcXFxZut2SKS3HUVDD31oHOiNBB4=;
 b=ddYoD4Xbzf7X2+zni5dOdBKEtaVHHdVcVOhMj9hoy7LitpuJ2/x8+R2NJx0+5KOWHgeBgFk2NImfHkVncD/r9l2zYX/OZPHe9o9eZOh9iVxGrjKZXjvIYtMWmIlbgx7pXcTwJze78ZVSUZNT8kweP2bbiPEWnIEjojYiGCVgN6dJ5C8heQb3FLCDe33pq4xXYp0i6w7cQ84AzNXt3crUckOPRtX3bUVaDubrz7d2pz7zUiAW7QW1T8Yvpbx50dRSZMWZJwccte9u+P2tgLtOd4t4uitvhDmmt6qfFuJKN4v91mNfuO+1baLSiBo3fOFkuBEB/yax3fX8MoRda2cvWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB7091.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 15:43:13 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:43:13 +0000
Date: Mon, 7 Dec 2026 09:43:04 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mark Brown <broonie@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD
 option
Message-ID: <axbUCFv0t5ZMbYgb@SMW015318>
References: <20261129234207.138115-1-pmazzini@gmail.com>
 <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205014712.44844-1-pmazzini@gmail.com>
X-ClientProxiedBy: CPAP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB7091:EE_
X-MS-PublicTrafficType: Email
client-request-id: 644314a4-44c3-4e5d-826a-53a147f84b3e
request-id: 6ec5436b-3c3f-4699-76d4-08df5478cd7e
X-MS-Office365-Filtering-Correlation-Id: 6ec5436b-3c3f-4699-76d4-08df5478cd7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|23010399003|7416014|376014|1800799024|4143699003|11063799006|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cNUvpvHBxbOnTP6CqtnlrwRj/2VgPXw2i9X0YUH23Xq9lT/yAR73I07sRKO8BEDeV+RT+iKdbUHI6lChiTzJwhGYQE4fSApp+KGnSwVNMQmLx1+q99+lyWHrnv3/VXeCGtdNh7EsEjn6Xn52FTbq0rDsMOFMXnGcutUZ0D3koLC/E41EiWq/wb3UQebFU9WaBTDD/5K9j0QyW57LrQDuzFSQV5Gp+D2Gn4lot5pMLIduclxspAoJqR5918Az7DAjdRhXPHz4nsrGUc/liCggyXQICBMDXTbngz4JkjQwGSCDYsOVOo+P1KfOlKDGvsDwK43hI5tTaQ4qm7tHC6yLhpuarvZnAWTblZFfAydNpB/o9H+17Og/nhoSnNQToW8fnRLqhyFWL/jDVt250B4Y6AAPuQdtlvXS0e+ENc9IV5/2sPWHu1CqJ0qxF1Xj5qVDEk8A0kPktUdgwvu2Q9eq+tKhG7pkNV7toHwa3xJTDF//eK1nU/GS7R9UuATG8begOkXdhSuIXz0TKutnmcWeOwQ305qDicUW2n7pkLQYTmz200MldXvYv4rg7yNAEG/T3A3WrCIwl/0bg7cqZUxVKiyOjwaUyr7O6b0wky4+8wk6H4SIfZV0Lut75LrQQv6rh3K2U1CWUT0i2SyMec4qdeMDoYZZSXZzhgbHyWdgmnU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(7416014)(376014)(1800799024)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f2fxnH+UAS2T8Qo9LLQp50Z9UEd3UOBiO2rvCwxduQCJVaMiBwyMaTzzZVtB?=
 =?us-ascii?Q?C1PDph86zSCeURbDq+rcui/kV+22ydBMdVDPVH+1obgGFdjjdwRxc9Ly0gmi?=
 =?us-ascii?Q?jQAchhuym28tAhL/cwCwHBxPzMnuQRds1NQhU0F0OSYbTyEXRJRYk9V+T3J0?=
 =?us-ascii?Q?nHlJpP/CZPSzVsWjSq/2KDMHlfsFVtFyMFZR6I7Jw+Bs7XAo50AM+qPuVzDA?=
 =?us-ascii?Q?DyOLJWQFC/SuQZzoyzQOHWPWMq67+EMJGqNrxB8UW7lw9D2NvmlI6xxMl8tm?=
 =?us-ascii?Q?SyxqOwEZXafbsXX9cYM1sdyw5X3F/3CsCOcnydzZV9p2qe+HWNxycVcmX/uK?=
 =?us-ascii?Q?O4JS6ZSYzLFijDMA5vf1OLMC1NleA5mZ6/ik3GsU8DbphyhYfoG9sk2E1AlM?=
 =?us-ascii?Q?8cP6Bm1DRVTTfJE9AbdyepqRTi7kIVgbY3IWOwOKWRzxXJk7QFwyFb0HcOqZ?=
 =?us-ascii?Q?Xk7ojWaBURTTqjyAMxU3bJ+tkmHd09CeQ1U9pDBJTfkqQEj/4NFUIU9xvjfc?=
 =?us-ascii?Q?ICbQT9Ju5iVfhWscU+xwRhqD1K1G4KwNTToz8/xP/jaNuolJ0XD3mcA80PcZ?=
 =?us-ascii?Q?ass6X0gb32L36sSFFAgEgjjMA6x+7u64hCl9Ziz6no+XkqHYlMA9jpcqh+dG?=
 =?us-ascii?Q?OhuoqUAhoENIkLAcUOKKQjvuEK9nwh1958hEnbdSTrjZx2ufcEWp2i1UXnqD?=
 =?us-ascii?Q?OaGI2/zrmIy0fm3XR3ynJWKc1CG+YTIrNhZCX+pwJQIuXd9YkZCk04VsWMVN?=
 =?us-ascii?Q?EmpGkHKJUCkiDxnXo1LokoakhSSqtb8RnMG3QcNRh6Oj+kar6NR0ANVRiYGs?=
 =?us-ascii?Q?MlJbPoE0dFQ4sgQnQKM04Ldy1h0fdMORLmCW6XbZ6N7lBmq5dCQNVUkrrjwn?=
 =?us-ascii?Q?VdJvbS28/Lkm7Hb/4Ql21m2JgZJYTXZCMMmJHMOzY8NDOigk69qRtd5K0s0l?=
 =?us-ascii?Q?qTR7NfVVz0OTFHzl3ess5Ica5ajoWypuS0Vd77jyZrea+knHFdTmluAjGGQT?=
 =?us-ascii?Q?rqhMncrSUuhUk+XKy11LdDk69O7xXrktGwZAdkWlVrFwvzfQMLWywcjPhAQP?=
 =?us-ascii?Q?KJWZKanXn4bNIE4U1FtqWHhqoF1YiYEVvxcROka19Ke07EhQkeW5ccht6YSO?=
 =?us-ascii?Q?bBB3HJc1N8ZyW+DAIjITHXeXpt67UlmQDzQBO+6ErAbIfaZoyfvuopH+pTvW?=
 =?us-ascii?Q?I69J8By7i8OlmjzDlZKEJEE9KWlADbi/EiMZ4vcnuyguHMAQYcYQovdKXcBi?=
 =?us-ascii?Q?8on1xaHuQptro5FEbvAoCENkWXRpbTWGFTEOB3PyQOIg0r5N8X108mYlkqmJ?=
 =?us-ascii?Q?Jh/jI2vRODG2V9h2ChNm9J6Tudp8G902NAjj1BUwr0H9z9TsKuhofN22TPVB?=
 =?us-ascii?Q?q0Chjg4m0CVLnSTOYgCsj0nyTAgzVCl9NYlKFYnpG6GnIKmrAAde99pqvIBy?=
 =?us-ascii?Q?vZASjaE8N+qnSoiPVp93SYFIf6l5sYmD53hQ37EqlLgTP1I+XgEyCT3HdZZ2?=
 =?us-ascii?Q?2nc6mZGW1rKFR/CIM4cl0WGto7oR2LR7napLV8fYHkqYCf8fQpN9ebTNPxcJ?=
 =?us-ascii?Q?NTI6qkPCkQObOlJcyWV64jCUr0qfCAgKjcc9jsIjgiyTnlqY3pBhWV0IdJRP?=
 =?us-ascii?Q?6uRTRzLZuHGyXO76a5vGmhdTfc8OpnN0J5ef3J7kb2d+IDYPkMHZU88FLUvC?=
 =?us-ascii?Q?saUv0XcDeJ6fQ7Zx95D+vaDmGVzbDcyRFVQoCpyQeqrcKoGvIUEv0+CZfpUG?=
 =?us-ascii?Q?vHPF6cEYEYsPJmV4JWRie6+9IRh6nCaTcobIaccH8iUMeYnVX4Ou?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ec5436b-3c3f-4699-76d4-08df5478cd7e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:43:13.1087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HtLDQlhXTGFMnbLXE7CnsvD3DvHV9w01u1dIw4sBkyp5zN0/Zc1tAt+Ko3UdRGgkiLai4aLd3tcEzWapPK/M5PHuWvpno46mhFYYGHCeGPPfaCusYIehFMr3dBoAuOLC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7091

On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > The SY7636A is no longer bound through an MFD.
>
> Hi Frank,
>
> Could you ack this, so Mark can take both patches? 1/2 is acked by
> Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.

supposed imx_v6_v7_defconfig have not dependence with other patches. after
other patch picked by maintainer, I can pick config one.

Frank

>
> Thanks,
> Pablo
>
