Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797822640;
	b=MtC8iUXi5QzzKqucZH2rQ1Wxpr7RxVi4hVjGd6p5d1CWDWm8kPihJydRWMdzTMCuzmsq
	 1Ji/+WZ5MbzFUoCL3Q6eM0k4Lz+IPxgFz2J6Lpb0zqUJjNtYc+3XYhY6k20nW2aaSBHKj
	 TVfkAOsPbOVjQGBLcCsk7tdh2AyLsYj/9pYAU05rDlChgg3wICm2J8biPJiswGo4Xr2va
	 ZcHkmmBfD8JsfYATMWjyXGyKyqUtIkR1jiuH/aosVMXFF5UmbUSQDSEQhACH3XD/KKD3c
	 Lga+rN1Dr6bq61hfDj0JIuxJrHaiUAIB3PQaxMXOTyuzkG+SIuknQzIibec/LeqvLEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822640;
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
	bh=AHZK9W/1RZDTcrMExMoBcCrM4Mf/8U56dy9WU2zkWq4=;
	b=YViwIgPxezOcEDFQx92THYbk4Kbp98bHkggL2Qpew5Bf7cBFQjH+Ul65yVkYfWAyu1EP
	 7s5LrPuWmEqcTZQ1natpLRE1N/0aeTmaFQe1CjKbJ2moM3KcMWT5YiypVYQw395NtVlWN
	 NF+U0yAGAiBlkZWXUUkwJNmFcAV825/1UIZe0fxzyqi6/2NroIAwr0LF/1jeEZdmjZgA4
	 WWxjgaLqYsa89bWvY7CRZxVlcvYhGDQW/S/QKZ6eaZyu7n/Uib8fe1gJeppXC+F9h9Snc
	 5geqEmt4wLlg2Y6JGMGw6RHBRK4jjYfNHXq2I3fzvZgHfPvO35ewiojW5V8TkWxBLtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jsf0eoqw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.29
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013029.outbound.protection.outlook.com [40.107.159.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63916606A333
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 03:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63916606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jsf0eoqw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xW1UAs1R/hGyY2bW1EVC8Ty/ixfZQbAqbougzKeM4siN8x2O0+QFZK9mNXoPEoMHi7j6nfs3VWZmxQ63tLA1FPRUAQiY3FDmYbs8F/RacHeUgcprjjmLIbqeBbivu26VRa4gTqYlhs7m5wNlPhRF5fCk7mJyT0uJ/yDl+T98KejncEulJqD9V+qJW+Y4rZvi6oslbKiUweEPJVMp+1wAwagWFrIrRIrpbx0wSIFOYNeUcrtGru3haDt/mfTXUgru9I47GZmzv12b8tf6t1e28tK8ahRpZQhKOjNAyGQLGZ1wrQUkiAQeXagc4chnVtJb33/EFhZ92XtuDWC8aOoP6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AHZK9W/1RZDTcrMExMoBcCrM4Mf/8U56dy9WU2zkWq4=;
 b=cv9jpR4HJT/6HP5T7k7Q6dRRMG0PTyMeZ1LKx1cOo01W78rggz+2Gwp0lEGbEKKwLiaoPbgDfRX0slGvrXgBGvO+EO94ffTfH4LIF5mBjpt44xu/8yrFwVApgEtnIB5d+OLVMJLmiuqc9dCi4sIzGEYMhi/Y9wcluOF0xwtz5nYKlOmrbSgHwW70tDC2Q5voDX8mwvKekbmPTILlKLxy/ifeVqnbJbz2rBbmsahNCe9ytv357HVF3P3H76s2ng9PAF3cijUP5kMC2HAjaOhxdD5V9fiA2b4WiNDuvvkTBaMMfzDiSb3jIcp9U3cvNkjcXLhM+MXEhJ0H2Ro8nePVgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AHZK9W/1RZDTcrMExMoBcCrM4Mf/8U56dy9WU2zkWq4=;
 b=Jsf0eoqw1V8jmnJmFsekhCTL6rSgaJJ7LO7JeWmmofh9FtYqMRcgYxMZtXoEZRUoE6lgUr58995kt7wJxNrZoG2YRDgpVpJbYoK5AyYK+zmVhVuGeNWFDQAsLLZcry1HJtI/FwjKTSu0S3QsQm9TYKo9i/pmvRUE760W+uNMgEIPub/Z0jxS8P/vyoiILmcdRdNF3ZhoZI+HZkM9CkwSQ5xwCe8BBIT3XdrzY9CF4PQt1AB0Z+TmKDHBTstJ/UDEsrfib/W09UjFEnGQvvmTcmT6bMLs7pwqoYExBvQIPEXIH8nNMMocrUSzmLmIuxu2ZAvYnbNBI2WBywEmtiytMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by PAXPR04MB9076.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 03:10:35 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:10:35 +0000
Date: Mon, 21 Dec 2026 12:10:25 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>, Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, linux-imx@nxp.com, 
	imx@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] media: amphion: Try hung cores only as a fallback
