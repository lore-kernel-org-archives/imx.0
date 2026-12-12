Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797044619;
	b=27+JFHkYbzg8wGRXvW9YUlvLfRSc3hr1I62+r+4gshXflOVC84pVdjS4NX3BhQYeLsCZ
	 Vd6Vqx9zPp69397qzW1Xsh3zH0JY9t5rD05e3wTD/BBCmBcc4g5Uh4NUigPx7cysqO33L
	 N6gr/JbcAM9cQN3yrEd7bREuJdzd357kOpMGXVj7jAO2LECGdpNqnxrIxNKUcAQCaZDFW
	 37sZjQ+WRJ5fridUBU8uPPaBtkliKGATbYmc4Sr91A/A4BWi121R5XdRjtPuRLrUlhpsf
	 +gK08gObQMZq25yoRKFnP6aMkjhnE/h6vy7NeGhSfu4peRs40Yyx2R6bQEEVzOEJCHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044619;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=bUxJER4Am2UQZFkp1Bxx7Dmd855qETOwoL/DcwWCvMM=;
	b=oUkCRso08pj/Fz6mGvcRE32Jlq41nWxwPpxyGCAK5bDygQK7ZXCbGnESysPiQ7lsaZWy
	 4fn1D99Sy1M5sGZRU78c5lfJZgguVdzAeV0Z5TLE2b6WbjXK7Ivv4L7dSDuWrmp68trxN
	 66BLwlHtRHqEBrQRtxYa73fwf+EcTZRoNXM1o4fbsdoo1YCJOKkwLaKF0HbqL8qwHtmfU
	 +03DXyYxIuQFbxi4LXonmDVKW1gev9bLs2vsBmTRPp1zJ/cyM/ZqLxcudBjMOyG/QSmJ3
	 3zSJD60QR7gq71tfUjkqbwsozNmVNcZipDG7Dfxl9UzmKvrmSdjuRE+v3aYo+CJ4VhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MgiUsTST;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.37
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010037.outbound.protection.outlook.com [52.101.69.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9B3606A31D
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 03:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MgiUsTST
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sGZmfoqcIOk5+8dQBJRDJ7JSYsWECDu5lWmOc6a//rL7HHZiICK8J2ffwKApG1EGanRpgMacvNpO8XMkSKp04Acv4epCpkYeQ+WbcPjv2bkgr4w3wP7vSiO4jY57eSkuYfNTRaS4+wSQs7oUPiizSfc75QDN2zv8nTfD6PKiynO3QB/IYTrgflQ3ZB3ay9Yz9Zov8c1pzCCwsJ9XX6ZM3zSQFadTpOXWaS7JqVbQK17CIAWqC7aP1d17XTj/BrHWmVe2TWjyq2PUmlU5+i0wbRjRUhbNR8TumIawWCve4pgC9jlGMHfohged6S4FNbVJskFcARFLUKXyjmNqSJib2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bUxJER4Am2UQZFkp1Bxx7Dmd855qETOwoL/DcwWCvMM=;
 b=zMU09ekU2Y6t9QDLNaoHLMR+GIdvkxesAVDUp7WHVHmTf8h3aHV0W3G4T5SpMV+L6Wm9oYaYVJT06Peu3/Oo+UqJ9TrdmAi7mf2kwz08aGN6EphAoj/QUgEeOKTyrvnMcD7IxDZ4SF/o7gXS2qu7cKvkAzA8r48ZQ46H+5Si4dXqx7SngYdHUI/Ko2Y3ghpq6wiX0M1+11iM3wVzsnqe33DYggqHeHzRwR0XuajdMkoC18fEPcR438XC7OB3OEi4ajGONdeHe9E2K7BkHLY7kYvYvXRWnFKU6ZQSPMUZKXn2cNZ3k996tSQjYtVMoWBDJRPm4bGvltmVrjl0Rguvkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bUxJER4Am2UQZFkp1Bxx7Dmd855qETOwoL/DcwWCvMM=;
 b=MgiUsTSTjE3TbIMJgyLNPWHpOWtoeGyszM5T5lFzuonADDBJtRX2UTmTDsExoXdQI73lU8uSwF6gccEKho1Xzrtyv/o0iD2H8dzoIsIWtQeAJ0Rf1BaSMiGZ9q48zMwBKMhd5XEhiVzLsXZ1Wlt49VGF3E4m2fmLqHDa1oS8Abr5VP5t8BpGT4TBX0VoQa7feEMJ1EUBB4ZaeOZUhnOB7+MIZ9PMiJFCODCcQlJ0LrKoO9R+6Y1MFtPeB6XMW58g3wGRkAz2m60pY9uz0XAnwCW19c6jiBB2kAozsNRqywuLVruq8JnBB4576P8HzTvKLgoXlutcWq4Z5IRmHhVJ2A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by GVXPR04MB10924.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 03:03:33 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 03:03:33 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Frank.Li@nxp.com,
	gary.bisson@boundarydevices.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 2/2] ARM: dts: imx6q-novena: Describe the Ethernet PHY address
