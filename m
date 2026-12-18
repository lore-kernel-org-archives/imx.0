Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599545;
	b=SsvjnhTUoRoq21M/+X2OdJqnV5pWwPEil7RSEBMYj5ZLveu8WWcEtvgVPGyMmkCg/ldi
	 z0FYiVE5FNEaPZX+FT0/Xl1CT1GGxqpyHQlGEGPxN4jKlXzedvIaN3JLRrEOayu/aKniT
	 PVPrPvAbvN+iMGPLnsBORwLbT1hF7AKOMZxzrNJQ4hUbo0VynlP9XbjnxIAmxGOyOjRBg
	 ihxO9nWgaoU0jhNzYngXryu6XwtcGWe03nSak+W5SPSerwQoY2Va/LJBSoYKbQXt9akXr
	 4v2fjN9np4yYe2bvls1e1BVaSm4NmjAS6NxNLaqWp559FbpMQ3U32VHdS1yDx5+uoYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599545;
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
	bh=uqGmjykVNYDsjRCFpLh79QIaEw3OCxbc7dHqHwj4BMU=;
	b=a3FjJKjmv5TQaDpACt91CgrCe7mNMTKsPiO7TOWDeKZ24x1FrQzySf6HC1ZHfAnRMIxy
	 aXx0UPk4LAAl6BRlrr7l6lQ2DQkrAAQUzcm5XA51ei29YaCfwwK2ArNd9qZDiWDKNXn6P
	 EO4jtve/QJKnyBl7DkOTy23Cllfpo+JRn2G1M+dYGczO3v5bp0/4d5YZakoKvw/czoVQK
	 vU/EZuwlVZz28fuJwE6UlNvX3l5GKixqVr5MIySdclXNo88BkVogHP6Ab8sbSC2rlOt1f
	 US5/CcfBabPwBR1eLBUUtdZ0PEjbu3z5kwXXZjkHax/0SKIKg3jQ0aY8tPKRPl0aBUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XHXxRZpq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.37
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011037.outbound.protection.outlook.com [40.107.130.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5EF606A681
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 13:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5EF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XHXxRZpq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J9WRwhPF0H9slzIl3MPeT6Q0cqnYp8wz2awSXYoY0GD47bfKI0YoMAOKrHezYy9XHEl5XGIr5bwlM15N956oLpSl5kvxsPUcyRlk2IhBPPtE7i0P4+3oywHjISXp2j1bAzed/dipyV5ec+Yzdi5Z9B8aNFgF0OKzpOkfsWpKAmOvfvGySbXa1irJRtAwB7apw7kBHCSU2MEZORFjwvvcZeb2l5aumtT2YD4sGQN3fZTEPadiYYiskSuXQCEkN5dAaWXzBjgvb3YirDxjzOEnTnIUZUQA8vNuyeGy/ilhnEWvEkPhFb7zphEmbm56dCB4YFoilmkHrIeB5fhkLk9VmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uqGmjykVNYDsjRCFpLh79QIaEw3OCxbc7dHqHwj4BMU=;
 b=dg43E4rrPriWWxn3Qk/b6DHOR8SF+jz5/HukKP/1Y69ENJt6+HSGkR/mmo7wATo1pn0eYZG2np5Fg+pauGr1jtGBGsRp91/oE/l3Cl++boJFty5ul1AGqLF0lxpK0yYAFqcV5aMoQ8wN498PdGb6g4j1aeOX3j8biCd9qgBK1U2X78v+5qL/nbBSH4s/as2Hp+eNErRf7IwZ3EvfLg2S6UsVrUXHwjCsriJlTd53gI6FQkixLgp6gOhG6L4vvPqHp2jKq1FDSnFuiCP8yv/qQbG5I8aUycgjiix3yZ9JQ3Sa5oHgMtWFeaLB37k/3t7jdziHyRHuNawiOQwzjCtwsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uqGmjykVNYDsjRCFpLh79QIaEw3OCxbc7dHqHwj4BMU=;
 b=XHXxRZpq8ycG+byY8smYJ+V5L/VQYpHsfF3TDLWWq+Tk0LgjU3OOi5Aw8ZMJu3QucKpKdf9xXzC3mCEa9APaLiqXJGrA7ic8th3ZEP5v3WKr6yM3aApDk02Y7YlsJMusTeZxwqXz2oo+LooYgd8313yze2bmIaCmhfEyoBbED9faonfsdQAKnVB3/VM3Mt0p2wF5aXF11m7JFn/QKBqZjc8VJpwGTG/OZT/7PO/7Fj24o7NufXRwIIzl+MzPlUML6Fi/TWLwAT3llw72eRzs1fJkkUIYnzk/uIlNjYUe/QyjtmQ5uFDDyj09nmvWO7HEyQiunLx1sqknfeYk4StB7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB10269.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:12:15 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:12:15 +0000
Date: Fri, 18 Dec 2026 07:12:07 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ming Qian <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
	linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] media: amphion: Try hung cores only as a fallback