Message-ID: <ayiYMexPPsWEeyWg@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-3-280413ab07de@oss.nxp.com>
 <ayUxJ70WyyJ__I8w@SMW015318>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayUxJ70WyyJ__I8w@SMW015318>
X-ClientProxiedBy: SI2P153CA0036.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::11) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|PAXPR04MB9076:EE_
X-MS-PublicTrafficType: Email
client-request-id: 83dbe3ad-46db-4629-be56-61232f5c5e1e
request-id: 58bc0deb-eb8f-41ab-0c66-08df5f0ffaed
X-MS-Office365-Filtering-Correlation-Id: 58bc0deb-eb8f-41ab-0c66-08df5f0ffaed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nS+6w1ecVdYTg+79A5xYRvE37k/OXBakEB8yfnKNEeUcfpqsy83Uj4PZFUGCT59OuJiNMlpE5f2O5N0EdNn1M1fqTcrJz3U0y9OfCaaVAILdXkgPHgd1HB5GkYspkQRCyoC9CaYaDrx5naMitQGuL+LTc0HKVWJY5qO2EbnjVWcXTAJyssYIeX5kKry0+HRuG1zx0dm7/oWfTaxXt57mIxbjRNku5RdKD5k/ofgkg2xfOViavB5ZHV1rn5lzCpBQpvjpoTRvTxN43AISmmq7307jreXYUVgSxabApRz4pjMDkctWM59qgI8Pt3q0h2ZBrpl52NwPpXk/3Y24WwpQIlogEqeXMdUNF0B/OpHOTOHJvsVyaHeeKOBOJovb/dkzL7XrPyITX4i+PFtK7ki6rv1QygKMMDkebgnpuqkAuZOTKE5ZY+R+ieVShCrMzg6LJyzZwXlaRbHyH6qNeoqDJ5as/p1/ebtf0WvuDDmnM0D0momp3SR443YdTfGpPvK+AvMURMUAVIBAjEEAbJAyI82FqcQDjFpd6GrDEds3t2TOh522MfC5Pf/2JObnXKQFibSWnHZNjXHm2vJXRJjrh63YGD4O5hII0aBMgS7yTEQo8I00CNaJe3GNgSFC8y6zJKQp9h9lGXUmBCphtPASsMWpYZlmMASEvZywLYEeURM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pAEkF4avq5XsLPer8sKmv7wFtN/RVRulb8le+tEG2RBd4nWvHhgk8hSHHlRO?=
 =?us-ascii?Q?8yS0SwHW/N5Seqz05En2+b0fq8jXGe8GFzn1f0KI6lrmh886F+1smR0dgu6t?=
 =?us-ascii?Q?LM+QaXJHTV2mpDH2c6C55E0UdUfrPehR/rqTtXSeJLvGypJOAW1bDH5CgDKa?=
 =?us-ascii?Q?Vy+NTvQur3IoOESFtwf0LwVvA3RM6r+5GuLZtADT8Z0XZsdR2+aZkI1vrItA?=
 =?us-ascii?Q?Nt8zoIu0D9bVC5SeR53CXfsY8d3tCd6yG934K/X7eq28h9zyJOGAD79yRQBe?=
 =?us-ascii?Q?dvNM6uINL2FR85rdWfCtyMQbvVA7hfVN5rO0BFTo0ORL1VBgbWltF2fGXApf?=
 =?us-ascii?Q?7K5q6nIRZ4p5b4SMstzFRO57/8ThpvOy66qWD+1MviESlRyt9dx5gW8nEwgF?=
 =?us-ascii?Q?LZ8MR9ZfjQFwbWrQucquhLmE1/W/EBmm0/60WYljMGUZEO9C773nvxg9n413?=
 =?us-ascii?Q?Za9+M7QITY8PhPi+WBF1/OWAX8Vn4co3B/0EUoWf1DIiWAPgpks9TW0SlrIU?=
 =?us-ascii?Q?QoORMbnnFrrP8TqjBN5ItHkFTeN/ktF5EA8pUOBZu3mLvIYQxc3RX8RC1WVT?=
 =?us-ascii?Q?b0QirSyX3TYXBDgaDwspB3BbEzamTxBYkzJJUzhlL9Cosk9vn0u879HAfEBx?=
 =?us-ascii?Q?TKWV3qq75yjeGdu9zXIt/3Bj7svT4BkSp449Y0wkrXLK2J6arrDLO6C0IuV8?=
 =?us-ascii?Q?dWXo8m6ySMQ4ZTw7YMSrRONtOi0d2+0Z9rSY29h+nSjM+Y3G/9PM1hD+OK7J?=
 =?us-ascii?Q?7UhFBhejDdyby/d7yfYbhe1cDebynw5tIKgegy5DlILT0Nx1wABVzc5aX9f8?=
 =?us-ascii?Q?dQ7m0nS4bXGhQ80A5tjlInmNYmBDaoI6Nqf+Nyzwi97RLZ/gHhj5Bng3/Y9p?=
 =?us-ascii?Q?YshPLIOJFMBxV0e4WV8X++oJjV8Xtu0pM9yy4AQPGAIgxzHR4532a2UPCXvu?=
 =?us-ascii?Q?EYsXR9VXwyIjxMJveS28qtPvcf3rkprbAPsmAb3QPzao+1VvdU6nqoX3MQeU?=
 =?us-ascii?Q?98WSyoyV/FHfWmUjgBNIbL3Mm2LtmFdvnNbOWz1JMYWGhYYNYuzJ69mgYlUw?=
 =?us-ascii?Q?B8+CAZqOK07hPi3MBOgW9Qb78OaatKC0g5aLKEQyEXGuX+DDVYlum3/M51MZ?=
 =?us-ascii?Q?5TfdnBxZua5eWf9ID09WyHLj8k2Dyv5Q9MAkKXgEE+s0160RJ9Pi6rfDqNgc?=
 =?us-ascii?Q?4bFKK/dpXleIWY4rFXBDptu9aD63DMwblrfICDungz8ykowMzn/+v8PtOr1U?=
 =?us-ascii?Q?kqZCsrAykFzeM6AiXXM/uFEcOitquRDFllHULTPsTAZqokBigQzA71+sBxyw?=
 =?us-ascii?Q?kMaxj0jaKzO4XQBpEoei3gteuaDkXc5sru3oJwmCpMiv24v+WAwA/REw6AfR?=
 =?us-ascii?Q?+Cof7JF3xv/JKIkkYK1Yo6fAZBxACaSrbpmP1VI4K4VNcNaeS8ag9y7GFJ5L?=
 =?us-ascii?Q?KzrmVGZlrTSDbU+byYGpG+gkuVCHfzGDcOqVqb3D3ugmTOC2G0W7qGPp2yCd?=
 =?us-ascii?Q?BRuviubJqM/vvyfRWQF3fELoTc9HvgftjEJV2Tiyj9hTel1G/HDCYcme7ZML?=
 =?us-ascii?Q?dUZ3KOUWGHAIFq/Vf1baN5INwviIrCgF64phKVjYraxc37+GvfmQOBr+R2Hf?=
 =?us-ascii?Q?h8eAM2SOUmxL2c8UbJvLmGVXGNmyNmtKvQMp3L9SJ/Qo/1mV53Jfw/ztgGKJ?=
 =?us-ascii?Q?i7wztAaEKBS6OYzfCDsiQFVSs0R3ZbHF0fbOPFM9VmCeorIUGwauRCOti119?=
 =?us-ascii?Q?QasljTjD5oOmwJgATxuAaB7Ma53etjg=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58bc0deb-eb8f-41ab-0c66-08df5f0ffaed
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:10:35.0996
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: REvODRGqZPeBa4HToCpRElN/Jd8ykFEcIx4scqgrT0EYHXlHqhUcwCqKPQs4o78uyo+/pNaXvXHzLsFp95GjWd/n3EYjhEUwPqErm4OPlIIUVwSpyLYGxjHj9bkO/iHL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9076

