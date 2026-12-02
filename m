Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229776;
	b=T8WGcEqBXQ60N1i3AY8u/NUJ3IFFwcOOxurr5NLlJivHwR/LjCNmdPYWKEilDQcG/3uy
	 eBa93F2WOcK+GJk7o9JWDeFmCk6oXLT23+6dZftjQvEscI0zhffC3wJ46FLi5R0ZAjfEh
	 FJxIPj9XGfNke69wSI+QU3GjjcCtB5zvM5hPP3r0ariyQ1R5yvkqd3xp+TY73uALdyeTs
	 dbEhNaZJZgi/6ACu7/S79SpEkpWPwTb23tIeqd/7ZmlyE/My0cDybhLYYX4ZYgt8TJhoa
	 +rrBSIKRxgCWrljxyfFYL2Q4dlsjxXS7cGxr/S7LSInF/wqHI5X78tjnPU1oh9ct55g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229776;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=jxjIoUwavax4fsNcKu9VZUSpneSAo4xdJnUFHtf+saA=;
	b=zh7QAGQgde4E9if0dW6Nn1jZfznHB+7mzFZlFm9bX3aR6b9GSABF6XhwUgtuujaMR4Kl
	 Wn90OuuK8sDYkxQtMS1zsDxU8B/dexri3wAHKwZlAsdnULJEAyQJfyulHFaX2HxFHuLST
	 sKuAJtZV29AYuYYm/zHfzQ0SA95bajkSqkyIo8j6EsHoBjkFsvQM5EcQLaCXFUDKo9Xp8
	 Amerhhcdw/3NqWxKYiab+7IZL9K13yR/MvTzgKFWXXO43+OUSj649D4krc+7+s/ysoiOV
	 uq7XpEVN+Zd8BbJrp4hfQ7LNjL3FOzySuj3qbIV1+q0qZhq+PL6BPzsYo36TbxnomJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kcWQOHdK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.9
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011009.outbound.protection.outlook.com [52.101.70.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA55606A323
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 16:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA55606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kcWQOHdK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UONYhec3D97gOzf1Hrl8SPHAEVjaUDNtMeaSYyovLv0DOqicvp/KQPdDn59uk656TSAKGqnPi+rslbXQeI7tDumLOFnUqgKeYFShiMiOQc6yXKCUBl8g8cyRh1Fp1Z/QNhDfycbWZZO5XqT2F5R0ZJ53v10F23TccdQUg+smwbJqWD+yhXAGtiQIvHcUd5HLnX5gTzloB5yiUHATJaSf6t4IKmMXpHuZuTxSpIOWQwczWnjqZnqONfwjuQEKdg89MjBPnfBAcraJrXTMzuT/BK+39goujyn16671cwMwyGk+9KxwNF9qbJG6BZj7Y8MAm6jCbeOYjN1cR9JfmKoEhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jxjIoUwavax4fsNcKu9VZUSpneSAo4xdJnUFHtf+saA=;
 b=RgWWRaD8n9NNgTg9gRjJTpAJ1ceFFBKot32JiEj2o5EVAbnru7TSVBPlAe25DB5hd91SNvpshhIKsQmENFvQ2rnUvHpq9HC32DCwjMl6aoJ/GFr91MpJZCuN4ZUQQF6UhuosAGNsMFRLKripyg3u4OMiGCAxSa0CxEZntIfLQYKFW0xki5Kkc+9xt9jKVf5PwsrQ+MPIWpznxOxrXNnLl+29waD7wXq4e1jsmQ0mdMzspQDhU3n3bGuWLMB07OppciGwJ/edexqgHqGedrphT6u/ERJEJQWOo+JnE2Da4K0PprABCVIhkABEsCUcDNXG2yy2kQ+slX0xyR01xFLqVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jxjIoUwavax4fsNcKu9VZUSpneSAo4xdJnUFHtf+saA=;
 b=kcWQOHdKztlphrPBNykpjJPuu+6jRJRcn4G8LmSDqQNN2ZgVA4ToC404Zr9Ffp4gzuDjO1TnKwq4H0MVwNmhKMQT2r/mRzvbaQpHbxi0Wa/7Khy0fgVECo1m2J+WWs0Gk/XBltvHfLcx/ARHZyO+cuuS8P5/LfhGuYIhM1+K7hepkyNNF5aebgqWpmrMuB4otyryklzWt5TZb1gXbXCbPQojt0qx0uPtWRlTdio2y61b5QIlWH6qMwBCvLrVU1F7AKhiGw+OSKh8i7+640S/apYxVLNCcUw+aODt+WQ9UDApq0JPOR1Ff/UJY7v30v+rEV4OohQ4AcpZEDGinv2U7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10928.eurprd04.prod.outlook.com (2603:10a6:800:261::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:42:52 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:42:52 +0000
Date: Wed, 2 Dec 2026 10:42:43 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: soc@kernel.org, Frank.Li@nxp.com, kernel@pengutronix.de,
	imx@lists.linux.dev, jaidevshastri@vt.edu, ustc.gu@gmail.com,
	vulab@iscas.ac.cn
Subject: Re: [GIT PULL] drivers: imx: updates for v7.5
Message-ID: <axBKgzuIF0Dm0D9z@SMW015318>
References: <20261125171832.3067690-1-Frank.Li@oss.nxp.com>
 <20261202-inescapable-lean-toucanet-e0c190@quoll>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-inescapable-lean-toucanet-e0c190@quoll>
X-ClientProxiedBy: PH7P221CA0065.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:328::31) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10928:EE_
X-MS-Office365-Filtering-Correlation-Id: c65d9e10-271e-43ac-72d0-08df50934e9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|4143699003|261009223027099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	SgQaj1fWrywAWGZnR4/Coy6alyEkOCz+fso4cwpHtIBHIHuSUdiJ+M2qum6GxuxMMulrnty1d4Db6ydKnfJbRODjSlr3mRrnSI9Iy59E9GkvHRBPD2AtKVdkjLj/C/obFxFkSpBZGEfJfaLYaQltZNK8OYxB619WmoIS4x0fIyGQJxaGRSgJGGjw3XHE4QeN70vEJpWLo/9yHJ/YkOVlfFWPf7We31k2Vef/8sXajT8PFQsrLOFNJM0ncP0AqWaciUhm99r0BEvJsh9G5/bEGlivoCm06zxMDWlnXTZpdjfvvaupfX7WZ8Z62HN1KbVQbLFLlPfEdM3ORK6M3IUNTEZUMkTlX0eUbAt6c03kG5a/JEx/IZEp8BfLQEFoAPWgGV3AbRsZfx8zUMC4nTCRDIstPN59z5GKLtQbCvAV/JLkU/aA5JqZk2g6ndkCkgYBFSMkrqRuXkabAQwKR5Mb9JGjEQf9DWLpiTK5H9Z5kavZhe+Nlwe48H2Orzls/K/DFL3PHJCVXgauONaCor/S0vBb5dOZDWjazuNTlS5vKzKULiXRwHUPQQ7aJYYqGkvMOy8E91CFsbErcRNcDqB4BfsL8Ktpz77XK8oYMu6xZcObP4s3fB31ezEPAOAcOSrS
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8J/Eg4Pm8qMPBF5PLfcD5OYyt+vdL/L0yOQZqDqcPirOGm5aFFAbaDDtZCNd?=
 =?us-ascii?Q?+1NUaSPYwz1h1CrgfX65MIylSx1ul3VPSbn98hGZNzFcxAYJ1bMLgxmBseRr?=
 =?us-ascii?Q?OnsTeFrclERPSRP9MoV9L1bJicQxKmmwhzoKCG2CUEku1HYZuUIVj1Nfpyd4?=
 =?us-ascii?Q?gpe4ttjF3CAlZzPBt4o+6p13Dd7yZ4w19Kod63YZHDyONryuuf94WVbYwpW0?=
 =?us-ascii?Q?uVdg9OV9GqsESD5hSP7X/ezuOY/fWVAfiL4UQMaXC9JlunXT1Br59vntXVyo?=
 =?us-ascii?Q?Jz309m5XFjaXnBNDvqYNr4lNsl8dE0wRP56QiAgjB5RkAY0UPvIRpBld1X/r?=
 =?us-ascii?Q?GmyHeufGkw6xVEGlJcJQslvoan5fG2Y1Y8nizhVEuVQ2j8VOf5aenjvSwnt+?=
 =?us-ascii?Q?2W06hiUlmD3oX1xi4rGbRPhfp8jiY4t7kiePr0um1aiRsS2nEkaQrZzAz6g6?=
 =?us-ascii?Q?M0PcDFyIY0lyHPT0DmLXEfSWWoK2lDM0X5nBYgOWf/LQ4Jw0lBI9D75bnUB8?=
 =?us-ascii?Q?lOLnuKvDTw8jEep3nExHq/swcuHYzEaat6iHjSdi/wjz4x/UrX1MNK8Va0ab?=
 =?us-ascii?Q?dAoEqwOgg/gSQ4cRWAlbn7erYJX5DJEGNOVzBHnKCsmQoGYjEsbn2OgKVIWl?=
 =?us-ascii?Q?+FdcgYFWysX6Qf193YOobn5F9NQkHOIkbdetvN1RnWTWDmz6xcWAPw/ZIBuo?=
 =?us-ascii?Q?lK65yiP3on40mLteJQQfWifUW7UIYNUHFqwiOYEFtnBemtXx9G/NmhvrqmG4?=
 =?us-ascii?Q?TXgSZ4RdFlLUxtX/C3LJjkVo6IwX6wAntQw4/R7swdJPJZ8udiKwGjlKl1KW?=
 =?us-ascii?Q?eTANMw9zxRlont3HFUIf//nn/uC912QYWiKSBTiWdrgQZ0fGa4YRGyQOYhcR?=
 =?us-ascii?Q?Nbojh+SnYR30trcO5/fPDsISrUBt0CfyE2LWoR2e1q34KREvAqVKYN5AaY5G?=
 =?us-ascii?Q?fa8v5EX8qgNymqaEwAWpQA4XyKQfJ8OFBIngxz55ldea0EBj7iqTNdaoOLNE?=
 =?us-ascii?Q?CrToeJa9w+ayN+N4yGDO63WVk/qJOWnnvh57QOuxyfg74+N5zU9LZW2Tm62q?=
 =?us-ascii?Q?l8w4burjZcrJZL2CEXfJ7GqkTZ69LTtfxwpwaGZp7iDsvoYxBlYCsmwrjj+L?=
 =?us-ascii?Q?LZi3oRbn7igu2l03lzIco2p8N+Mp0QBUggcV45nATCgWfLODYtmk6VqvV0sc?=
 =?us-ascii?Q?XEkMB8WwhC4ssSIHlQKRETdhKzDQVNDowgde6eyEcsix81uvv86xS2NORqdB?=
 =?us-ascii?Q?bkHE4kKoDeM3pgbwH6vvAnOysyREBjSDr5kdbLVER2HS1Em/5gGU/5wde4Y3?=
 =?us-ascii?Q?lP32RAIvak6bEluqyVNf4Vr82SjNMePP3e27lmpZvFKEu5ln2/RvqUIMLanH?=
 =?us-ascii?Q?d05Pt4LfPJxTSkqCDLixdj3Okk3xIloKkkoO1zNGA+tjJ5AKNzK0Qy10o9Bg?=
 =?us-ascii?Q?iDch6gzJVvzUov1qxicjgmefwVpuR6i9Qo7OYM6OljiNnC3Og+tLcysVKyoL?=
 =?us-ascii?Q?Y0vlgioJScBqBJ62b8BLZCsxvp99d12w0t3sWUKl+iO4HEz6bz/eN5fouvcF?=
 =?us-ascii?Q?NIsgqBlhNp3tRyl+YMI3TNkU3H0rNw+GROAhVhF5m1sFVKnFd14sbYZjIuu2?=
 =?us-ascii?Q?fNfEWKEM9OY8A12XhswNcMU9JyLtYRZMJ4aFzCtj34PZP2WpwY/4TvMwYSEV?=
 =?us-ascii?Q?bwfpoKBmYeNrzvnTaqXMEkn3wh+IuC+1oBv1AfCcPR9G2Evz9v5alCFPM+ef?=
 =?us-ascii?Q?gX8tNPVD+ElWQRQApsCL0h5YYjJhir9QUgBaBunbakw5g6jvzE1t?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c65d9e10-271e-43ac-72d0-08df50934e9a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:42:51.9710
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TS1X+k26rc0fwZ3pmQ09cmDXRNAfVCPerPFLtPXGrEJS/+2cKXokOIxuu+DKw97z2D+6+ZIc5NwdWBBiqz+NZYpOwUNZGHmBg7dcAHYu717aQ7vpecC0EWIJaRjUr5WE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10928

On Wed, Dec 02, 2026 at 02:37:20PM +0100, Krzysztof Kozlowski wrote:
> On Wed, Nov 25, 2026 at 12:18:29PM -0500, Frank.Li@oss.nxp.com wrote:
> > From: Frank.Li@nxp.com
> >
> > The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> >
> >   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> >
> > are available in the Git repository at:
> >
> >   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-drivers-7.5
> >
> > for you to fetch changes up to 398d92968e2c35be7788df3885ab6bd885b0b6ab:
> >
> >   soc: imx8m: unregister the soc and cpufreq devices if action setup fails (2026-11-19 16:19:04 -0500)
> >
>
> You have a conflict here and Mark did notify you on that. Be sure you
> don't miss any emails from him and paste in commit msg the correct
> resolution.

Sorry, I missed it.

Frank

>
> Best regards,
> Krzysztof
>
