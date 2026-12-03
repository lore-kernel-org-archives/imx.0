Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.159.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796330076;
	b=lWWY6rGNTn7XSursef21vJ4/P8soSs9Y2iHGVbnXfDsrW9tVCX1Y4WrNNWXbtJb5Nv0L
	 YsepPVRbA8ZnAUqiU0b1MCMsmDnUdUc419txZ8E30Mfskc41VHiWPNmrPbEW9mIO0HOjO
	 +kaIPBlRrayx1r2nCsqprhrVq6zp/frEzYK5JETC+qhLaLPpDlFjjtm2iGYnpMSJlFdMr
	 pxoitPCulrOIwCC5b5kHRxjc9jHprZvpG/0E/d+IWml56PdrWII+6nrLgZXkqUtqfNFma
	 tuHgR25ndmcVQJcjW7NshNxugOnp01kaekFpm4J6v49/a0QEZeMXHt13lBlHoO8I3oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330076;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=MA0VbySqNvT+2To8CUa+2mDndxxLq6g3FChz3xa+xdI=;
	b=K5JhX5uiu+vi7FLb3IEbRYeJrIoTgu8ZPOwcva8J8t9JPw56JS8vJrX08jnzq2+Z2GEt
	 4Y28kIOjQHAOTX9jgGoXtBp3OEDRDpKUdnweU1D9ielUZej54ACBUjpGFBVaalIqtjPsu
	 qWqvZwkn82pvmh0cAjT3jORX4tFQnZQLjuUO3h3tFA3K7nnSldhWcKqS33KJzqwAwqZ0d
	 TeeLMOt2JOPsMlxrkVU6dSTw2P2Id1f2BVHpkecNohCj/Bzcz6p8pcd5HvHenK6BFy35k
	 Pw9lnW6ceqWycZxWC4inF8mztCg3+F1ACEuJsCWBXSgnDKJLNDWUGrIYQ4XpcPNMmgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pBc6NI2d;
	arc=fail smtp.remote-ip=40.107.159.54
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013054.outbound.protection.outlook.com [40.107.159.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5E6606A322;
	Thu,  3 Dec 2026 20:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pBc6NI2d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pdkYgjLeqlvKYAeBd/SzuaUZ7r2fT6jp6kS+X5XAybEuB9s+xDuaz9Wesp4GGRLWPrIR64xQEXsJk+H6Paxx5bligAXTVUF1OQTdb2rvEt/B3yuAtZAaDxIPt9nQ4bwMhXq1JxMMiO6M4Bg4xneG9uMW91uIL94WAqIisMDHF0JCm5GkEIbe+NMiNsM//9JLjJw8ZIGPTLyqKqb8FZJ9ikUbVtNmfhv0b6ijhn3OuNpQE6UySNhJHvZhBItwTqdvFLppEJnlWYp5fwW+WFgZ0ySN1MaSNXHyXSh7YVwFJOmaSnSRu8kBTXWHIqJG/WbLyKEDcxBEtfXurgyYDHPZNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=INifOD5jqDgp/o898DArjnI3V+BL5I3WfgS5lbcny+0=;
 b=kvU7FfHg4/nOWTb2QYTAF4maCL0ixR/YBiGt/eTzf/I5xPxy0U6SVdZK1fT8kasLt9neAJJMGONM1KCw+GRps91mG2pVFb3SkXLLs1XrPS8A1ADFcYsspgzfZbHktx29HtpVMASeoTWhjPEl9ucQdKSh+xvztRC1etli/UqscFAYk/PWJxp/W7eJPljGlQCD7UdcAblEW5Vi1+x8tMYsGZ83vk5Vv/qtc7F5mgK6EmejaHUcJprNqko8cjLdb73LzVj3LeTJ0kRg3OqmkjVStrwRSyIh7bPzkP0Xa8f1bnAnYJwexfogW6KzRMG39qhlHCjB+k8UfJmAo5h1SCGPgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=INifOD5jqDgp/o898DArjnI3V+BL5I3WfgS5lbcny+0=;
 b=pBc6NI2dBo4v/eU2dh/dfvJebtjoO02qWohFZJ5LqCvbVvIC1Ou61GSDLpIjshBZLkpL5n2WqcgmraZtJqV3h4FWB4NuEy4wsyzgrJtSgx7Nn9wu5AFLcd8QjsVzQIbbd2jvqYA/Bi76SChcDWxKGP9FdeKp0DGPnYNCnMsuypEepLhB+ieAnvXXbz9NgwDSNGrVFZ+JlY1nAl5DJ+QaKZjDKrAsUci8+5TvJlI7ZICrzJMXsunBkwlCLk0QK8NSsaXEON7DcqsneuS20W/op4pBCojbju6lZJMdy6eYG720I1M+2cE1A6Egr2ri9oPxNI2osavrMSQ2wtCTOlqOKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI3PR04MB018611.eurprd04.prod.outlook.com (2603:10a6:800:375::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:34:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 20:34:31 +0000
Date: Thu, 3 Dec 2026 14:34:25 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>, imx@lists.linux.dev, Frank.Li@kernel.org
Subject: Re: [PATCH 07/10] thermal/drivers/imx91: Acquire runtime PM
 reference in imx91_tmu_get_temp()
Message-ID: <axHSUb70Icw4iIL5@SMW015318>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-8-lee@kernel.org>
 <sashiko-outbox-248596@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-248596@kernel.org>
X-ClientProxiedBy: CPBP307CA0019.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::7)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI3PR04MB018611:EE_
X-MS-Office365-Filtering-Correlation-Id: 327780c6-224d-4859-b50a-08df517cd5e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|19092799006|261028144727099003|56012099006|10067099003|261026140227099003|11063799006|261026121527099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	LhZcbcSZgxXYuvK7l8FX+83KZFLlPX7haBEfmolEuIpE0f1AsuWSdenOry8gBqu+9tUI6xjabl71Vl4y2Wxiqn+PWtyeAReN8JDEM2RZdp4BU1IUxvvztBbpro1Vjr+CTqTL9oIB2Ert+Sxf513lweLylgj/G8gi74M9XBvk2ObAIS6DAWo/sTYfTgVcfbOkbFzAHOBM50qFw+1VOQ2mYCp+2qE7JnL3LsLfvcUaL9i3K/O+0ULwZktFZ3ZJBNSeIrGEOTj4WOhxw86C46mj4CeBxGz4BP9PXTOHTcLmeEW21n4i7n3XamKqtvEudWtkvh51o8z8WojW1PLxJuRkMrfR9XuPRlZMdZLPRMruGytOzfD9h4rrfdSSzScWGqXdW1U5nhFrKjNoV6xLPfTN/odO2ehFdbeizMTM5uD8it7lUjXPXh4o7wOG0eqtUr74L4WwrSkrwmdsVhIF9UIZ+iKYD+cYHeRqK8X8KtX3CYDYuGZpY0O3KSmGasDoRtVcUz6CbkNvooyGajSR+QyiRkZSDpOUHHtrvYwL9rukVaDRddSSkAAk2nukLAVuBoyPBiSOJubutbP9zZgtqadVoYSrOGtbjg9i1IhudFa1Zw4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(19092799006)(261028144727099003)(56012099006)(10067099003)(261026140227099003)(11063799006)(261026121527099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?AesXzOZc7b4egIj1QZOvipU5oSADqNRnNUuQveMt3+ioz3aeD4YAM56MGy?=
 =?iso-8859-1?Q?K0f/gyza1X7eAR3fvSL7zeQDms5+xBUFyzFx4nIVqSH2/DGbgo9v+4AuIw?=
 =?iso-8859-1?Q?cOHSNRA6kswyKsSTIaRUMhtDTvR/SmhgCizCIV73FGd9YbF6HkfhPR3Bn0?=
 =?iso-8859-1?Q?mkH3t7ynCcVVfno6SAWKqTWHdZvWj1KD/nY16/VtKuSQ7jAVkgMAE5LaXi?=
 =?iso-8859-1?Q?TpHNUPiToO4HZkk90RrEJTs3kOSPg2K2fNBePrHT8VhTcxgQorQM8QgUpa?=
 =?iso-8859-1?Q?9Ox6ZaPuUAXVPriQU0qdNXq/U68a9Qbex2NS4eCLUrcNlHjDRN2NIquEIH?=
 =?iso-8859-1?Q?hA9OckVOXluYajJjSvXptIdxWiiGJLrIHuXuVwmtkv/0ejyvRyoe9755vf?=
 =?iso-8859-1?Q?KW0gzdoMwzLE7sSDP+UK2/KWTxVGkSJ1Hv5XNmy37W7KxDDrGERk+0bQo4?=
 =?iso-8859-1?Q?NvrxW7bcvm375wWGoHv4Qnx+aJ/KQkb8ycuCL0PqWGViaY0Z/Z+S0rckyQ?=
 =?iso-8859-1?Q?zlV5C0Xi4/EISJhYL1M9B8bS2e1z/UivYd9U03mKa4gya8+e1jcU7D9oWK?=
 =?iso-8859-1?Q?i8gJDl2S2TpacSNUBacPBsit4Q87bRN5eBFHY+IHmW3lW9Ep7tjqGhArTq?=
 =?iso-8859-1?Q?dRcekswuOfVVv1+kaHFpNR3mX5vVhR/JkG8EI1mp6b6Gv4vuDBNpQmyh6z?=
 =?iso-8859-1?Q?xmYxJ7C4+kIUhsAs6KOLktEGFplIcFbED/BU2GoxNfwmYZ2w+ND0hCfOpu?=
 =?iso-8859-1?Q?M5hfUJYAZQYdW+fVhT3kMEtKIEbb9Nhqj2HHSJb5fit6FKsoeN4EHe+Png?=
 =?iso-8859-1?Q?hg9j0tuTAIODuw/FmIps8LSRb1aIEndIIVlujbdOdn0npm/xLanjpdUONg?=
 =?iso-8859-1?Q?Hv/oY5kBhL9ec0ZClUWMQrOO+SjYbWhYkX+SF28SQPn/LIhwMamr/gdjiI?=
 =?iso-8859-1?Q?sK04upI1evkzwUp7YHRJpIs8I/6f8nEgzXe0bkMj5afUAifaN3/zARPPT3?=
 =?iso-8859-1?Q?lKxGZp/GBpwMvJIilT6BNpimvqN4Lk6O6ZO+bKUQM8G7GaJyxwx5owwYKn?=
 =?iso-8859-1?Q?BGhZBwXZSx2aWSW4hwmKspxKORl8gFhSKneCOfc3FxCH3G6WksOKA8k62z?=
 =?iso-8859-1?Q?BJyBHHfr3OZDrscpxWNvLzbUtYqBOAPIYk3+MSVHEcZFrxptCkQNPXjDS9?=
 =?iso-8859-1?Q?7BNMrJMLcMIJurmxJL0JNKTnsqi3vFKFc9UDS+3f24ZzRbExq2mRkHo2c9?=
 =?iso-8859-1?Q?/uPDgfo9qIzAtlO3Hl0+eXcJ8q7QkYtv/KkI8nPwiZe1b3m5x8yFyDPbz9?=
 =?iso-8859-1?Q?HXMTRBTzULnpJ7UqIcYj1nz3qTbtFW4C+ZyYrSBjdsVLRR8iyDnRLOYjzt?=
 =?iso-8859-1?Q?oZ5fUtsadsGFnbAKS0FDSPJFCCOty1XvElPbnfta6yhCMxnByr8Zbwa7/i?=
 =?iso-8859-1?Q?t8TA2TaLKZooaloPxfRIwutMieMaT1gY5O4UQJA7GM59kleWzVDr94bTDs?=
 =?iso-8859-1?Q?ZBr/GtD2VKJU9XFZjP/v8u3X9iulcHpnvz26KOoW+pod5Ic+kltW0S7Ikv?=
 =?iso-8859-1?Q?uo1w+VF69Wfd1+/nquZNVaqLj4nXhOfw3kGPhcoJHhIqQ3AKXbpyj0OErC?=
 =?iso-8859-1?Q?zjOAoNcT/BJJyEHvX84E2pMR4CnuNv8fS94CiIEbxga3AVis6/g8OnRzOJ?=
 =?iso-8859-1?Q?2n3G/T29w9YDZ7C1s5UJtHA9QtFAVI0fwu6SJOQHeeK4e721oTQY/LUBYy?=
 =?iso-8859-1?Q?NmsB3FMiY9ZfSj7hZt+TueC9mO6iWt/znNkUjS2Nb6cxiIqiGQg72zO4aA?=
 =?iso-8859-1?Q?zAHaoM2pZj31Gyh+y10s8RLEbGOdLk5acvq0VBiK1Ff7fO+2ZtEf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 327780c6-224d-4859-b50a-08df517cd5e7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:34:31.8537
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YfqBqGNZmnp9LqaRKRlPHzbOAWJp4Xsdm0zwFBnSwjgssgY4PlKHCndfap8iMAEh79kc0lP0pXyhkGcfB4anzfEwTKo69uNa5bRfUSTe6IIczux75gwAjCSP3MqRLRoV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR04MB018611

On Thu, Dec 03, 2026 at 08:11:17PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] thermal/imx91: imx91_tmu_get_temp() reads stale DATA0 when
>   zone is disabled
> --
>
> commit 6c2200e167fb50e996061c6b352e037ffc580431
> Author: Lee Jones <lee@kernel.org>
>
> thermal/drivers/imx91: Acquire runtime PM reference in imx91_tmu_get_temp()
>
> This commit wraps the IMX91_TMU_DATA0 register read in imx91_tmu_get_temp()
> with pm_runtime_resume_and_get() and pm_runtime_put() to avoid unclocked
> register access when the thermal zone is disabled.
>
> > diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
> > index 6d0aba992244b..c3a72df665a81 100644
> > --- a/drivers/thermal/imx91_thermal.c
> > +++ b/drivers/thermal/imx91_thermal.c
> > @@ -110,11 +110,18 @@ static int imx91_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
> >  {
> >  	struct imx91_tmu *tmu = thermal_zone_device_priv(tz);
> >  	s16 data;
> > +	int ret;
> > +
> > +	ret = pm_runtime_resume_and_get(tmu->dev);
> > +	if (ret < 0)
> > +		return ret;
> >
> >  	/* DATA0 is 16bit signed number */
> >  	data = readw_relaxed(tmu->base + IMX91_TMU_DATA0);
> >  	*temp = imx91_tmu_to_mcelsius(data);
> >
> > +	pm_runtime_put(tmu->dev);
> > +
> >  	return 0;
> >  }
>
> [Severity: Medium]
> Can this return stale temperature data from IMX91_TMU_DATA0 when the thermal
> zone is disabled?
>
> Disabling the zone in imx91_tmu_change_mode() stops measurements via
> imx91_tmu_start(tmu, false) before calling pm_runtime_put().
> imx91_tmu_runtime_resume() only re-enables the clock and IMX91_TMU_CTRL1_EN,
> without starting a measurement or waiting for a conversion to complete.
>
> Reading sysfs temp while disabled then succeeds with whatever stale or zero
> value sits in IMX91_TMU_DATA0.  Should imx91_tmu_get_temp() return -EAGAIN
> when the zone is disabled, or start a conversion and wait for data ready
> before reading?

Yes, this is problem. Ideally tmu framework should check status instead of
each driver do that.

In https://lore.kernel.org/all/b69fe059-5aff-4fbd-879e-166d67310563@linaro.org/
change to use change_mode callback.

Frank

>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203195529.3063246-1-lee@kernel.org?part=7