Date: Sat, 12 Dec 2026 10:59:56 +0800
Message-ID: <20261212025957.1483392-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261211155536.916824-2-festevam@gmail.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SGAP274CA0024.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::36)
 To AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|GVXPR04MB10924:EE_
X-MS-PublicTrafficType: Email
client-request-id: fd51d87d-25f7-48aa-9cc6-3e9342efcf5d
request-id: 10b33a34-bc29-475d-9dff-08df57fc81b7
X-MS-Office365-Filtering-Correlation-Id: 10b33a34-bc29-475d-9dff-08df57fc81b7
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|376014|23010399003|56012099006|261009223027099003|11063799006|6133799003|3023799007|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	h12MtcqABNFvXs4HAy9ELEagraecrVKENY7JYInkVycAHv2BwwIpxnxtIdiJmss9ggxNWRFR1nUQM1QmfPOwVSX3kCtkcIRCq9wxm34E74J9R6O41UkU9Q2O/hl5KRvkwy7vhSKqxxrrNYpuWepuwJBlhbwY6Paee+MCcfU5eru3P/39tiGEUhbvRWSmL60D+t7su4UxZnwfTX0lYZDTC3F61lvGUxPzAHkpzQ9Yy0Vh2NZIr9n188u1op4V5DwWJj4cL0XUNvwa4kl8ITB+npZZk17aNEzDTME043h6uIDmsYnwpEB8Nt9cFeN4umzsAN8nF6omvYf/gZpNT8/Xev1aFUXndj6FQEuLkXEWWbOyD9qg0I1mmA1ix8epX7cAvKovxXFq1BWbuDLnEbTj0IyaN/qtFTm/KdDqWs6LNYKo0LqIwuuqrFnxSZuQIubopSHb4V8Uyp//Qz4W0EctQ5jAh2RL695BCU003HGV/hadyB0PvDKWi24ELNE16PKoHSuzPIkyoTjv13sdvL+x7UqEDexALkhIXGGiw9LkIYWW4SXwRdN9/OFV+vbV/9O5BNG4X2QdcfrYupvVlgL6rZ3p14NszaRUPIhm0Ou72D11nSy3zxfKud3gvAWwBz79AtMkkUgg6a/qLAN+effX+cebeLBmhKCdwIJqFxPEHL0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(376014)(23010399003)(56012099006)(261009223027099003)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Gt3sXwWfwD997hhnnv79SpzIRYXzN9Txh3h8ZZ9EpSk5G6gp/BSd10nYvyWl?=
 =?us-ascii?Q?vJsTCjZrDlgOmBg+Xf1DeEmBbjF9BdYGNeY1IZCgyxoDm2uEEzT//YORORMk?=
 =?us-ascii?Q?9n5Bvci3xVWSkchJffLxQ3ENgMJ6flgqP8bpOKrH35vIuLy654oMu6sk+rkQ?=
 =?us-ascii?Q?Qrbnsc4rxhc7Fe0KQTK0lgo6dvJfW5BI5RuHHoF57jwr29ix2uSaq6e/lKhG?=
 =?us-ascii?Q?U5ctTZ+Iq6tdizkZYOmID7LlmRfjpzvmR7MxpXLEtVtmBM96zuqFtFh7WjKw?=
 =?us-ascii?Q?CgOAQaVv6cCjQpJzeuffxTCcAjxOVxwC1paN9ZJWPq4END1GxdOMrCtIZ75a?=
 =?us-ascii?Q?sGwJM+GKayelEQDeDJh5QM45qW5Y0j13TrPJUeT0xCphBW5N91N3niR1yee3?=
 =?us-ascii?Q?UGqixJoBNGDNJhxPBpG9kOiXJVxvmszFhn+8mpUDoTa5TiUP/FqaMzWAWT+g?=
 =?us-ascii?Q?A4ovD2jlDI7lkjXSHQXIlHzTIqAOcGUPrZW/HwwstddL4ptZNu5IYE8NbQse?=
 =?us-ascii?Q?x/xP/3q5CbIkC+k10dv5fU4pvh38L7Igs5ffMWIOvlkCz8EouF69b4JUIIMn?=
 =?us-ascii?Q?OiFAJuYXi5DadlhB71ShlXMXMmCXF/rEv9nPz7ZmVx7mj8JwNsG2ZFH2i8hM?=
 =?us-ascii?Q?MYKA7oiw859nkI697Z8El8CClWaKuPM1O1fdQeoGXNw4YVdAjDgVIdm5JZBk?=
 =?us-ascii?Q?MuRPdebWn3qxALbUJTpe8hRRCyF0hdYDPqNgrSeSKn9oDzFjj4Ybx/h1ZaOX?=
 =?us-ascii?Q?hRTAJqV2R6/T03/bRhoOPqmqLIk732BQTlVJ+CrxjUBeMCDHzaDyHbIdT9xj?=
 =?us-ascii?Q?kIi0RYMAmAtl4JRD36uEY4OQLS/FbFo21rObhEhT+kLoSawP6fMwarNM4OCQ?=
 =?us-ascii?Q?Nuw1o0UJsxWeIsv3I+aonTpwNQ7w2+VxCUv9wmx/Ow1c4ye2UAvo5zGZ7a7y?=
 =?us-ascii?Q?sxSImGWivlDChCN5iPcubMX3rDYfIdObdmRxfOpUdH0ymNa0bHJU4Kl2yHLC?=
 =?us-ascii?Q?UC3RKDaY+P6OAwrG6abxGl/gkjSuxEWy84kKv8DEg8dvBl8XtQBmNk7s4NKd?=
 =?us-ascii?Q?/HOJaJNYDold8bKLKk14zABQFAvoV1hW24tOr+OpaiAhF8TkeGJsmFGUY9/l?=
 =?us-ascii?Q?/gVvTIRVpNKpNj7/HTi5hUGKVpw92EVx+J5B1odUh8eZPO6RqdXyhMvSn3/L?=
 =?us-ascii?Q?cTfnPbs1x8rzJzGLbnHwHS//QBC4ZK1O8dWh7blBv4k5/eOVa9cmjlwKoHCE?=
 =?us-ascii?Q?Pk5Rg+BTUq5iuiBqsbVTBpa/Jqk+mIM4xVfiDQKjZXX8pTvjDlh1kz57TSqW?=
 =?us-ascii?Q?ApZLyeutTFhLX2CPXrafRi+otb2nc7xpmlyIiwRuSJAA+dGPQQnhTGZBjoPW?=
 =?us-ascii?Q?zidFii+bBslPmR/4YJ5elduo56m5EfnimdA6yq0anzHVQ25J3EdWYnmZXKUM?=
 =?us-ascii?Q?znS4trSLQrXsV9H3OT3HAhcB08f9hWaE8qs0KPau4KGJ/+L1Wyw/LTgd/FeS?=
 =?us-ascii?Q?5vl5YpFLD8aWwphz/L+P1aB5JalkN1bXXqBpIobFi5F0vStfwTpYpHiND48f?=
 =?us-ascii?Q?DxMdnpzkXDo42SzFQimLL+D+ZiBqlUPVQiUMNHAOPAoT42IwS0Djb/Jmpt6i?=
 =?us-ascii?Q?emoJ+wrHGOO25toNJMTL29YA1WRVpmBYVeo4I0ilUdQVI38lKuzJX/yHJvTT?=
 =?us-ascii?Q?h9o4K+w9+9Q9XroPf+6uQj+5MOEECWrDu8gAkvUSGh9v8aCzap33JGt0uoEh?=
 =?us-ascii?Q?F/hwmyalqz3s2H2z8/R9WI6fnA9irQGorqBQKkBwvfwMCfow8dan?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10b33a34-bc29-475d-9dff-08df57fc81b7
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 03:03:33.3165
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l1R9VxLbUzLcjqt+okOI+HDqrJHwfWt3zi0U1pHCWXFAa2AwrAFxkxlM1wwdm4s7CLO5G5ASGW2YLVxNUP2YSrTGXA0ri1smR+5MaNJGoyvW7BBi9SvwQbWuHQilmqRb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10924

On Fri, 11 Dec 2026 12:55:36 -0300 Fabio Estevam <festevam@gmail.com> wrote:

> The Novena Ethernet PHY node has no unit address or reg property, causing
> dt-schema warnings:
> 
> mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
> ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property
> 
> Use MDIO address 7, which the original mainline U-Boot Novena board
> configuration specified as CONFIG_FEC_MXC_PHYADDR:
> 
> https://github.com/u-boot/u-boot/blob/f91c09acf5c58cde552e4036fe48b8e47e92d69c/include/configs/novena.h#L130-L140
> 
> Signed-off-by: Fabio Estevam <festevam@gmail.com>

Acked-by: Peng Fan <peng.fan@nxp.com>