Message-ID: <ayUxJ70WyyJ__I8w@SMW015318>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-3-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-amphion-pm-v1-3-280413ab07de@oss.nxp.com>
X-ClientProxiedBy: CPBP307CA0013.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB10269:EE_
X-MS-PublicTrafficType: Email
client-request-id: da088175-084e-4bdc-bf64-53e01f4ba0a0
request-id: dc732a0b-87a2-4d8e-a29f-08df5d08893a
X-MS-Office365-Filtering-Correlation-Id: dc732a0b-87a2-4d8e-a29f-08df5d08893a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|366016|23010399003|4143699003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3XNqdQUE7kVlqSXOQooCMGtRgq2omI6+SBvxoFv3fJ5BH077c8EBwQk9sw2aq5YyHe93L/ItDusRXc6zaVg7mNirHvGH8RgODam5aLQfvnM1iFJgOawAqBiiDwpmxI7+mNABZ8T5axl+6oLkKl5+502N0OFlQC0y2WSsrNzHVhf9SYJJ/SMrd9+m/LWS1tfTt159HfKbCE83DRuQ7CmH0oTU781mwryXcCTd7iu7eqNGadaqPLL3/qIIIF473pILLhx8Avj4no3L7ETxbWnCK+3I6OOexeHU9kGFA+lRG3x4jMt2f6adZuKLroSf7tNP5exPiFdvmgVyOvg1npPEvJ+vf9oRUtFmZUehrnaCxd57ZNEoevl0/pT5uEZ6LfhDtQGt1YR13+RkMjNVhp0ba8cj5yWRCQ2DcD+n9h4tA+mmRRbkB5GymODvMR0ZGqjBRIxidJChZGYuWfmog5wekpG8PZxdajrY5JHjRVrALi2USJ4JzYbG2tDifgyUZeKksaeNEf5D7/n/8z2sphBTwZVHYw/6b6MU9UBulc3eCDys/7GJmF7UIPH/1mhkElKV6DEDx1taQEPcjUpY6Ypa5y1WibbQHgb27HN/dW6ZP6KWhhuj+VRjfVUzZu5lx6LBpBj5es2gWpwO+ZRvODOMgRaBfAlbER4M3Nsy/NgXGIs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(366016)(23010399003)(4143699003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fWSDP9+b6za1Eycxm814JKlntiSmamB/VPYti6B6RfXLuXoV0+c7SoDi0ImS?=
 =?us-ascii?Q?yFr+/SH1sICbnrWo8vDIDvpwCGECUh23CgY+sJm4jGxducEQSCzNJ4nhZEtF?=
 =?us-ascii?Q?kLPInYWqNIxPZ9E5MtJwdRShZc3TuwoVJ1Zm/KKXpzi2/mVHJTSNSNsR8jsZ?=
 =?us-ascii?Q?h1YzlSigStbC0VprzLHmEptlZTwpnhMHJoVJgjA4n31nT2CJw9FV0aG3Ctt/?=
 =?us-ascii?Q?RdOmgnIb4tKODV7co6rKF9NZRT5u70cinNpK76Gm7OCw3GZKkGlPoIfl/5TI?=
 =?us-ascii?Q?qweUkXETPINu4B6kXsiOr6MjQGMCJVZwxxNzfupf31CMPUUadE4IMsHoA9NE?=
 =?us-ascii?Q?yHimuxe7ZRS0EoxO6FBcj6cywCg7tod795tJ59fsXk6YLtVnoznaVogxrms4?=
 =?us-ascii?Q?7H0Z+FZbNFJOfnVd2kYhJzhb7VcqpiDlTe1NeXKG3EAQ62BGpBM17yEG7JbO?=
 =?us-ascii?Q?HeRj3nAjKP46lN6FORdjWMVcz0WHBojQREIzMrO7OaZU5MSLExH7181HAPyp?=
 =?us-ascii?Q?wZa8leGrguRkT62QdilvkVREpqoE+YM2/8r70ddE2Txk/JEPmbHAwPu18vxS?=
 =?us-ascii?Q?Ty6iL2SiXzfqKW8qKhE/t5gNG3BtMygmG82sFxlPmwA2Dyvx/9fMkkpWGx+R?=
 =?us-ascii?Q?ttSGz/YA4VOqfBOctvSIOr9VyVRE0xkxa9xWWDiTf+vAvMl6f+J9LcG7Yz7n?=
 =?us-ascii?Q?DeZCE0+9us29zGjpGAy4AKh/jD/8PsuRZzrMMLr11f4Ucuvo+gd5Merp9iYX?=
 =?us-ascii?Q?3wKFuWlTeFxnvqd8VKHW1AwzLg4lTB711QCErbVsYjwRtcFRHWhtqdgJH+Kq?=
 =?us-ascii?Q?2LpOBNoAgUYfkwUXt7gwtJtX/fen5gVZZu/VmBgz3namq057WvfCl8AMZn3T?=
 =?us-ascii?Q?jPNG9/mESMKdsxlx+8zwpW7rFYndNtHFyjj91SZp7RhiP5H6GRArlL2mPVeP?=
 =?us-ascii?Q?YniDslFARWBkPUeUMRYrHc90totszBbzkZdgmqqUXpvzhGHxBT/RA8oFew/z?=
 =?us-ascii?Q?AEFcwpw/DnisNlq3QUmtYPE+XA8yjkOtvQzy4rS8AChkTNuomL6L13UQe9IY?=
 =?us-ascii?Q?HBjfevqHCL8ObBwG442gPNDyOWiGyoPsCnKQJDIw3K/D4ptxdWgTksLApULp?=
 =?us-ascii?Q?+wn4w9wDRBgb78xC9dD9m1f4VWXCX9rf7MEKfSNEJaH/DBppuqcTSKSJU8gY?=
 =?us-ascii?Q?jbLNbZRN/uneoqfXK0EgGrLj7ENQRHtFjACpsrO/MrC0vvk3vW0d1QLKMl2L?=
 =?us-ascii?Q?CHObxtzY2oCGAQywZQW1tb3SFDTNZYk2llRNzUC+7B0ZmHvIosXrQAxqaSvX?=
 =?us-ascii?Q?9znpvojmeuWtlb7tb/E0QN3xNjXm0ng/BYvTtCKHZ8RoJeMYGXebnQ0EDCPu?=
 =?us-ascii?Q?NIVbyO4wQGOJAUkJh+8sEG2RtYIlxKCswXvaUk/sv8xgvoPfp1Pf1rjd0KPG?=
 =?us-ascii?Q?UjNWfZETIGoGAC7T8Vd6rr0L9poCAQu5JfKGVaWqXOl2QFC1f8HVQcRmyj9X?=
 =?us-ascii?Q?m7K6bZ9TxP+v41v4UsFfZK/k/Atw1sD9GsnNzF5Wqw4hwrC0VsToC45COTfF?=
 =?us-ascii?Q?LO3RfDDr5coEe9zpdVY4e0BTUfY0Un7stPOB5FWj4O4JrfCBLc5wR9hvnHJG?=
 =?us-ascii?Q?CvqsTUyNb0UojJaAZFBSZPYCzfinAT5TMyrF9wjl4ynAE1qAfCO7vXihAol3?=
 =?us-ascii?Q?m3iRJwdSRLzgiXqBOsuCqFCUDDlt0CIcjnmOtHEk0uGmcqBXZR8a+myTAbg0?=
 =?us-ascii?Q?Fznf+0qC9NxwGqI9cMKmZLVX1G2pcMkzCrIxNkLIEsY5plreFwPQ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc732a0b-87a2-4d8e-a29f-08df5d08893a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:12:15.6054
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iBoulVzQypHuJ+t1jiuEcDfZr4hUUlW60sim18bqA3BGDUONXtyhOZ9Od2pIgxbQLN25A26OEldsh2NWXDOleFh6JIBVhJu3UMAOFZS4747ibJ3t/fCk5rSjPTy1hEuk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10269

On Fri, Dec 18, 2026 at 04:27:08PM +0900, Ming Qian wrote:
> A failed reset can leave an idle core marked HANG. If low-power mode
> preserves the hung firmware, core selection can resume that core
> only to reject it and suspend it again. This requests and frees
> mailbox channels under the selection lock even if another core is
> usable.
>
> Try cores that are not marked HANG first. If no core can be acquired,
> including when the selected core fails to boot or restore, make one
> fallback pass over idle hung cores. A power cycle can stop the hung
> firmware, allowing the driver to boot it again.
>
> Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> ---
>  drivers/media/platform/amphion/vpu_core.c | 39 +++++++++++++++++++++++--------
>  1 file changed, 29 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
> index 8bd546174705..bf090fdc753f 100644
> --- a/drivers/media/platform/amphion/vpu_core.c
> +++ b/drivers/media/platform/amphion/vpu_core.c
> @@ -195,7 +195,8 @@ static void vpu_core_update_state(struct vpu_core *core)
>  	}
>  }
>
> -static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type)
> +static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type,
> +						    bool recover_hung)
>  {
>  	struct vpu_core *core = NULL;
>  	int request_count = INT_MAX;
> @@ -209,6 +210,11 @@ static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 ty
>  		if (c->type != type)
>  			continue;
>  		mutex_lock(&c->lock);
> +		if ((c->state == VPU_CORE_HANG) != recover_hung ||
> +		    (recover_hung && c->request_count)) {
> +			mutex_unlock(&c->lock);

If have time, change to use guard or scoped_guard() for mutex

> +			continue;
> +		}
>  		if (pm_runtime_resume_and_get(c->dev)) {
>  			mutex_unlock(&c->lock);
>  			continue;
> @@ -370,16 +376,16 @@ void vpu_inst_put(struct vpu_inst *inst)
>  	}
>  }
>
> -struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
> +static struct vpu_core *vpu_request_core_by_type(struct vpu_dev *vpu,
> +						enum vpu_core_type type,
> +						bool recover_hung)