Hi Frank,

On Fri, Dec 18, 2026 at 07:12:07AM -0600, Frank Li wrote:
> On Fri, Dec 18, 2026 at 04:27:08PM +0900, Ming Qian wrote:
> > A failed reset can leave an idle core marked HANG. If low-power mode
> > preserves the hung firmware, core selection can resume that core
> > only to reject it and suspend it again. This requests and frees
> > mailbox channels under the selection lock even if another core is
> > usable.
> >
> > Try cores that are not marked HANG first. If no core can be acquired,
> > including when the selected core fails to boot or restore, make one
> > fallback pass over idle hung cores. A power cycle can stop the hung
> > firmware, allowing the driver to boot it again.
> >
> > Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> > ---
> >  drivers/media/platform/amphion/vpu_core.c | 39 +++++++++++++++++++++++--------
> >  1 file changed, 29 insertions(+), 10 deletions(-)
> >
> > diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
> > index 8bd546174705..bf090fdc753f 100644
> > --- a/drivers/media/platform/amphion/vpu_core.c
> > +++ b/drivers/media/platform/amphion/vpu_core.c
> > @@ -195,7 +195,8 @@ static void vpu_core_update_state(struct vpu_core *core)
> >  	}
> >  }
> >
> > -static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type)
> > +static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type,
> > +						    bool recover_hung)
> >  {
> >  	struct vpu_core *core = NULL;
> >  	int request_count = INT_MAX;
> > @@ -209,6 +210,11 @@ static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 ty
> >  		if (c->type != type)
> >  			continue;
> >  		mutex_lock(&c->lock);
> > +		if ((c->state == VPU_CORE_HANG) != recover_hung ||
> > +		    (recover_hung && c->request_count)) {
> > +			mutex_unlock(&c->lock);
> 
> If have time, change to use guard or scoped_guard() for mutex
> 

Agreed, I'll use scoped_guard() for c->lock in v2.

> > +			continue;
> > +		}
> >  		if (pm_runtime_resume_and_get(c->dev)) {
> >  			mutex_unlock(&c->lock);
> >  			continue;
> > @@ -370,16 +376,16 @@ void vpu_inst_put(struct vpu_inst *inst)
> >  	}
> >  }
> >
> > -struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
> > +static struct vpu_core *vpu_request_core_by_type(struct vpu_dev *vpu,
> > +						enum vpu_core_type type,
> > +						bool recover_hung)
> 
> use below method to reduce line long
> 
> static struct vpu_core *
> vpu_request_core_by_type(...);
> 

