Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921375;
	b=E5Mx1xPoG3Y+k9cMNX9Z0Gux9NTJ1upI8aZ36Ho4l6IcDxQFeLuKL8734k2D5pJdWQlE
	 /X/cFxiZbtMd+Vt0aDUEYNgGQ1Ap8AjKwYy3dFAQpViwmb9wngBg0DPljCqMidH4FlGtp
	 i6UuwQiF4URC0ic/zl6VcOkEkB6ehd2W5An9siHSgO7P3N8AWvvqUZJlcSb39Dryr2urX
	 7tb61HguRXrRLsokJHAnkXK2V3BE0/SZQuahnRmI3KugzayvEBQPX16hdRB3kTLnCR+f+
	 AtNTGHTczpGuhmix9DqSmYQYn/UtJ2RIDUFyGeyXMssY7kCgy2ox+wFh8CCK2nCfY5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921375;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=fZ9Bxhgj8UkGqvpKYHDqnMi5zWnFHKSm4pq1E5pF+dc=;
	b=LXKnBNf0gRQLSd3olQ65ESRV0vUk+x1fgO7P/PV/NX6xCHX5wEAA5o9XxivI7xP3M6sx
	 Gi2IMVQ3ZH7OjBBH+czn3nDyew0H256kJ2v3hWrnVod8p/ZU/M5ESGQBz3WUG/vRJWmdl
	 lMwNfoZOcEr835B0QmWfE3ZAd/xdnnxTBOK3AIqBOGGiNt45m8QR6jaVfI2bArc0YzPlk
	 jm4QE51cjS8wEHvzyjs3q+WvHmobtm4XTd+DEg/Z5A2r7I1Rx2+aqK2rI1WtErJy9L+ap
	 PthGlZBg4txP/83Q0HJquhDlBbE+auR9ihE+fi0gDFhoXeHn4nXQVejOulpRmjhLS5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l7fzTxRt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.22
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013022.outbound.protection.outlook.com [40.107.162.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C72E606A338
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C72E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l7fzTxRt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MKHwmx38O31qWDDchwpkCo6BUgWaKOo92Acs2RWs4RRXEm5z9To1BTz1FzABpD1InpLew6cWG92xaqNtkIFnsWFqjZU11Kulw0TPKk3CNBnnmvjaS3sJUEmSrNryzYM+IWHx+TwF8Bm6wRZRAL7ss9V1A4e/vLTHpohOe4FSYwbNtLQkJXYccZYihkFtIi11rLlRWdv2ENfqdYjJBUE+iMUQtzTKvQPt0JYedaaZRDg0vgp692kNjTl4QhY5b+lPWyaDOr8LPMjppyXW7++awmm5S8z3G0Qskvq4K3GjQohA+Hj1WLMvEDslL24Lc9KFE3OLwKEZgZf66Xco6R4g3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fZ9Bxhgj8UkGqvpKYHDqnMi5zWnFHKSm4pq1E5pF+dc=;
 b=kqsqT4WPs7EJ40025F5jcr4p9SGIx6qZUtp7VY9r1sD7LE2QIM9Y7X34z1iJzGtJNDI+qKDka73pVVLkbKq+E/7W0uRhfNc6jsy48MUhAdPh2rWMOytQcnMro5wPohony2cLAronTrxsqbnps8mF3rTnTVXTNMbLLW5PEOmru9uwYdqtaJQpg32wRtuQh9t9EwxM4MX+bcuL6eiEh0FzfL/lTExxEHlzWid/Zofp5J4cX8MVCNSs+Bc3X6ledisDgMV4zcGVfdmGl1x4kw98G3kAbutaHS+1CyhIAEJliy4eG3b0SjYHfZxjvq0meJ7FUBqXzi5HbWnNgKsYBI/5KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fZ9Bxhgj8UkGqvpKYHDqnMi5zWnFHKSm4pq1E5pF+dc=;
 b=l7fzTxRt8L8mail23Pmba+nWKRY1axbeBztcWHPw54hE9NaPltXZ1M9oImn8Va9jzmA8eFztEyf3gHNknLxWV9dXPeYC6obDK7I6vV96wQC895Pl8Gp27XjR8rbAEa+xhT99WoYcrOQi8tfF5LL+OjfCaF1mD81JqX/DBx15LQM0/60oR6+8qG5g+AQaDLPwGgspjn114TGifcfnIjcecn5JF5POCNqIYJlK8z0oOFAc3xUJRCdU7YWbMZkW16yrcRlAp6+mlYWFWIwPGeqKp/YZad1eU4bF5jxlxLuLIfR8wiZB4OBeKeTp4wgB91HJQp8YHWkQyZOe1JxRsjKZiw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by VI0PR04MB10102.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:36:10 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:36:10 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Tue, 22 Dec 2026 15:34:45 +0900
Subject: [PATCH v2 8/8] media: amphion: Restore VPU setup after power loss
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-amphion-pm-v2-8-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
In-Reply-To: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2P153CA0014.APCP153.PROD.OUTLOOK.COM (2603:1096::24) To
 DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|VI0PR04MB10102:EE_
X-MS-PublicTrafficType: Email
client-request-id: 35f35a93-3fe6-4ced-8854-1d3cd555e38c
request-id: f4fa637b-8686-4b85-3431-08df5ff5de09
X-MS-Office365-Filtering-Correlation-Id: f4fa637b-8686-4b85-3431-08df5ff5de09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	CRRr4XIc1g8McLpMq3VDN5PvEDlE5caTwLl2ffJMBKmPdHTg3ZkC6QU2Xr3kYM4WRpCG1aew1iGcjt+xC5GwFBe8rnlQ4zDhdczY79f8P01BKxI7rnNmVB0JaYE/2Z7fOEsJjP5IP7juB1iwp/UjBcF9l4GDpzK68p02y3Dw+iM0GUqof9mcSUBZ8VNZL2opGwE+FF24gfA2sO16rJQEh6l2a54CdHmEFfZWzwsEWDa52JCe5VKuUIYskMgsYUziGViWhgbfrZ+VOoPae9UETk6zVieExCgvhFANQ/Ap545YuFaZXRRB2b6UcKYypoOA1fyMCqxpwXTq0MDOZJONrrAoSjp/J0+2rbAe4k/MQpjlLtvlgSPelt854uIRxIRgvjsX97OwuiqX1LnDdKnwVo+g/B749eDR8Lkjg1fxYnAvcCTlPtM52xn5TE1L6YK1357fwBpTfkn5ub1C0kTqOgqnU9E5bCPPX0GjIUmb51FbCLN3DpwMY9MZu2HAYQL3KMJeYpV2NnazLQdf844Rq/sesguh+AkEt/J0SNHW6dRknk7w+1RK1DBhBTo3MKGKwJvs4Dxk941exR82kfDjl4dRrl9GBAbsF1Gd1kZ+VCJbZjRJWpxyi9Kp/4j+jfbbbKth0ydadXuw2sYZxRPZaep7LQIinf2So9rL9Uar7QU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NWx5bmJ3SlhYeTFEVHhEbnQreXNld3RYRjFabEVTbFNlV3Vwb3RTbEV2NVRq?=
 =?utf-8?B?cHNIWW1qbnl3TGpudnd1WVVlT0xycVNvVU50SEFubzhQb0wzZGd0NkJNZ3l2?=
 =?utf-8?B?TXVNWG50Z0F6M3RKZVl3bkVaampxWXVIdjR3NzQxUUlxSFIvTEk3OVZ6Rld3?=
 =?utf-8?B?Z1NnZ3dhcjBaRThLc2dPVHlVZFUxNm5uR3BBZlg1NDNYRjMzcWFoQ2RVWkJL?=
 =?utf-8?B?blZMaHhXR2dvWEdTbHJWcVZjWG1xbWRicTBTSjNwU0NEWHE2OGNyUjVzSnpG?=
 =?utf-8?B?bVNKVldQTUpwYlE2RzV2d2MwSFh3UVZhKzRBZndqay8wZ200NDQza29DcGhZ?=
 =?utf-8?B?aS9scXJ1NUxVZW40UlkyeHU4ODYvdnZUZlVQTlNPRUZRbGdEMENqMVlIY3ZK?=
 =?utf-8?B?MkRlRElEbytmTG5kUTJTNDc1Tmp3RldBRmhlT3VxTkNDdlRLaGE4UlkyeXBB?=
 =?utf-8?B?YjhxOEFvNC8yVVBxZUd3UFNKNS9LUHZBVnp0ZWc0aEFXVVE5anFWbkswZExD?=
 =?utf-8?B?WlRiL3NydDhXdE5oL08wSUF4YjkvRTY0SnhlRXd2N3kxR2ZpbkpIY0Y1ekd4?=
 =?utf-8?B?M2VVcGtOcUZ1UWIzRTBOWExVV2NKS25TaFRZZ2xqOTlKMUo1U1ZWc0J1bFRv?=
 =?utf-8?B?Z2VDUjQ5bnBEMUxyQnROQWc3KzB0L0FpQkdJZGdhWCtBb3RiWHNIZ0VtYjJa?=
 =?utf-8?B?SUluTmdiMkZwUXh3a25tWXFwYmpaT2xvZVNuRUE1SXFIc2F1QWlINWo1cTBa?=
 =?utf-8?B?N1JQVjVvUVAxb2FFdURlVlZnQW9YUDBYRGpUd3dNUFdjTGpqbTFVL2hsaWFH?=
 =?utf-8?B?ZVlON3hhcFY0MjNnK3FqWnB3UGxvWm00ZDVQR2c4emZlUFpWVW9vZWU0dGUy?=
 =?utf-8?B?STNteld5LzRVY2RDb0NYUVBFdWQxWFI1WWdjR2c3NmhwS3I1YmFscEx4K21s?=
 =?utf-8?B?SENLekhJT0tpZk1maG1RYlZWRUFETzBMa2hVUFEzNTF6dnk3NVhpdDFETUV6?=
 =?utf-8?B?M2xmR3RVVjJ2bmpBdnJSVGh5aVREMmIxbm8vVW4zamdpakh2VGZ6QmNJT1p1?=
 =?utf-8?B?TlhlZFh4dGluZHRNVmc2TlE2VVpndXB0clpWMFpXWnlCcTgzRjROSXU4VXdi?=
 =?utf-8?B?bDdyTWRVUHlNOTRRa3VIcjBGZWtRYmRSNVhPb295QmdGQ0JDZFRHWEVMVE5y?=
 =?utf-8?B?SG1zYnlXN0JPbi94MG9tbHFEUGxiRm9mS0RUUG82MnJaL3lHRm5zcFdJTzJh?=
 =?utf-8?B?TmRuM0RkT2FIQXB0MFNaVERaRmpRTVAvRUpwMUlKemVEN240QVVrcG5nd3RZ?=
 =?utf-8?B?M2M2RHd6VlZsaGUzSlF3aHNCNytJeTJRS243WVE5NzZLQkFWUnJZaFBTWjNY?=
 =?utf-8?B?K3RyeS80czZsTXRGYTNFdUZBTnNXQzgyVUc4VGJKc0ZNVXhDUEVKYldQa2lY?=
 =?utf-8?B?eGRXNVA4WElOQm54U2ttYzZtQ3h1OGN5NTc5UlNBR0l5bHJrN05GTVV5ek0r?=
 =?utf-8?B?cXJEejhvM04veFpUb1lnZ3BXVnN5WWxXbWpRWkVjcU1uRnAxeTlpaTczN1Zh?=
 =?utf-8?B?WWI2YkdvTGJnQ1pwcVE3UGt0bVV4cVJEWkdoME43VUpyUzBMV2ljbXFvMHRw?=
 =?utf-8?B?TlhiUkxwUW5HSkc4cHFqMG5pVjFZdGJhQWNDZVJUY2NnNTA2TVJaRlBEMUdX?=
 =?utf-8?B?TVlYWDFQU0ZtV1F2OFBBdmU2bk1HSnVGc2Z6SVNQR1k5WnEvZkpxOCtQYVdo?=
 =?utf-8?B?YVFzZVJ6QWtaV0tUTlcxYndvQzVLY3FWU2o1R0lidEM1ZVMrNDZYYnJGY0N1?=
 =?utf-8?B?TGZkK2pCZUtIRXdhVjI4Z21aWnYrWkV0dGk4UDJvUVV1bTczZ1plc1VVSFp1?=
 =?utf-8?B?NE9iblVaZW9EMDhrU05iM25lZXpFSEZ6N2xzaWpZdWVjRGVqUTFqdWhNdUFX?=
 =?utf-8?B?MGthaStDQzZYR1RWWGQ3bEtRZE0yRUNCTW01ZU5rbmpMb294N0hJTmJwYit1?=
 =?utf-8?B?Qk5udjlBeXNJNk1iT1ZXeDcycDk4aW5hcFFGUlNteGRiNFpPcHRKQ2tLYVdp?=
 =?utf-8?B?T0o5Qzd1aUhTS0FKTVZEc1ZRYzIwNG9xbHdMdFJvWEJZbTMrQ24yOVdENzZw?=
 =?utf-8?B?VHlaK3pNQVU4dmxoRTZqak5UK25aSlplWXF2WUd1Y25BOERRVy9hWUt2NEp0?=
 =?utf-8?B?TGJiR1NNL000VWJZMnlFcEMyRWxoRjZWWVljVHYzN1BXSTdna09BdFVVL282?=
 =?utf-8?B?R1dMbVNnbVg1ZFJNN2JBZHYwUzdiUVBLUk11ODV5T2ZuRXZ4UTE1SDBGUkcz?=
 =?utf-8?B?ZDlRZUk5VGZCOUczaEltZVJpVzg5L3VLWGt2UTViQVhCNDhsRTg3K0ZFdTlD?=
 =?utf-8?Q?X2foCnF1VzCedjNCONCj9xZNoVS6+bD09kmEZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4fa637b-8686-4b85-3431-08df5ff5de09
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:36:10.7760
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ebjK2t65I3Io4yylq8om7Y9MtRFryEL0N/UYOs26c0TiQVM2ffuh3zUuJvQpy6RG6XEtJS0UnJUGv+/Qa2OumgJaU0PHnuArdCgqJ6Rz60Na3NvZaf+87FukmOK27Zvm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10102

The driver keeps its hardware setup references across runtime suspend.
If the VPU loses power, the driver still treats it as initialized.
The firmware can restart, but the decoder produces no frames until
the hardware is set up again.

Tie the setup references to runtime PM so the configuration is
restored on resume. Serialize shared setup so it completes before any
core starts its firmware. Reuse the runtime PM callbacks for system
sleep so the hardware and mailbox channels are ready before firmware
recovery. Release these resources on probe failure or removal if the
core is still runtime-active.

Fixes: 9f599f351e86 ("media: amphion: add vpu core driver")
Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/vpu.h      |  1 +
 drivers/media/platform/amphion/vpu_core.c | 42 ++++++++++++++++++++++++-------
 drivers/media/platform/amphion/vpu_drv.c  |  3 +++
 3 files changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu.h b/drivers/media/platform/amphion/vpu.h
index bfd171a3ded4..bf6415195609 100644
--- a/drivers/media/platform/amphion/vpu.h
+++ b/drivers/media/platform/amphion/vpu.h
@@ -61,6 +61,7 @@ struct vpu_dev {
 	struct platform_device *pdev;
 	struct device *dev;
 	struct mutex lock; /* protect vpu device */
+	struct mutex setup_lock; /* Protect hardware setup and its references */
 	const struct vpu_resources *res;
 	struct list_head cores;
 
diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index bfffe05701bf..f49eb07169d3 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -263,6 +263,7 @@ static bool vpu_core_is_exist(struct vpu_dev *vpu, struct vpu_core *core)
 
 static void vpu_core_get_vpu(struct vpu_core *core)
 {
+	guard(mutex)(&core->vpu->setup_lock);
 	core->vpu->get_vpu(core->vpu);
 	if (core->type == VPU_CORE_TYPE_ENC)
 		core->vpu->get_enc(core->vpu);
@@ -301,7 +302,6 @@ static int vpu_core_register(struct device *dev, struct vpu_core *core)
 	}
 
 	list_add_tail(&core->list, &vpu->cores);
-	vpu_core_get_vpu(core);
 
 	return 0;
 error:
@@ -316,6 +316,7 @@ static int vpu_core_register(struct device *dev, struct vpu_core *core)
 
 static void vpu_core_put_vpu(struct vpu_core *core)
 {
+	guard(mutex)(&core->vpu->setup_lock);
 	if (core->type == VPU_CORE_TYPE_ENC)
 		core->vpu->put_enc(core->vpu);
 	if (core->type == VPU_CORE_TYPE_DEC)
@@ -323,6 +324,18 @@ static void vpu_core_put_vpu(struct vpu_core *core)
 	core->vpu->put_vpu(core->vpu);
 }
 
+static void vpu_core_release_runtime_resources(struct vpu_core *core)
+{
+	vpu_mbox_free(core);
+	vpu_core_put_vpu(core);
+}
+
+static void vpu_core_release_active_resources(struct vpu_core *core)
+{
+	if (!pm_runtime_status_suspended(core->dev))
+		vpu_core_release_runtime_resources(core);
+}
+
 static void vpu_core_cancel_work(struct vpu_core *core);
 
 static int vpu_core_unregister(struct device *dev, struct vpu_core *core)
@@ -335,7 +348,6 @@ static int vpu_core_unregister(struct device *dev, struct vpu_core *core)
 		core->workqueue = NULL;
 	}
 
-	vpu_core_put_vpu(core);
 	core->vpu = NULL;
 	kfree(core->msg_buffer);
 	core->msg_buffer = NULL;
@@ -713,6 +725,7 @@ static int vpu_core_probe(struct platform_device *pdev)
 	pm_runtime_put_sync(dev);
 err_runtime_disable:
 	pm_runtime_disable(dev);
+	vpu_core_release_active_resources(core);
 
 	return ret;
 }
