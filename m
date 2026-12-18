Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582797;
	b=nXhH2jR0mXY3diRuLwI20RvDpiXdlf/xpHCliZChy1/J+p2d0+vxC+YPvsDK/Z/mf+4M
	 m2j/8tjPphorDnYytm6OoDv7LIn86zT+PG5lxWi+UYNXtxERBzW0G3PYyFWGVPyfVqPYW
	 nb1JLHSveqMftpeXXEuV2xB2XNCgxohBaufFbptGqX6V9MglXqmL4lWS9lrRzKgjnBfts
	 dFb++vuag47tnRczAzzDjNDEHELt8GB4udpClMb0yeKEnmWdbKgJEL7ElY9b6xojyy59n
	 mLkKOxNeurZWSErdg81JSojCq3VNQ/bXz/xVyWYX2w88bu1+IJChw+IFkqjRPzdIs4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582797;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=esPqGTaKAaX+nx95oCH2j6LW+Gs/eTfCtJc626d3iEo=;
	b=v6ELYniGRnuL4ixPUe+QrOdDs4dHcAxjdzTF/iNkY8lt9Zw6zzslVo6rQqtbTAr9S0Cr
	 7+le5E9myP8lUOwJWIhODMPb/9Ig+hBTN9ocNAIjS8iSv8tSgpI/saRd7ROUqIcc+i0vK
	 fEsceU27WfinOFOtfr1XIAsjAWjQvZ3qfcxyqQea3EA3caAta2CqgKYZvIBHjf4ZYmg6c
	 Hy3BLPhjS138kjYbNHWLx/s4k0H8sL6hvR/dBsV8Sroel04iBYTZ6xL4poCYy9WSF8s1J
	 6Yzc+fcTXG9FpKnopvGaPh0jvjLYLlx78xEp0QUhj+EYXqqRa61CAon9gwcFQ+D3u5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pFqTWn5+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.40
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010040.outbound.protection.outlook.com [52.101.69.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71449606A339
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 08:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71449606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pFqTWn5+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ksbW1fHgyi7IzWmcDBPYrzR2/C0P2BY/5fq0s53+s3k4yVwUOjndcGGyfOPnJ2UMxIyDzimprD3jtnXIFoT133H/S/GZF65XeoBA83Y48+AY5rF3Yk5yUiO4L/Csxc9y88q8d2/LNxbJiVHOvjGFEj+ZV5/XytzfBnYVuwvekUqTbJC3mVHT+QyC7pqlQlKKx33AN6n86HzLgSc456Y3kJ3Is2lx3irhQ4eD2C7wopc3CsEMJUT31RNKpSiT23VWT2vz3K474F0aLFoBoKCj9LTlRTIPL0G8LocKaVNBqtX/akM3p1hI3WmGFvdILpHAdfWsOJ5wD5LtLtXn3WKoUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=esPqGTaKAaX+nx95oCH2j6LW+Gs/eTfCtJc626d3iEo=;
 b=Y2Kk3BSg/iARKPNz+F8eKvMmplMw0zWN6p1s6QtXRC3tc7/WT5kbk/IROI+4mNWBgh6xKLg+lfqhm9hZIgmSvUkVZr4YTlx5k3iItOj8cHDrIA7ZFLeTASmxBK+B8/jdGC7Mxz+gWrZr92Sjf80OLC3WEjiTvdHAFIaotpqhClpdr/ZytlpA+mGj96lFM13QKl5mGANcIo8ZZWb/prLx3O8bZ55qLGCR3qn/lJ8h+EXVOd+DB2xLmGuFMjysVpQMz369OSLGUgK9CR/VDSCNiImmPdK41nSH2hJw0LF5VeMA5Qi555l3gk0jY89q2fVvXfijHjqPHBqhwmNuuitrBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=esPqGTaKAaX+nx95oCH2j6LW+Gs/eTfCtJc626d3iEo=;
 b=pFqTWn5+3hCrpZBmILpOf8QbQcPjgH65blcWm8urP4w8qays96uxkI8G8y7hh4lXiGXc09HYjVOM7A448B4KUjBY5zNRA85os9rRDy8DtNC3UFKybtKbuX6tzXbIv7T9mBQ0LoQdrgQhjDrlXrWsh2Sk4iubRgVuPX94sqEhDWG6w3j4p0zXbEznQoORMxHNsQHsjqrmABbVDc8iLeC88A5zSqi6HGqWqXnDu95evwR3qcji7py53SYSa2cT1bf42aVXfxjMxosBk71YWC0BDOhlph4h5Boam2OPK2CdjGVvlCZQkaygYkBOIXw6Oi1mBxmRlW38gwTaRXy1cUDElA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com (2603:10a6:10:631::12)
 by AMDPR04MB11618.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 08:33:13 +0000
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139]) by DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139%7]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:33:13 +0000
Date: Fri, 18 Dec 2026 10:33:07 +0200
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	=?utf-8?B?TsOtY29sYXMgRi4gUi4gQS4=?= Prado <nfraprado@collabora.com>, Jagan Teki <jagan@amarulasolutions.com>, 
	Liu Ying <victor.liu@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manikandan Muralidharan <manikandan.m@microchip.com>, 
	Dharma Balasubiramani <dharma.b@microchip.com>, Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Douglas Anderson <dianders@chromium.org>, 
	Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/23] drm/bridge: imx8*-ldb: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
