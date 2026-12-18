Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797558945;
	b=QfTlSUDm97SGbCDcFvj/OsSXtqwkyeh/8h7csISv8F+TDeIeV4+1RiN/z3G/CbTSlKYl
	 6h50x+JiDG/WEo4+corQ6tkgUib6xsjg3KP7Ejl8by1dH1gVSSL/dRku8ycCt2VnqmpSb
	 lSailPvvLaUdk2G5lPCA+1v+IyXvqZVxdIXL6fMf7DxyfLjdCB6Dl38P9z60lK6+NHzDv
	 MV3TZCl5eN88XLh3o19hO3wXjDRBYjhyWt4m5Si6N9e7b4AHkv/k4eCKyvpE1VRuw5DwS
	 hU7gNKT9doxvvlBur+JYySHwZX9urrzGiM8R0/BjdVeBbZ7AnBh31sQiLaWNFoZxpEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558945;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=x81csod/IIHLEP8YtHfxrFGnTYnpJGO1dA+tAYykGVU=;
	b=iQd2GFf3NvNwNP8uqGb6P+700OnfUxNPiFQ0ktgNiegoZ3CfFySAF23dl8qAAyAERfDL
	 Ed8WNwWSa311pbGWgnVFDPBxtjnN/rSqs2+M2ueqMSGk+8+uJ3NRSnqtAWpKPr4uzLpbK
	 ZUS0QOwBXqy6UtuBmDbqbQiny/ofpXlqJUtGrd5s6UTM3lIX9YAMQZHeYn7LjClG7jwN7
	 Z0GQW5q/1dL1HeRlT3Dmx24uim9Zkuua4tthiWXa/yo+yC50znxEWN9Cv6UxWGQbo4KlR
	 Z8kFGb4SFNISM1t/vnSwFHNeq/A59OX17EbYqvpxeEl8fzDo/ZS3H7mJLSVOeatK3VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NcnKpCPz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012044.outbound.protection.outlook.com [52.101.66.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2EE606A6B7
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 01:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2EE606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NcnKpCPz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tzwcyw61C3T3sDfMiwu9Ei7Q4pVLTpTfSxWnNHA27zPvg6ZEXM9sMnBE7JLsUVHaUXVjn686fol0LzW8BULowz0nQPYHq8XI/7dPbdwX3foXn8/UF0gu516juTgAyOHWaQTXYXcKjcbmkpO0XoeGJicJ9Zwxdc39HBHIcvkKLqCN3DMXrxsNqEtnQ95SBD8X71CNOiMYymWRdx3T+4iUyvR0VHNj7F9ChLAa3pJCQuyV02qlkvYPlHdxBf3G5HuGlgphjZ8tIY6e/EPKupueeyUPOEix0Vw4Sl/RPSuyExGcJzY8rKUMZb+2ModZsG7ZePnnovOE0Mzu/wuJl3E20Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x81csod/IIHLEP8YtHfxrFGnTYnpJGO1dA+tAYykGVU=;
 b=pae+KXEeM375fucDcAnkFAUoPL9tIlPcacXsAibAOLKO/9wfp65OguTrvO3sIjb+3y7BMkqjSnDBV4sStyBblciZmfWI6HMQ2mqNx54c3ofUcWy2vd56EREqYBRPY2y+JyumEOoCVV2SYK5s/ZE91GONR5nfWYD73xoHvlXaglIAYu6bwa8TwrHnzXXVftB66jFjETCqmQrFYFoWP8ztUnZFmdHvcz/3TqSkDcWluCA+9U+dwlfO528w2DJqJ/2onxXNzq3seeh5IeJbQxatM73Ew1qui7L0rNHD5Qke9T/YrcgKRbcNCOPjxJ1McXAbb25A+coT0I0Nq8a46LIz4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x81csod/IIHLEP8YtHfxrFGnTYnpJGO1dA+tAYykGVU=;
 b=NcnKpCPzrOhSxC1OkdxyPBmtwelV0f5qOgsXEhHeu8wdvlIfNOClVF5Zqfc+OTy18e/+1yGBN3JO9mV0A4JaVxlEFUdcZX4M49V44lCuyflt7Mbe+K3A+jbJlHhbATxvf5vd+g0rj1yH9pO0Bu25w63Ori6iUfWmCpQUwoxc/df0SoVGhHMwckiLmuUiU0QeXtduRtGqhOsTeyf4Uai581EsBfMPAaxlb4YEb9yDUxYkEXbvVIEN4ldKSRjRG+r8khNWkYr4mwzR9keMOAokzTb6X4B9pliZWaFeIepOqJrOqoJFtUTFs4QkOxAtITda6q2tIjat0xJDGKj8+AaGSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by AMDPR04MB11679.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 01:55:39 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 01:55:39 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Fri, 18 Dec 2026 10:00:48 +0800
Subject: [PATCH v7 2/6] media: imx8-isi: Exclude RAW10/12/14 output formats
 on i.MX95
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-isi_imx952_v6-v7-2-f745c3c4864d@oss.nxp.com>
References: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
In-Reply-To: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797559248; l=7076;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=udo+rEyAZgp10PYXhCsrIWQ6EWZlByMRwIGmX9V4Lwk=;
 b=2ZCY+CyNN/F03NJXxQ/QG53xRaJbjqWkFJZyqVU9EnRnUoKE9g2XPgy501d1qPb+ZM+t1cJ1y
 sVG7CK9BxqHAULD5Uv3ZFFE8TKpImecEFaT58BbVEzUTpHDIuZ0qRab
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SG2PR06CA0245.apcprd06.prod.outlook.com (2603:1096:4:c8::9)
 To DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|AMDPR04MB11679:EE_
X-MS-PublicTrafficType: Email
client-request-id: 99be8c01-6656-4396-8500-4271c618ae2d
request-id: 86b8dfae-7a6f-40e7-8d5a-08df5caa0411
X-MS-Office365-Filtering-Correlation-Id: 86b8dfae-7a6f-40e7-8d5a-08df5caa0411
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|23010399003|366016|7416014|261026140227099003|56012099006|11063799006|261009223027099003|3023799007|921020|18002099003|22082099003|261028144727099003|261021121427099003|261022075727099003|261102123227099003|10067099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	1Vzhd+IIKyhpblUYAUEAbLLgiZTvB6EcjDon0fSTqcInC42XbbC405RYK+EnEK3tBLfHulUsNy+2RodPj9miuhHi5ZjySd1mUuuZIjdy1ZpdMao5+NZal46EoWt97maS2MRwR/CZaH7FUFZTfMdz1dhLAZGj9eQxxtrOm8jLrlLKaomEcF3olyRM8JZEofzgOFHpzXEWgNP5BStU8GEqVi2OMBzs2xDqgN9QcMiny9zCRRB5LJsNLIJuBnhUqbaak0fRpWvYKYOf44WkZhu26pH3jdCV+cWv1zzp1hIeK57LvzyXKuuhdQkDY/UnNoP/1QpuvDKNUwteljw6KqaXZLSkIDSmnHVSzn9cpSNKpHj/Kf2wffIYw/O7BGBOEAP3NZtR5QUsPwT4ea/loI5xF2BNgu9LOJCQNeLSyVq2VNhkgxcNWHPdRDTdvHecfA1iOdwPSqc12jq57hNFk8LhtYXo9ZsGgghV7aRGc2c0FUgpI1ZE3BCcStZgcn6yB1fShR01AEAQGCONJdPPnbYolXFaSdKU+UKp7Wh0hhmUd6x/xTZmJrNFdzEKtPb7DAfIzLEEEgAsMk30gjk1kkxJa9afpKX1IPzU70LIRdQHRhJ105fVTQqiiVlDQFq+11y2qwcsnAb7f2lH2GTV7mGT78PJI19jk/mUruA5UOv2SGDtUyatVEowYYdsgtjOTg8lqdraX/dGuaSu3hRMW2GgwQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(23010399003)(366016)(7416014)(261026140227099003)(56012099006)(11063799006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L0Vxb2dHOTh1aW13NUdMVTRXY3U2K0V5UE5PYzI4K1hEMG13TUloVFlOZDBC?=
 =?utf-8?B?bU4rMjB1Wm5NcyttcDNpKzVKVDN1RWVmRlAxWGVvVEdJRDAwSTd0Q0dMRWE4?=
 =?utf-8?B?QlFnNFk0VW0xcHpHMnRiLytlTy9TZGIxMm9GdksyME9zMnROQ25RU1ZFNzBM?=
 =?utf-8?B?cG5YYncwQllsMmhiZEZkak81cmdSRTFZcDZmaEJYQTZZblJuSTN4cnVPVkNV?=
 =?utf-8?B?TWZiYkMwQUg4TWZHNnVQRHBwUHF2cGhEVmppOVFUeDgwUXVxaGkrb3BubmpQ?=
 =?utf-8?B?TGE5ajFKOFJTVE43RmNvdVhTNkRDV1FtSmtWR1Q4dmx0bmo0M203eGsrZGVD?=
 =?utf-8?B?U1NDclhyUlc2b1g3STdIWUtFSCswUmd3VWNRWkp1dWk4T3M4ZFhDVEo1aktE?=
 =?utf-8?B?UEVKSmp6NUxRQ09pWGdPRE9Qci96dzRvdzU0YlcxbUIvMGtsN29VNnBKQzJs?=
 =?utf-8?B?VWViczh5dGZ0TzVwL1JoVmJITTZmdGg5c3hQbGRtSzRoeU9ZbHpJaXpzU1Rn?=
 =?utf-8?B?MEo5R083RFhvaHdiVWVFOXZoeDdTNHZXZytCVGhGaHl6N2xtd3p1MlI3MkxS?=
 =?utf-8?B?OTdCb3JsRW8veGQ4eUFrMTROWmFjMXBSY1NRdUl4SnJ2cGxOTlBxcjdhQmJq?=
 =?utf-8?B?eWQ3MERCYTZhSmZJVWM3cDNmTVlGTW5Hak5JSzFwYklNVnlNaHdIR1ZPQ2V1?=
 =?utf-8?B?SXk0YUY4OEZ1RW1adHdUTjFoOW0rR3FNSXNhZ3Z5RGxjd295RWZid3k0SDQ3?=
 =?utf-8?B?alB5RDllU0xNaitJcjNqTHRLS1IxRElQSUZlOW45YWs0NGZFcVFYcThZQ1ky?=
 =?utf-8?B?UGN1SU96WGV4K014NnZaYWVTeFBpbWxNYThLeFo0cGkzeDdqWXpuRTAwT3Mr?=
 =?utf-8?B?K0ltNWdZNHFuVS9zL1FyaGx6eDBaQ2MrdjBlUGpnRlVvdWczWmp6S3liK0ta?=
 =?utf-8?B?S2pBRlBoOE9mR20vWTB1azY2YU9MZXNyYjkweGxSZDJ2TW01aTNPWi9QSkZN?=
 =?utf-8?B?ZDhENml1eDExTXNjaENmeFd1VU5jTWNVYnNBWU50Qk9OVTh4NkNNSnp0NXM2?=
 =?utf-8?B?Z2JTSEY2NWd4SUZUcTB4aGh2dVpUTjhNVGQ4aXVoSzg3a3VZOUgvSCszcnAy?=
 =?utf-8?B?V0paWWRwZGxHVXBXUERqS1BKeHFUQVJOZzkxYndhenpiOEVtSzZuVkRIb0xs?=
 =?utf-8?B?WFNIaXVIRDVqbEgycWxvVUdnVWt0dGpUUVFGRGFNSXNhc2NJdjFKNFJDZUhY?=
 =?utf-8?B?UVM5RmxORG9oWERYdDgxZElnNHhRbDRwVWhHMzdFV2wzdWRTb0dMMWtlUU04?=
 =?utf-8?B?bCswNWNmcm5iVXdoTStiTndLNlRUK0lVUWk5c3kzZ2pvVEhUcGdOclp3U3oy?=
 =?utf-8?B?dFpQY1U2aUJGTFQ5SitBZ0crNzZlemxQM0xpRkp1T0pBQlUvdDdvMXhJbkhR?=
 =?utf-8?B?UzVuTTc2LzhZcG4xMWRYMWNTZHY4bVduYlh1QjliSFQzZ2NhaHZhbURYQjd1?=
 =?utf-8?B?a3I3RzF2aURRendnbnJ1U2gxL2JPSGFIcnFUNVlCN2p2NExwdDEyL012WWVN?=
 =?utf-8?B?ZHRhVzYydEMwU3kwbS9KT0g1ZlFOaElqOHQvYXQySk9wandlT2EydVZmcSts?=
 =?utf-8?B?enN4SXR6eVZaZzlNTjlEZHhZdGh0NWRWQnJlWWs3b1Zoc09CUzl4Ty9xYUtk?=
 =?utf-8?B?cituS0ZxY1M4dkZYNXR6aTE3cm04K0c3Y3B3NnZpaGRibVlLaUpzNkJiditQ?=
 =?utf-8?B?c0xCRjA2bVFsanRVTHdteHFxSDQvWnRFMEljdFNmZCt1Y0kzQ1JpZWJ5SEN5?=
 =?utf-8?B?VTBROGdTRXJvemgzUlIwWjFqdUN2TjM0MW5XRG5BYlQxeGpXcG1JZDIvY01O?=
 =?utf-8?B?WVVXNDVGMkJJZTJiMTgzbHk1ZzhlUGl2SmtoQlo4bnYrVFZaMmpXSlBsNWJH?=
 =?utf-8?B?YndVUUllOFVSZ2dEUlRaajd4Q2FQVkVMc28xM3VOZ2R6KzVOeUVsZDl0N1RS?=
 =?utf-8?B?d1RxU3VIc3N5YWVvajdsT2ZSa1h0dmlSdlFjUUpOcUt2UzFyeXFkZ1NtWmln?=
 =?utf-8?B?aW9pVnNVb2oyVER5N2VxVUl4K2RwN0pYNHZtT0dzRlUzSFd1N1FFaEp4SUhh?=
 =?utf-8?B?OVpJSWZVdzZxQzFLZ3JlM0VmcmF5MVlBeWY4RXkrdGJpemc0Sll3a3J6Uy9D?=
 =?utf-8?B?VHhRS0xJRGZRNkRmWlBJLzN5QVExcFFzMTV0NnBUcWs3Tzg4aUtCUnNrUm0w?=
 =?utf-8?B?S0krL1pRZG13RHV3STFTMGdCOG4rTEJVNU42YjBaK1ZrZWRJQ3hiSUlPZnBE?=
 =?utf-8?B?TGFobk9lVmFxK3BCUmV5c0grR3FXVU43MzFQbHgwSWpXUVpPMFdJcUF1RFlJ?=
 =?utf-8?Q?GVQhn4UojfYCNfrqVhb3ceKK9kc/qC2i4tKEL?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86b8dfae-7a6f-40e7-8d5a-08df5caa0411
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:55:39.3930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f06rxZ5exGiMj+k6cjBoC3NbcjGg6henqzAIg3cVEYcQJVQc3yYfOWgiWa12e6pSDWqSIC69t8oApucAD/3rG3+a38KrgsosaHJJfr30OuX1kPL8a18nXFaTKTcI833C
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB11679

On i.MX95, the Pixel Link provides MSB-aligned RAW data to the ISI.

The ISI can left-align RAW samples further when using RAW10/12/14
output modes, but it has no capability to shift samples right.

As a result, neither the RAW10/12/14 output modes nor the RAW16
passthrough can produce the LSB-aligned RAW10/12/14 formats required
by the V4L2 API.

Exclude RAW10/12/14 formats from format enumeration on i.MX95.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v7:
- Use the renamed RAW output helper for i.MX95 format filtering (Laurent).

Changes in v6:
- Pass struct mxc_isi_pipe to format lookup helpers instead of pdata (Laurent).
- Remove the NULL special case for M2M format enumeration and use the
  actual pipe context (Laurent).
- Rename the format filtering helper to use positive logic (Laurent).
- Clarify in the commit message that i.MX95 cannot produce V4L2 RAW
  10/12/14 formats because the hardware cannot shift MSB-aligned RAW
  data to LSB alignment (Laurent).

Changes in v4:
- New patch
---
 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  6 ++--
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c |  3 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 41 ++++++++++++++++++----
 3 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
index a30633a7e2e9..c5cceff67dd6 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
@@ -320,9 +320,11 @@ mxc_isi_bus_format_by_code(u32 code, unsigned int pad);
 const struct mxc_isi_bus_format_info *
 mxc_isi_bus_format_by_index(unsigned int index, unsigned int pad);
 const struct mxc_isi_format_info *
-mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type);
+mxc_isi_format_by_fourcc(const struct mxc_isi_pipe *pipe, u32 fourcc,
+			 enum mxc_isi_video_type type);
 const struct mxc_isi_format_info *
-mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type);
+mxc_isi_format_enum(const struct mxc_isi_pipe *pipe,
+		    const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type);
 const struct mxc_isi_format_info *
 mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix,
 		   enum mxc_isi_video_type type);
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 1178947bb548..3e0c0b97b6a8 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -487,12 +487,13 @@ static int mxc_isi_m2m_querycap(struct file *file, void *fh,
 static int mxc_isi_m2m_enum_fmt_vid(struct file *file, void *fh,
 				    struct v4l2_fmtdesc *f)
 {
+	struct mxc_isi_m2m *m2m = video_drvdata(file);
 	const enum mxc_isi_video_type type =
 		f->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE ?
 		MXC_ISI_VIDEO_M2M_OUT : MXC_ISI_VIDEO_M2M_CAP;
 	const struct mxc_isi_format_info *info;
 
-	info = mxc_isi_format_enum(f, type);
+	info = mxc_isi_format_enum(m2m->pipe, f, type);
 	if (!info)
 		return -EINVAL;
 
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index ca8fe8782af8..f92d2d0c4c2b 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -458,14 +458,35 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 	}
 };
 
