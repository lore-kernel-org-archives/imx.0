Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186863;
	b=Nb7oFeBOl4GHHXpWfHVjd2yy68kAGfdwB8IoHGeTJTM04wKR4VMVKI/JRf/KzNCR7f//
	 TD7B178/uPWmQwULV6uI5Q96QW4ozpjKGTpDIathnLpLO0nk5rmK0BI7BHJG2DhzYZhh+
	 kIrFLNN4d2t0l+1tNUb7tVoAFwmemWtmMjxp/o6dj8fI2CTnCoLQIbXkd5rNwJKL34oSU
	 xPgAfJxPg/Q8nx952RxjXm+EeaX9OQj+usiiSfPxb2boayqQ+QT3EJ36Lek/Ga/1mnrRz
	 vRo2yyLQ9TLgYPvpGtJxVm/Qh06/cE2cpjWwOCMxvrSIanJ7y1foOxDwiMyXA7OozIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186863;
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
	bh=2eF3yke+OXQwsKG+X6CEsxdeDt9OO+xu4+3px/1VsbM=;
	b=n1RsRuP1Q5PySCa8oZAr0df12Gx3luuT7nDaeLPV4yYqXaL95aMRIfD+6dsupCHrTllq
	 9HZmw8WiC8EzA4K1wO1BjlLsyKJIjG/mUa74pVUjyElVHL9npnV0dOTAfVTnIIry0PByI
	 qJrwg4m8RMO29CdC6Pl2eCPsluGxEETxoY/TNO5vpaCDUbwArHTtkGn4Ihc3fzdSE9whj
	 WBTuOr0xQaloU2yaPrFnG8/SZczE5xVMTP87mIyyh9UJIHd+9OAI2qHGulMCygAGN86DR
	 00RH8dN5bZ1JzACcYpShRx9T80CCQc12U0y7qfZo5rtPIuhOAKXeMNsuNJ7pquU3EQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mnGxWZoQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013001.outbound.protection.outlook.com [52.101.72.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58ADD606A31A
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 08:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58ADD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mnGxWZoQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ELuO+w4741CcPY0gJrrOpYxTxyvcz/T8hJjy492y7d95txT5JwKv9fYdL9U235WIZ6Hro0qiaO5AMz48CCEYR+BCbAqUg8ySsw38tWnAQk213cUXSnU4bVSJdGhjaxezIcZA8ZE2SG6K7AO7LmI9HnPY7UevKcDSAn9kzl8NSZwY8TJi5RSZ5a6m46QUefHNabsNW6YHbU4G1N8VkFEdJTsxo2MDqw5pH5zvK1H8N5hgO1PMmN8tcrj4kMT8tMBhfr7fcOI+aJ/ehghBJn0RdhfxE+QgWeWwoUFHfO1nncQxK+cRZeseDCV0u75+b6CWkNTp1ncOs9r9EOof3hftMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2eF3yke+OXQwsKG+X6CEsxdeDt9OO+xu4+3px/1VsbM=;
 b=k3YuhaeSxrEGNINkogpisf+ebGusB8WPCAcl3bCX0MdNsEYbPeqV9wTlFI7RNZVroTDrf0SB1O6zYtjLMHJE7n4L+4AwUlVkfg1u3Khq3ir2owQC9A9wGDkZpQm+9Kxz2tCetLidMi+8islfhbykJs+lmkKz1Lac/0zI8yAGNhwH/D9VahX+1EJQVTrnyGSMWD+1g6RnICBAl7pLO0Bb1P4vpQY62wtt9R+Xe+o+e2xwTYZ2ng8yLrD0OTcki7iBcu1ZVjznY6xF/R901GVZST7Heisn8aCVpq5+poGIv6AP+uS4qMy9lEoJipH5tM+8sg7VybrV993HrRe9IjhYKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2eF3yke+OXQwsKG+X6CEsxdeDt9OO+xu4+3px/1VsbM=;
 b=mnGxWZoQUHZK7RvGP5ZRIDvtiIMLoGdVijFlBhcPBuy2qRR0oPm5vqrPMqJxfUUPhaxgud09cg1Zz4EuQq1kOjX12bs/oQ8D38XJ4Jh3cAA9aBOpcDwTFvkQf4oXmyF8XErc04086KU9kMYwdqvzlkZSnr5ZbVLD0wpLw/mKjXm0Vl1LcQZMjD11LORHwYTO/ZXiPZFpCU9yCLiKveHlqjtziSkvAKPIhlgYkzjDG2SPskc+L9mJTcIEltu9MSqersqnZg3cMZ5il6cGle3yTgujAYOuTFQjtXrC4ey3wxr4e/Ree37HW/eFVtdze+6Pdy627IM0TrdtH+pwNxGFzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by GVXPR04MB12059.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:20:57 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:20:57 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Fri, 25 Dec 2026 17:20:01 +0900
Subject: [PATCH 6/8] ASoC: imx-rpmsg: Manage reserved DMA memory with
 devres
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-for-next-v1-6-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
In-Reply-To: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SE2P216CA0165.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2cb::14) To GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|GVXPR04MB12059:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5150de05-d309-4115-8d8e-4d6ead02e2b8
request-id: 8cc34440-4806-4e04-13a9-08df6260008b
X-MS-Office365-Filtering-Correlation-Id: 8cc34440-4806-4e04-13a9-08df6260008b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|19092799006|261223233116899003|22082099003|18002099003|921020|10067099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	3UNqC2qC92BgVDQnRf4aiOfLyhtMOD+y6FuiOlBBC7N4N9D2ZA/2o9g6YG2CZ4RwE7CuMOb78VP9aItd977UyqieIBxfO0gyHLecQ445msZ03osThh1guWnciqDE6YRrlbSjtMtxvsimWZZ3QHGja4u+X6AZEokqdRGc8WGhOnLiG/2Z2frOHCwCksfVj62pvT74r20gcmnMwuV0KDmt/K2dyfIk5ja6k5Y6cqqVEvnkY12gZAa+zIzPsvcT1fKt4fC7pOUtybk7DAjGy+rL3goE560HrTbe5LSh+b4N5BqkDfWtJS3tWdlL8Cq7ai8aa4qBjVRf4Kmm6hQhDhsIMOPzu+PbCazN4ckOPv62wxpfgV4eAwQM97cBhmB8IrN+uAzYhRivwGt6R1JSI0+LPplE1iURFFWsEkD0jomfyRyPTvjDDnN63GSnvR20b6D6vNDX7YQg3w83rm48ONFwHZzcjaPIWinU2Dy3HXtfFYCRBb+UPoOsACJneouZUZrFIJAUvGX6cw95kfYa7am4MfIMkk1sXR5V9jWJ3iDXq7gDzJ+eGGC2sa+rJLG6GHf9ISbjElL23JsdRPws1Hl6G/pzcfxDGcm/sPZlbz89rHLGZU33raUbnyfjy7Hzyfr85A/uiFgU3QRtqaBE5rmAXnKwY0YOqYhO7btej0ot4ggOnTKVJhUFS6oTZ8ugLOi4haRZFUgjbbRMNzDy1psdMg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(19092799006)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aXNCblR0Wm94Nlp1TStkUkM1MFNtTkZCcTF5anVWSFhZa1lIRW8wdCtJQ1Vm?=
 =?utf-8?B?OEhvL1pYR2w1aGZ0dG0waTJhNFhseWZpcUN6VUZSY2JCdFF6dHRIOCt5WjFL?=
 =?utf-8?B?Y204SEFVQjJyV01GNnoxWWZJM2NlRkdOUm1sU3N5UjUrTjBCYzhHQko2NVpw?=
 =?utf-8?B?aFFGTDRadVRyT1B5TEJvTUsrWTFBaWVraWZwUFgrUS91TEo1d201QXBzVGpG?=
 =?utf-8?B?S0NJcTJLeVJiWFMwTWNTVW1LZ0UxTmp5U3ovazdFeXowL3ZqcU9pZUxVRjBs?=
 =?utf-8?B?U2tCUlNwemw1aHJ3VmxzMWdiZUpjdytpRlpWUGxjUzJXWXVxR0tXNmZUZzNj?=
 =?utf-8?B?bFVpY2RVOFFJY1F0dnNUbmltcmNDc0VCVEF0YnJsbjB3OWxOZ1FWRDJqbjQ1?=
 =?utf-8?B?MHFpeUdXRVhJVXVEVkFTbDY5YU1UT3N1ejhTWTN6Y1IzUGdTbmVhL0dSNGRF?=
 =?utf-8?B?U3BXL2h1RnVyZENGYVlWcmF4N1puSEFvTnhlK09tZmtIY1p4dUNnNllTSjhE?=
 =?utf-8?B?SVNrS2lUQ3pGRWxuWVhKcTFaOGp6a1ZNbkYyNzBiY0c3akxBSzVPUE1kQWlv?=
 =?utf-8?B?azBud3BleXdpSFV5SzBlVHZRRDh0K3VMRlRGQXJENUxPWk9sQ05VY2N0K015?=
 =?utf-8?B?MWdGc2QxVS8zL3Z1d1h6WHgwUzNPakE5Sk1tZVVieS9FMXZxekVuRVJGQWQw?=
 =?utf-8?B?SmJKeC84Z1NRRU5XVWxESFRMRGpjc2tUaUg1bkJiZDlscWpaWHB2ZHpLQnAw?=
 =?utf-8?B?UElxOWsvOGQrSldkaG8xZTRiOXJ0NGt6YWVpZHVzdUdDRXAwcU1iU0Y0SHVh?=
 =?utf-8?B?NXRQbi9UdUpjMlpQRjVkZUtIc0RUVGIxZnJFVnU1L1o5bWtFNUpoRHlPUjZ0?=
 =?utf-8?B?WFNZM2pvZC9ESFNCWG1IOGhwVXRlQUFCUjJKWmIxV25NNDFqWG1DVmcvSXhr?=
 =?utf-8?B?VzRSdk5namFvdng3R3pwOXRmcmdzTFZ0dFJuTmM3K0RqMHViY3BGS29BazFO?=
 =?utf-8?B?SkNaSUJqSTR2K1hBTDQweXhFSm9MNk9wNEZiZFc2VnBudGtScjF3dWwxN2M0?=
 =?utf-8?B?ZU84UGJ3OHFUYmEwYlpIdnFXd2JEVmc3SFpQV0h3WDJzSElhbVIyL1ZzZXBk?=
 =?utf-8?B?akNwWnk3U2cycFVZMmJ2WCtqZU9TeGFjV3lNbE5LQldWbjUybUFXNjFOOC9r?=
 =?utf-8?B?WkpuVE5jeHhQcndPUGlEQXRYQVdPdVh1OGpyU1orQUljTENiSy9OTDBIeFVa?=
 =?utf-8?B?Tllva1RUY2FORE94bUFmdTIwVlRuMmR4amcvYzJFL1l6enpNSzBMeTVvTnJW?=
 =?utf-8?B?Vy9mWi83QytmYktzbGJwckd3V29UU0lpYUhGckY0cmtJb1BNQ2JsQk8yNnow?=
 =?utf-8?B?Z25GZS9waXhZU013TVBmTUFTejBWMkQ1QlUwS0g1KzFxWEpBQ0xwWjNaTXdN?=
 =?utf-8?B?SUFjemRkeldOUW4vTTNwMklBdEs0SURXdCtIR1FrNS9oZUsrNUVRUlhJQU1G?=
 =?utf-8?B?TzR5Wm9uQWQ1KzE0eDlGTzJ0STJuUGlDVXord3c3VjZxa2dzMGU0MXhXU3Zi?=
 =?utf-8?B?MUdTMnVNMEVmbDloclpIc0p6VW1oYndpKzZ4QkJJTFVQRHFIQjRxditQby9Z?=
 =?utf-8?B?WU01WExpMVA4TC9zL3cyUzJ6eFNpLzI4aVFNWjQ4ZHZMVFNDdVl3VEVtWko3?=
 =?utf-8?B?czZzUWpyeGVGZlVpbGJlMlJiajdzUmVuS0NHR1d4MngvOThXN2dubE1LUnpJ?=
 =?utf-8?B?WDFqWFIxNGZKTjFYcW53QWVtSlQwdmJDWWRmMHhLZGVQWExqTFdJY1lwM2Zx?=
 =?utf-8?B?NTlkd1N1dnBtcnVzV3BEWWtSb1Mvb2JEcjJvc3FnVjNxUmhqS3JJaWV2ME5K?=
 =?utf-8?B?QjQ2a0xJUTVYc0lTYVVZN3p0WGJ4dmxNemtQWi9tTzBUdnlHa1Q0Zld2TER6?=
 =?utf-8?B?cmIwUys5Y2hFVHBTbFN0TlUvdVVUU0dMR2hsUE9VSU8vMUkzZjYxVFFzME9i?=
 =?utf-8?B?YXNnN2RicGJPV01SVDBITzNQZjR4dHJhNi9oWGdwclFhMTBJalVPRHpYa20y?=
 =?utf-8?B?ZlhhVmczNHVVTzRCckZ0VGZaN0N1WVV6TG94VGJhZjFtS0V1dUV0amtvMW9l?=
 =?utf-8?B?aWtBMXlLRjgwM2hBemhmT2pTYUZYSTlxMVJManhQQy9qVnR4a1V5TUNJNjUx?=
 =?utf-8?B?bkxNQWNVbXRrTTdXYXQyTWFSRkxxa0ZTWkROT1hPUUtMa0dDdGFBSzhoQjd5?=
 =?utf-8?B?bWlYMXFSL1U5Z1BsVjRNeUNWeXdSc0JMSFdvRWo4MUhadlJSNmNoaGthcG1o?=
 =?utf-8?B?b0FrN3E5NEJnVGV4ZzdRbWRPcFhRYzZyWGdsTkp0d3ZMMFJCalo3TGpOWDVC?=
 =?utf-8?Q?aDa0iXaUWNUrI3JrtfuLe3AvS2NML0fd0iyaK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cc34440-4806-4e04-13a9-08df6260008b
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:20:57.7120
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lwFlz3rO2/gpp8KpDaQpsStQDgXZLdT59ycXUKgJR6ltttWxnUPHTKjrFbPFggQicW+77Qnf6RMNbp0JyTxIlN5oaRnV6HxTVoY/JV5uR7L2GlI2aMn+pAOTtJcpJESN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB12059