use below method to reduce line long

static struct vpu_core *
vpu_request_core_by_type(...);

>  {
> -	struct vpu_core *core = NULL;
> +	struct vpu_core *core;
>  	int ret;
>
> -	mutex_lock(&vpu->lock);
> -

Remove lock?

> -	core = vpu_core_find_proper_by_type(vpu, type);
> +	core = vpu_core_find_proper_by_type(vpu, type, recover_hung);
>  	if (!core)
> -		goto exit;
> +		return NULL;
>
>  	mutex_lock(&core->lock);
>
> @@ -391,15 +397,28 @@ struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
>  		if (ret) {
>  			pm_runtime_put_sync(core->dev);
>  			mutex_unlock(&core->lock);
> -			core = NULL;
> -			goto exit;
> +			return NULL;
>  		}
>  	}
>
>  	core->request_count++;
>
>  	mutex_unlock(&core->lock);
> -exit:
> +
> +	return core;
> +}
> +
> +struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
> +{
> +	struct vpu_core *core;
> +
> +	mutex_lock(&vpu->lock);
> +
> +	core = vpu_request_core_by_type(vpu, type, false);
> +	/* An idle hung core may be usable again after power loss. */
> +	if (!core)
> +		core = vpu_request_core_by_type(vpu, type, true);
> +
>  	mutex_unlock(&vpu->lock);
>
>  	return core;
>
> --
> 2.54.0
>
>