+/*
+ * On i.MX95, the Pixel Link provides MSB-aligned RAW data, so neither the
+ * RAW16 passthrough nor the native RAW10/12/14 output formats can produce
+ * correct V4L2-compatible LSB-aligned output. Exclude these formats.
+ */
+static bool
+mxc_isi_format_supported(const struct mxc_isi_pipe *pipe,
+			 const struct mxc_isi_format_info *fmt)
+{
+	if (pipe->isi->pdata->model == MXC_ISI_IMX95 &&
+	    isi_out_raw_default_msb(fmt->isi_out_format))
+		return false;
+
+	return true;
+}
+
 const struct mxc_isi_format_info *
-mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type)
+mxc_isi_format_by_fourcc(const struct mxc_isi_pipe *pipe, u32 fourcc,
+			 enum mxc_isi_video_type type)
 {
 	unsigned int i;
 
 	for (i = 0; i < ARRAY_SIZE(mxc_isi_formats); i++) {
 		const struct mxc_isi_format_info *fmt = &mxc_isi_formats[i];
 
+		/* Skip formats unsupported by the platform. */
+		if (!mxc_isi_format_supported(pipe, fmt))
+			continue;
+
 		if (fmt->fourcc == fourcc && fmt->type & type)
 			return fmt;
 	}
@@ -474,7 +495,8 @@ mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type)
 }
 
 const struct mxc_isi_format_info *
-mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
+mxc_isi_format_enum(const struct mxc_isi_pipe *pipe,
+		    const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
 {
 	unsigned int index = f->index;
 	unsigned int i;
@@ -482,6 +504,10 @@ mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
 	for (i = 0; i < ARRAY_SIZE(mxc_isi_formats); i++) {
 		const struct mxc_isi_format_info *fmt = &mxc_isi_formats[i];
 
+		/* Skip formats unsupported by the platform. */
+		if (!mxc_isi_format_supported(pipe, fmt))
+			continue;
+
 		if (f->mbus_code && fmt->mbus_code != f->mbus_code)
 			continue;
 
@@ -509,7 +535,7 @@ mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix
 		  ? MXC_ISI_MAX_WIDTH_UNCHAINED
 		  : MXC_ISI_MAX_WIDTH_CHAINED;
 
-	fmt = mxc_isi_format_by_fourcc(pix->pixelformat, type);
+	fmt = mxc_isi_format_by_fourcc(pipe, pix->pixelformat, type);
 	if (!fmt)
 		fmt = &mxc_isi_formats[0];
 
@@ -803,7 +829,8 @@ static int mxc_isi_video_validate_format(struct mxc_isi_video *video)
 
 	state = v4l2_subdev_lock_and_get_active_state(sd);
 
-	info = mxc_isi_format_by_fourcc(video->pix.pixelformat,
+	info = mxc_isi_format_by_fourcc(video->pipe,
+					video->pix.pixelformat,
 					MXC_ISI_VIDEO_CAP);
 	format = v4l2_subdev_state_get_format(state, MXC_ISI_PIPE_PAD_SOURCE);
 
@@ -1222,9 +1249,10 @@ static int mxc_isi_video_querycap(struct file *file, void *priv,
 static int mxc_isi_video_enum_fmt(struct file *file, void *priv,
 				  struct v4l2_fmtdesc *f)
 {
+	struct mxc_isi_video *video = video_drvdata(file);
 	const struct mxc_isi_format_info *fmt;
 
-	fmt = mxc_isi_format_enum(f, MXC_ISI_VIDEO_CAP);
+	fmt = mxc_isi_format_enum(video->pipe, f, MXC_ISI_VIDEO_CAP);
 	if (!fmt)
 		return -EINVAL;
 
@@ -1281,7 +1309,8 @@ static int mxc_isi_video_enum_framesizes(struct file *file, void *priv,
 	if (fsize->index)
 		return -EINVAL;
 
-	info = mxc_isi_format_by_fourcc(fsize->pixel_format, MXC_ISI_VIDEO_CAP);
+	info = mxc_isi_format_by_fourcc(video->pipe, fsize->pixel_format,
+					MXC_ISI_VIDEO_CAP);
 	if (!info)
 		return -EINVAL;
 

-- 
2.34.1