@@ -726,6 +739,7 @@ static void vpu_core_remove(struct platform_device *pdev)
 
 	vpu_core_remove_dbgfs_file(core);
 	pm_runtime_disable(dev);
+	vpu_core_release_active_resources(core);
 
 	vpu_core_unregister(core->parent, core);
 	memunmap(core->fw.virt);
@@ -737,15 +751,21 @@ static void vpu_core_remove(struct platform_device *pdev)
 static int __maybe_unused vpu_core_runtime_resume(struct device *dev)
 {
 	struct vpu_core *core = dev_get_drvdata(dev);
+	int ret;
+
+	vpu_core_get_vpu(core);
+	ret = vpu_mbox_request(core);
+	if (ret)
+		vpu_core_put_vpu(core);
 
-	return vpu_mbox_request(core);
+	return ret;
 }
 
 static int __maybe_unused vpu_core_runtime_suspend(struct device *dev)
 {
 	struct vpu_core *core = dev_get_drvdata(dev);
 
-	vpu_mbox_free(core);
+	vpu_core_release_runtime_resources(core);
 	return 0;
 }
 
@@ -779,7 +799,11 @@ static void vpu_core_resume_work(struct vpu_core *core)
 static int __maybe_unused vpu_core_resume(struct device *dev)
 {
 	struct vpu_core *core = dev_get_drvdata(dev);
-	int ret = 0;
+	int ret;
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
 
 	mutex_lock(&core->lock);
 	ret = pm_runtime_resume_and_get(dev);
@@ -787,7 +811,6 @@ static int __maybe_unused vpu_core_resume(struct device *dev)
 		mutex_unlock(&core->lock);
 		return ret;
 	}
-	vpu_core_get_vpu(core);
 
 	if (core->request_count) {
 		if (!vpu_iface_get_power_state(core))
@@ -821,9 +844,10 @@ static int __maybe_unused vpu_core_suspend(struct device *dev)
 
 	vpu_core_cancel_work(core);
 
-	mutex_lock(&core->lock);
-	vpu_core_put_vpu(core);
-	mutex_unlock(&core->lock);
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		vpu_core_resume_work(core);
+
 	return ret;
 }
 
diff --git a/drivers/media/platform/amphion/vpu_drv.c b/drivers/media/platform/amphion/vpu_drv.c
index 9c6f32c5eae9..e63147da4876 100644
--- a/drivers/media/platform/amphion/vpu_drv.c
+++ b/drivers/media/platform/amphion/vpu_drv.c
@@ -96,6 +96,9 @@ static int vpu_probe(struct platform_device *pdev)
 
 	vpu->pdev = pdev;
 	vpu->dev = dev;
+	ret = devm_mutex_init(dev, &vpu->setup_lock);
+	if (ret)
+		return ret;
 	mutex_init(&vpu->lock);
 	INIT_LIST_HEAD(&vpu->cores);
 	platform_set_drvdata(pdev, vpu);

-- 
2.54.0