Agreed.

> >  {
> > -	struct vpu_core *core = NULL;
> > +	struct vpu_core *core;
> >  	int ret;
> >
> > -	mutex_lock(&vpu->lock);
> > -
> 
> Remove lock?
> 

I moved vpu->lock to the outer vpu_request_core(). It stays held
across the initial selection and the fallback, if needed.

Regards,
Ming

> > -	core = vpu_core_find_proper_by_type(vpu, type);
> > +	core = vpu_core_find_proper_by_type(vpu, type, recover_hung);
> >  	if (!core)
> > -		goto exit;
> > +		return NULL;
> >
> >  	mutex_lock(&core->lock);
> >
> > @@ -391,15 +397,28 @@ struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
> >  		if (ret) {
> >  			pm_runtime_put_sync(core->dev);
> >  			mutex_unlock(&core->lock);
> > -			core = NULL;
> > -			goto exit;
> > +			return NULL;
> >  		}
> >  	}
> >
> >  	core->request_count++;
> >
> >  	mutex_unlock(&core->lock);
> > -exit:
> > +
> > +	return core;
> > +}
> > +
> > +struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
> > +{
> > +	struct vpu_core *core;
> > +
> > +	mutex_lock(&vpu->lock);
> > +
> > +	core = vpu_request_core_by_type(vpu, type, false);
> > +	/* An idle hung core may be usable again after power loss. */
> > +	if (!core)
> > +		core = vpu_request_core_by_type(vpu, type, true);
> > +
> >  	mutex_unlock(&vpu->lock);
> >
> >  	return core;
> >
> > --
> > 2.54.0
> >
> >