From: Chancel Liu <chancel.liu@nxp.com>

The reserved DMA memory assignment is not released on probe failure
or device unbind. A subsequent probe can fail to assign the region
again because the device already has coherent DMA memory.

Install the CPU DAI's DT node before calling the managed initializer,
which still selects memory-region index 0. Release uses the stored
assignment, so it does not need dev->of_node. Register the card after
assigning the region so the card is torn down before DMA memory is
released.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 sound/soc/fsl/imx-rpmsg.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/sound/soc/fsl/imx-rpmsg.c b/sound/soc/fsl/imx-rpmsg.c
index 31ae8e9feb78..9a0746a65dd9 100644
--- a/sound/soc/fsl/imx-rpmsg.c
+++ b/sound/soc/fsl/imx-rpmsg.c
@@ -199,10 +199,6 @@ static int imx_rpmsg_probe(struct platform_device *pdev)
 		goto fail;
 	}
 
-	ret = of_reserved_mem_device_init_by_idx(&pdev->dev, np, 0);
-	if (ret)
-		dev_warn(&pdev->dev, "no reserved DMA memory\n");
-
 	/* Optional codec node */
 	ret = of_parse_phandle_with_fixed_args(np, "audio-codec", 0, 0, &args);
 	if (ret) {
@@ -257,6 +253,11 @@ static int imx_rpmsg_probe(struct platform_device *pdev)
 	 */
 	data->card.dev->of_node = np;
 
+	ret = devm_of_reserved_mem_device_init(&pdev->dev);
+	if (ret)
+		dev_warn(&pdev->dev, "Failed to assign reserved DMA memory: %pe\n",
+			 ERR_PTR(ret));
+
 	ret = snd_soc_of_parse_card_name(&data->card, "model");
 	if (ret)
 		goto fail;

-- 
2.50.1