Message-ID: <ayTvdAouDDYq0HVw@vm>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
 <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-6-ef065e26b301@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-6-ef065e26b301@bootlin.com>
X-ClientProxiedBy: FR2P281CA0158.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::11) To DU4PR04MB12327.eurprd04.prod.outlook.com
 (2603:10a6:10:631::12)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: DU4PR04MB12327:EE_|AMDPR04MB11618:EE_
X-MS-PublicTrafficType: Email
client-request-id: 57dceca8-a64a-4440-821f-fecff150c993
request-id: d2f271e2-6d46-4844-e43a-08df5ce18df7
X-MS-Office365-Filtering-Correlation-Id: d2f271e2-6d46-4844-e43a-08df5ce18df7
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|19092799006|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261009223027099003|4143699003|11063799006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	AdCFcy0IcpqXIhjeLf53p94fo+G99Yyiur9rjb4G9qQGYq4ccWPFx+n385x8gYi/DXEN/zdPnEgl9bhFSbdFjQGUGpJwkuKhdv5h9tyxBlvGxe3+IgsNEs2Ebi4gS6RMA7HQBEg3VZEI7SduM9Arb4KkFnBRfXK6+ubP8ocr6UiRJj/e5tK9Z5XzWZpes7zNW9JkTAy4BLEQ26ZaFJC6sg9L5YstO66VjlnYSA1NpfCRo1Ulcw4OY7dvUoeGX/yXD7xzi5MtGEOJIZ+xiPGTE2fKJgakr0B3SO9IuBJNd1bzN1sfqVZKNX7GxjGd5at8ftvoIogAqjveS0Rt9XWSyRHvpze4447Azh+NY93Z3exspKBIJUVO7cc2JxmEjGKt4s4XdiL4CVB4nfOUOGzlACkEwFkvdoU6LxXcAjwuRuKlDV94Sz10jApKdo0Lgr6VO+6toCdA/8WLx06r1eCwkTAZrFGc0ZrcdyBjKN/0LIb5gMKPqmccoIFAmvYyT69bWDmJo+8hGqnqc6Ym1N7vVOFsy/sp8qrenfV9YJY9lxMnrkIfLe+HfCib6LORGXRJLjxwxaf1nyDkd0KWciYyHSjm2IvdWF+KORjp3euswBZi7hxUEuZ6+VMCVi8xWj5GfeA5oZi6cKulP1aUuTlBux7UpCNi6HbgqVf4p0r94D8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(19092799006)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261009223027099003)(4143699003)(11063799006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/aYf+bNEoJcVH4EpDjgyO8CKsdcDWqHVuJq/tg+OXCAFd0gpeqwNk6h1H7F+?=
 =?us-ascii?Q?5LJ8jg7lfNQDPp0XMCn+WM4pafPL+bOO/PDf0p8RObD3lhLyr5FDI3sh38OX?=
 =?us-ascii?Q?R4j6YOoQTfDcvAS+2Yermpsu9MP9jioMOuyZkfFXDt294gjmlTOvJupSt1JS?=
 =?us-ascii?Q?GBUMUl+b/vqmWR+Q76JiDPgjcn2WKBwP3LlPXtQFEjT3u1f7nQLXr2BeDNxT?=
 =?us-ascii?Q?5h0o5OZImyG24EIlJkUs5NxEWht42zRpTPMptpqF5PsfVJBbtJ0tju6qYhkh?=
 =?us-ascii?Q?Om9X/Tx1a8LOyIKsdf1iPuwf4XwbY4UcFhrf3ttO8C/TnHdBFmDJOrBeBGP6?=
 =?us-ascii?Q?1zdbJAZgGlDcOVWDDpVNhTC9TwzCx+8i2omTlDc5IrHne3At2GZPaAt+8pYt?=
 =?us-ascii?Q?iFFnMrQ/u57thtG33F2OxnRaZkUNlBx+zxi6zQw5Mbm8PYHY065BKkrXnm0p?=
 =?us-ascii?Q?3xNMP9f2Rd9/DhbaNZ7hH7UhFDF4OeaDdpMvRstRIBGEcdnS5L8CPMVev7g/?=
 =?us-ascii?Q?STJjMzeEnYSk/zeOMdPqcauR6YPcUUcWMS/GewN2ZoNJCBbCS6nbhdC/6T6H?=
 =?us-ascii?Q?PSJSr6kjjXuufkfby3uG1TAALFgtvyNLcwbg6tgmkuo3OhFxU0rikgvKc401?=
 =?us-ascii?Q?ESW9Yv0Jh2x/1Q/5QwDiHRFAyUaZZTxsnVBkv1FwzNS634mSn75I6c8vA/V0?=
 =?us-ascii?Q?KO89ERufkHCdwY3S4AUhAtb0rZ4fc8mlzin3jJ3lhKNzDfinyvyC5bAZN3Vb?=
 =?us-ascii?Q?pO20+T+7mZj6ruuTPU5JbRwP6Jyo8nn1/TUHWsy4LlU6nkBBWmTaAY9Sj7xo?=
 =?us-ascii?Q?gm+2NTkSY3zUOaNmsRoYLdxrhgYvee6JNX0v6atLKufV3ZDBmprigQboige1?=
 =?us-ascii?Q?Q9Koll9qmuIMPMxM7i5U7eprhUl5GqqrxPAThrz4LiQK+C1uCE5FiQL7EG0L?=
 =?us-ascii?Q?uIgX/K73ZqdLW516i49oS7XoIEr0qnWmfS7cPJAXfl5AJ6cyoP5zxeSQJoLd?=
 =?us-ascii?Q?5L7yUqZPGMN2MQhA3Dv6hvPc7gQb1YVYcOMhTbvO5eygwSfp6LsyXJ11WUAg?=
 =?us-ascii?Q?ZnftRgGehQ1p/z7pQSg8u/PFVNDDwweoz7zomSoBKaBvmZW7oZUMc4ySz0G7?=
 =?us-ascii?Q?M+xVqoFZcWlpKJRrs6uTkv+DNxa+JvSiSNvxcSddPdQfwPywoPTYm8H2TKx2?=
 =?us-ascii?Q?z7ghwy0p9av5o/tW7/RwQbgb1H9KbpLOQtO8h9X/RIr48iZEkAkBjzjjQA3a?=
 =?us-ascii?Q?JchUgnrHJKToLj7EZKZjhAA+zf7Sw9UAzuNcHA3hbQA/vuiQwIkVdpp3a2+7?=
 =?us-ascii?Q?A2iqx58laU2NRaTkwh/cVJdiMMvYVxlbZt2+o/Y3Hlofp839XvnVPVDOIv0V?=
 =?us-ascii?Q?86WFdpDeY1Bu9+pJtsBpO2HXhK38zNxVXtdn6B6X4Txw2RTzCsCKv/7jMk12?=
 =?us-ascii?Q?rO99xvj4UBmfF6ISMVM2fziEiyv9K9z5MP+0fHirDjAxSJ59b5OmJcEyyWKx?=
 =?us-ascii?Q?llOh13e/2ib8oKdV82caUc46rIMli+ezbWWCGcWMtvTHJfTCrZaZ5Ive+r9d?=
 =?us-ascii?Q?c9xpPcziChXq5nogJg7aGw0GCbNj+Otm3gyfxNeWuAUGfMsK8KdjCFnk/+qO?=
 =?us-ascii?Q?Bpv8YXY47U+gtklidJWA0l/nxsZmFR1ckWfGGbETV+UkOovDa9k4Uh4VLzWS?=
 =?us-ascii?Q?adWArh2w1mCb4EvMrKqkkiJUQ/iiSMOwa0ThA1VZKDSQTLhnJ8AXDeE+rvHd?=
 =?us-ascii?Q?d3JGaKyl/4Uy66mGahN/i2YYYLx5R98=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2f271e2-6d46-4844-e43a-08df5ce18df7
X-MS-Exchange-CrossTenant-AuthSource: DU4PR04MB12327.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:33:13.1145
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZVd2XtfsIVZ7y0KnQVvS0FPVXVM0SOhw0cZzlGIQE70/eShY4GWb4fJNw6bpkKeHqFJPIUdJTQ4y8SVJnpHMsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB11618

Hi Luca,

On Thu, Dec 17, 2026 at 03:21:25PM +0100, Luca Ceresoli wrote:
> devm_drm_of_get_bridge() is deprecated and does not get a reference to the
> returned bridge. Switch to of_drm_get_bridge_by_endpoint() and ensure the
> returned bridge is put by using bridge.next_bridge.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Reviewed-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

-- 
Thanks,
Laurentiu
