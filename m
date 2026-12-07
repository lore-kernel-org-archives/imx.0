Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674507;
	b=cMmQswdAZt3h4Aowc0gGq/zuT8RKU8dUEtkxnsXwO/70Ve9seLizvPRbtGm6/DDDFGm0
	 F6S5jVu4oQ6tsnTh+GTQH4sHU4KUzUWMKJVrRmJikck6leVSgk0eQsdeQyWEUAiPWfg+M
	 bD/bM8SyMlm4+trF5n8TkU6umXYftzlg4X/QAAoIt5MFfGgxVEbSyu41FCv+J4rB8d2fp
	 kCj0EPGGX3CDyZlvDUNff/hRetxJ6ynpvihyyYR9/5OL9xplmMQ+s4HZTewzUNhFNAQsX
	 M9isixMe3QP6oQl8fnJ+4aLJuFjVcHeVMZ44cQz5rhOsNW51T6IqT0vXND0gSU1UYJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674507;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=N8g08/jNQ8Sj8RfjAUewKJuo+OJqn04ASecbpK5cGbE=;
	b=DcL7Jsl4424HBs+pJhv0fH99jPM8Y8Hek7VlkBqgVUXS9onZq/cndajk/iZp8jVozqDx
	 O8ydRbuDuzJt3cjfWXo3EvTEVu6hmat8MVPjlp7WI4ZMG1LiKMPSbw/TJuScRRn3bmvpz
	 ZLQdSSfZj3Z9i5+htXN+y+JqZ2cUoQ4nJKB86Lmwd99fowCnUy/vYCJvipsMQQrfUGRH0
	 CtGlxaFjXXLkVg2L8C3dZmsyEOcyAIrTVHrXlVZUyNzy6vlLDojAv87uBGJhR9cmwJJvK
	 P7H8P2PPECjYgGlEIOvwdNwD1OvPBQ53hgnt6oPEaNlj5domjcp8wIFQ6vItes5T1kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fAseGayq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.54
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011054.outbound.protection.outlook.com [52.101.65.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402C5606A33F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 20:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402C5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fAseGayq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DTSuyPEOsE84U93HA5Qs1T32YLxZ+xzPXZe05zoUgYkxJRk9FbnOsc/5KV9CIriIDbbwzJvsQZC7AeUs9oTJo4/vY7XWz0yeLciXAua0vVhvQvl+gHeOPDFZBHrJnazkklVe9uTsIpACjEgfQj9NiW3lHG5rGr0VVTdhoHx0s+W/QEkCRRGvC9n5aO+HWlvfA2OxWzGpDrz5xefsvcY2PML1660M1oSY9oyxWK8/YWkbPawMqsTntAkf/05OJOcKuhGe8DT0IR/+zKTbU8g3iP3qENanrfaAUBV8eyKg/PsTOd/gxHjkF9E8Zhi5VDS10boYOEQqkM12UJQHyhDKUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N8g08/jNQ8Sj8RfjAUewKJuo+OJqn04ASecbpK5cGbE=;
 b=fn41Iek7Rnef7uAQ1mCV4RCkG29kPR5bZHFHbQh8IWl+J1/+tCO6oHFEcPJq6v+vVduA/ntabhjZU27Qz+FE6PCz+oNfbKF1e19rdQNdIx69kyJX0Kht3SRXZ9OY0gyFUwlyaTPUwGZsIWZE9oWhV/c7JhZOGV8Zup/kwDPTLux1qjR1V8U5s6YB+RrJrRoByiogfdbvSvbaX4ZczjKanSCqqn4XPZ0d/JapzqN0Lz5gDUmh8DvLoutiPIw9IJAYUd7kAIPDke9KX911+3SormBH9ihUVjJltbUUILWm57nO7fnY3wzU8UEf/Y21OhxEhY15ldTN4AFZ+oV9sSk3sQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N8g08/jNQ8Sj8RfjAUewKJuo+OJqn04ASecbpK5cGbE=;
 b=fAseGayq1qb02YEh7L0+3c+EnPSsXXG3seEvxP3g1/dV8AHvMrjmqUUohD9ww/aWbTELWXjjI5m1J9e0c+4f40z2dVLePQGzO6beDc95hf61yNXbKmK5UkodlOs28YZY/XOtSQ6oZrrXJqLi6seYphQp2YgS3oJfMA+TXtayW3PKTWrvx6y5o9yLbReJzQ9mwhWmIp98cFAJpOKqluJjJizGiUXAgpnUxVuCbeNbXha0s16oTIlE4t4vWaGvTD7D1rFJGMNIqRRb2sCem9DLbYePapcVKfUHFddZgERlpCY3IBWo4cOrx/HkCdCfqx7cTUEuQomkOJqPxGWv05ofoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8527.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 20:15:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:15:01 +0000
Date: Mon, 7 Dec 2026 14:14:49 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: Re: [PATCH v6 05/13] ARM: dts: imx6ul: Add Variscite storage and
 wireless options
Message-ID: <axcTub1Xufgm51Gz@SMW015318>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <27196af3d257b13f19d85c4b84dc14005f65bf20.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <27196af3d257b13f19d85c4b84dc14005f65bf20.1796660600.git.stefano.r@variscite.com>
X-ClientProxiedBy: CPAP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8527:EE_
X-MS-PublicTrafficType: Email
client-request-id: 82d6b084-a672-4ed7-a39b-750f18585d66
request-id: 430cfff9-1615-484d-40ca-08df549ec5c2
X-MS-Office365-Filtering-Correlation-Id: 430cfff9-1615-484d-40ca-08df549ec5c2
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|19092799006|376014|10067099003|261021123027099003|56012099006|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|22082099003|18002099003|4143699003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
 96wTMleiOZFDFd/2Y2UbngULuxvmHbajhs4LF6nsJ+J+cZvXzBCpeiOtXZistK8MuhK1+asAyB9uvQ2bSXybxycZdz36Tshs9ezrlDkPE212+RES/GEQJ7ZnWt6faGwYAwnJh6y39pLwI2nswH077EqOWJ+sV0fsNFWYM2QSoA8DCBCoOFGuAVseTGmNKdMZRYvO/vtAfEi7BJApIUlZdsph+RCd0uo16BpYOZofyHM1s2mMy/A2ulyzGwMqK412kfu9s1uVjeYL00ztBYisbtqBGwmTmeMuw9+fvchu2/kr0JoVeEs9+r7GmxeP5NYGJ4vGknPwONL59xoi9FMCx0Q8x7uXJF7WK8l9aEL9wFi46Tns+JtXXDQ5HXYi74A2Y7MBN2IXqou9jL4ZHXlRxoMe5b+C9ZdMx945YpeJMS5CZo/Gnm+c+LrLPHjbr4wx6OZnDQ0ZhueNBD8yASNnmw5UKE0F3WndUvm/hzCQR3PoKcA00YXJelcj4aAnJCyafmZq2G0PZOMfu93qQryPlu4eNCFflqwFoqfisiP75Qwgk6A+FIxPe9bQjRFGqAw/vg73vz6CxbOQ4xGhMCe7Pw9WPLFrbL6ICSDINbdZb+w=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(19092799006)(376014)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?NweEHybtKr/pkwTeP1K+ORyfIvTabp/nzk/PE3EqHoHcJ8+JreOy/lpEbm++?=
 =?us-ascii?Q?AruYXdCUL/J3M2QpUZuVe4u+i8BmVd9+x+ayLNbtOwe7Wy+l9aGtbK7cCnWG?=
 =?us-ascii?Q?vaAsg0wPOJ9q8Zm4tbcCEChB2LRiGsl65sNntxlU9djPenAf3POGW41qHd66?=
 =?us-ascii?Q?SHRmbkqPxjrrgtrklb9rGjzcvE3eQovexi40UCbNHBkUuvWkNRs0zQtHAosS?=
 =?us-ascii?Q?ZmObYejHlWh7KbAzeO0Z4LdBr4joYuECXAJwXY8VLaH8KZKdggVE11jg5jH3?=
 =?us-ascii?Q?iXEdbcN18J8YemkFCGDUC58OQ9nuHU14F29ZX7JdJo362EVlZ46tB9EOo9o5?=
 =?us-ascii?Q?iCRQzDFAhh3NdinthXHBxuqtHvbRpNw7oaaYnPQ7qMbSde09aSCFgUzLgVIn?=
 =?us-ascii?Q?1zCuOVwXxXxY7ICXg8CMt8tihzBXPdm0uxfMHTIGv0PCQZJnB4aGLytry3xT?=
 =?us-ascii?Q?T+PO/n8RabRt7Culj8CBgcKEAiqsA8WBPIv4Hcw4ZBuT9WBrmnkdC5VEV3UK?=
 =?us-ascii?Q?Baw9bQJpJSKpKpXzE3Z8qBQf61yHXr970K7MQD8g6dubH3ZNx3S+iYj5nQyn?=
 =?us-ascii?Q?9DWTYX07xoNg8w7hO78Q5UJYNyZW8APPD/02V48L21X0Mh/FTqszTj+8OT72?=
 =?us-ascii?Q?Z7/gfWvOJpKfD5qX0mXnppoo0dQLJ+wHBwudyFuWucxDvBFw1On8k+YQagAd?=
 =?us-ascii?Q?bqRuvBHXrhiM85WUmaxwRSp58XEZTI/x2mnDd6VKSBG2NJWI9NKP2zfCYc+y?=
 =?us-ascii?Q?73vwuXEra00URfzZzdEYcFdXIuaOmbk9n6CksEPF2rQ8yt7KO8vwUe2yPs+2?=
 =?us-ascii?Q?sT3PT9FMhVW9swfASawcZFavMzhtaegYRSSmdmlFZBCLQT0k4dXi9VzWV2sA?=
 =?us-ascii?Q?Hty2dlfSpQWaH7esfTltHr38UAPAyCMOK1nfsBrXoIV3XK380/8Ck74zghD+?=
 =?us-ascii?Q?mVYN/WIMh1hUmzZmJ61Pop8q7KK+qLta18hTWlcU2Zj1JTdsbFr/M+quY7bS?=
 =?us-ascii?Q?xKLBddydI2YiTWN28h//yXHzFdYofzvTsuBBg0Ag3HgqidJPgGMW/BJCoePG?=
 =?us-ascii?Q?quReDskLkKPKgsUS1kHZ4MmlTqclYj/9MBBbyErLbWkFsM6C8m2KluZLoxaW?=
 =?us-ascii?Q?sbPc6viQGKTPH1n0deDUow/xkIVTNxcr76fPwiqZzOJstk2fZ/Ibme12wQOd?=
 =?us-ascii?Q?wbzlwNT+HYpWbTcFxu1HA+bRU8ydNIfjfdPJOWG2J9IydPrBAXuSOLTx7UzB?=
 =?us-ascii?Q?W/7RtFiz3qouN3flpahNNou2FaXn172TAcGtVSwd1RThf3j84boHMyB/Qy8a?=
 =?us-ascii?Q?nuM7rmdX5DGq/qPvUjLLt8ly+TBXZbqj/8fCpFtB+tXIm3Bg4EeFgJR/C1pH?=
 =?us-ascii?Q?8j8mmJX8NVgXORO0NjeduKkbJCYVg0hMGHugphdhLqaxzJjnBidGWZkGu/8Q?=
 =?us-ascii?Q?kneS9P1HjpkPZSkZYkpHHMWBiDLklOo4sqteSVn+j/pRyxVlidTu64Ih8mY1?=
 =?us-ascii?Q?p9cPQ2bSu6JDsEPh0F05edwIej77hx3Egb4am+LlXuQ9goborE1UKGwt1J2w?=
 =?us-ascii?Q?WA5soxO+zIVtxn/CP/pTC/Q3R5lz05LFBxwBFMfG7xLgPBfVelFYjwv9u1rH?=
 =?us-ascii?Q?SXQJTuJwkvt/Q5TEv1wDLJpVdmcx/a7L3fOWeKjApofpAnYBEQ4EZoYv4hA9?=
 =?us-ascii?Q?Cosc479uFB9kjbLeeK/ywReQk/UhJNJLvh/TcJDs7L/CuGeDXG81kd1wxdjc?=
 =?us-ascii?Q?fQmnHD79uKq9plelbSyhcsC/TSy+lYsCyVFHe1V656Qc/IPJ9meg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 430cfff9-1615-484d-40ca-08df549ec5c2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:15:01.2020
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z4qYtxwI/23fJklS78+F3w3UT+g54bI0yGqB4QfBFgemjPGudTk1i0Dt4h9siin/uAKfYy7e5cpzYpxJ9KSr4KvphncDiKR+CQWKI4mBIx0LMIT7+TXhCFOvgO+rmE88
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8527

On Mon, Dec 07, 2026 at 07:25:48PM +0100, Stefano Radaelli wrote:
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> Extract usdhc2 and its pinctrl groups from the VAR-SOM-6UL common
> file into imx6ul-imx6ull-var-emmc.dtsi. Update all four existing
> Concerto boards to include it in the same patch, so NAND variants
> can use the module common file without enabling eMMC.
>
> Add shared NAND and IW61x descriptions for VAR-SOM-6UL and DART-6UL,
> and describe the fixed 3.3 V supply in the existing SD card option.
>
> Rename imx6ul-var-som-wifi.dtsi to imx6ul-var-som-wifi-brcm.dtsi
> and update both existing users to distinguish Broadcom from IW61x.
> Add keep-power-in-suspend to advertise the Broadcom SDIO host's
> ability to retain power during suspend.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
> ---
> v5->v6:
>  - Put the NAND chip on CS0 (nand@0, reg = <0>) and move its fixed
>    partitions under the chip. This clears the GPMI address-cell
>    warning with W=1 and preserves the partition offsets and sizes.
>
> v4->v5:
>  - Extract the existing eMMC controller and all three pinctrl states
>    from the module common file, updating the four Concerto users in
>    this patch.
>  - Reuse imx6ul-var-som-sd.dtsi and add its fixed 3.3 V supply here.
>  - Rename the existing Broadcom file to imx6ul-var-som-wifi-brcm.dtsi
>    instead of introducing a replacement. Retain its regulator GPIO,
>    MMC power sequence, Bluetooth node, non-removable and no-1-8-v.
>  - Update the existing Broadcom users alongside the rename and add
>    keep-power-in-suspend.
>
> v2->v3:
>  - Share identical eMMC, NAND, Broadcom Wi-Fi and IW61x DTSI files
>    between the two modules.
>  - Drop address and size cells from the IW61x SDIO host, which has no
>    child node.
>
>  .../dts/nxp/imx/imx6ul-imx6ull-var-emmc.dtsi  | 64 ++++++++++++++++++
>  .../dts/nxp/imx/imx6ul-imx6ull-var-nand.dtsi  | 67 +++++++++++++++++++

imx6ul-imx6ull-var-nand.dtsi is not related this patch. Move it at first
use it.

Frank

>  .../imx/imx6ul-imx6ull-var-wifi-iw61x.dtsi    | 43 ++++++++++++
>  .../dts/nxp/imx/imx6ul-var-som-common.dtsi    | 58 ----------------
>  .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  3 +-
>  .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  1 +
>  .../boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi   | 10 +++
>  ...ifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} |  1 +
>  .../nxp/imx/imx6ull-var-som-concerto-full.dts |  3 +-
>  .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  1 +
>  10 files changed, 191 insertions(+), 60 deletions(-)
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-emmc.dtsi
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-nand.dtsi
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wifi-iw61x.dtsi
>  rename arch/arm/boot/dts/nxp/imx/{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} (98%)
>
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-emmc.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-emmc.dtsi
> new file mode 100644
> index 000000000000..8e2133fa8330
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-emmc.dtsi
> @@ -0,0 +1,64 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +&usdhc2 {
> +	pinctrl-names = "default", "state_100mhz", "state_200mhz";
> +	pinctrl-0 = <&pinctrl_usdhc2>;
> +	pinctrl-1 = <&pinctrl_usdhc2_100mhz>;
> +	pinctrl-2 = <&pinctrl_usdhc2_200mhz>;
> +	bus-width = <8>;
> +	no-1-8-v;
> +	non-removable;
> +	keep-power-in-suspend;
> +	wakeup-source;
> +	status = "okay";
> +};
> +
> +&iomuxc {
> +	pinctrl_usdhc2: usdhc2grp {
> +		fsl,pins = <
> +			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x10069
> +			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x17059
> +			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x17059
> +			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x17059
> +			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x17059
> +			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x17059
> +			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x17059
> +			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x17059
> +			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x17059
> +			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x17059
> +		>;
> +	};
> +
> +	pinctrl_usdhc2_100mhz: usdhc2-100mhzgrp {
> +		fsl,pins = <
> +			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x100b9
> +			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x170b9
> +			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x170b9
> +			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x170b9
> +			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x170b9
> +			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x170b9
> +			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x170b9
> +			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x170b9
> +			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x170b9
> +			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x170b9
> +		>;
> +	};
> +
> +	pinctrl_usdhc2_200mhz: usdhc2-200mhzgrp {
> +		fsl,pins = <
> +			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x100f9
> +			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x170f9
> +			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x170f9
> +			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x170f9
> +			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x170f9
> +			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x170f9
> +			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x170f9
> +			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x170f9
> +			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x170f9
> +			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x170f9
> +		>;
> +	};
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-nand.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-nand.dtsi
> new file mode 100644
> index 000000000000..cc11408dbd30
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-nand.dtsi
> @@ -0,0 +1,67 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +&gpmi {
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&pinctrl_gpmi_nand_1>;
> +	status = "okay";
> +
> +	nand@0 {
> +		reg = <0>;
> +
> +		partitions {
> +			compatible = "fixed-partitions";
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +
> +			partition@0 {
> +				label = "spl";
> +				reg = <0x00000000 0x00200000>;
> +			};
> +
> +			partition@200000 {
> +				label = "uboot";
> +				reg = <0x00200000 0x00200000>;
> +			};
> +
> +			partition@400000 {
> +				label = "uboot-env";
> +				reg = <0x00400000 0x00100000>;
> +			};
> +
> +			partition@500000 {
> +				label = "kernel";
> +				reg = <0x00500000 0x00c00000>;
> +			};
> +
> +			partition@1100000 {
> +				label = "rootfs";
> +				reg = <0x01100000 0x3ef00000>;
> +			};
> +		};
> +	};
> +};
> +
> +&iomuxc {
> +	pinctrl_gpmi_nand_1: gpmi-nand-1-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_NAND_CLE__RAWNAND_CLE		0xb0b1
> +			MX6UL_PAD_NAND_ALE__RAWNAND_ALE		0xb0b1
> +			MX6UL_PAD_NAND_WP_B__RAWNAND_WP_B	0xb0b1
> +			MX6UL_PAD_NAND_READY_B__RAWNAND_READY_B	0xb000
> +			MX6UL_PAD_NAND_CE0_B__RAWNAND_CE0_B	0xb0b1
> +			MX6UL_PAD_NAND_RE_B__RAWNAND_RE_B	0xb0b1
> +			MX6UL_PAD_NAND_WE_B__RAWNAND_WE_B	0xb0b1
> +			MX6UL_PAD_NAND_DATA00__RAWNAND_DATA00	0xb0b1
> +			MX6UL_PAD_NAND_DATA01__RAWNAND_DATA01	0xb0b1
> +			MX6UL_PAD_NAND_DATA02__RAWNAND_DATA02	0xb0b1
> +			MX6UL_PAD_NAND_DATA03__RAWNAND_DATA03	0xb0b1
> +			MX6UL_PAD_NAND_DATA04__RAWNAND_DATA04	0xb0b1
> +			MX6UL_PAD_NAND_DATA05__RAWNAND_DATA05	0xb0b1
> +			MX6UL_PAD_NAND_DATA06__RAWNAND_DATA06	0xb0b1
> +			MX6UL_PAD_NAND_DATA07__RAWNAND_DATA07	0xb0b1
> +		>;
> +	};
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wifi-iw61x.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wifi-iw61x.dtsi
> new file mode 100644
> index 000000000000..d2f116bc8d70
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wifi-iw61x.dtsi
> @@ -0,0 +1,43 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +/ {
> +	reg_sd1_vmmc: regulator-sd1-vmmc {
> +		compatible = "regulator-fixed";
> +		regulator-name = "VSD_3V3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +	};
> +
> +	iw61x_pwrseq: mmc-pwrseq {
> +		compatible = "mmc-pwrseq-simple";
> +		post-power-on-delay-ms = <100>;
> +		power-off-delay-us = <10000>;
> +		reset-gpios = <&gpio5 6 GPIO_ACTIVE_LOW>, /* WIFI_RESET */
> +			      <&gpio5 2 GPIO_ACTIVE_LOW>; /* WIFI_PWR_EN */
> +	};
> +};
> +
> +&tsc {
> +	status = "disabled";
> +};
> +
> +&uart2 {
> +	bluetooth_iw61x: bluetooth {
> +		compatible = "nxp,88w8987-bt";
> +	};
> +};
> +
> +&usdhc1 {
> +	pinctrl-names = "default", "state_100mhz", "state_200mhz";
> +	pinctrl-0 = <&pinctrl_usdhc1>, <&pinctrl_wifi>;
> +	pinctrl-1 = <&pinctrl_usdhc1_100mhz>, <&pinctrl_wifi>;
> +	pinctrl-2 = <&pinctrl_usdhc1_200mhz>, <&pinctrl_wifi>;
> +	keep-power-in-suspend;
> +	non-removable;
> +	vmmc-supply = <&reg_sd1_vmmc>;
> +	mmc-pwrseq = <&iw61x_pwrseq>;
> +	status = "okay";
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> index 9aab7c402f2c..0a1a23bca0c7 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> @@ -140,51 +140,6 @@ MX6UL_PAD_SD1_DATA2__USDHC1_DATA2	0x170f9
>  			MX6UL_PAD_SD1_DATA3__USDHC1_DATA3	0x170f9
>  		>;
>  	};
> -
> -	pinctrl_usdhc2: usdhc2grp {
> -		fsl,pins = <
> -			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x10069
> -			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x17059
> -			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x17059
> -			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x17059
> -			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x17059
> -			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x17059
> -			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x17059
> -			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x17059
> -			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x17059
> -			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x17059
> -		>;
> -	};
> -
> -	pinctrl_usdhc2_100mhz: usdhc2-100mhzgrp {
> -		fsl,pins = <
> -			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x100b9
> -			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x170b9
> -			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x170b9
> -			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x170b9
> -			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x170b9
> -			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x170b9
> -			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x170b9
> -			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x170b9
> -			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x170b9
> -			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x170b9
> -		>;
> -	};
> -
> -	pinctrl_usdhc2_200mhz: usdhc2-200mhzgrp {
> -		fsl,pins = <
> -			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x100f9
> -			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x170f9
> -			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x170f9
> -			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x170f9
> -			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x170f9
> -			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x170f9
> -			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x170f9
> -			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x170f9
> -			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x170f9
> -			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x170f9
> -		>;
> -	};
>  };
>
>  &pxp {
> @@ -210,16 +165,3 @@ &uart2 {
>  	uart-has-rtscts;
>  	status = "okay";
>  };
> -
> -&usdhc2 {
> -	pinctrl-names = "default", "state_100mhz", "state_200mhz";
> -	pinctrl-0 = <&pinctrl_usdhc2>;
> -	pinctrl-1 = <&pinctrl_usdhc2_100mhz>;
> -	pinctrl-2 = <&pinctrl_usdhc2_200mhz>;
> -	bus-width = <8>;
> -	no-1-8-v;
> -	non-removable;
> -	keep-power-in-suspend;
> -	wakeup-source;
> -	status = "okay";
> -};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
> index 66c9deaea083..bd39138b67dd 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
> @@ -9,8 +9,9 @@
>  /dts-v1/;
>
>  #include "imx6ul-var-som.dtsi"
> +#include "imx6ul-imx6ull-var-emmc.dtsi"
>  #include "imx6ul-var-som-concerto-common.dtsi"
> -#include "imx6ul-var-som-wifi.dtsi"
> +#include "imx6ul-var-som-wifi-brcm.dtsi"
>  #include "imx6ul-var-som-enet2.dtsi"
>  #include "imx6ul-var-som-enet1.dtsi"
>  #include "imx6ul-imx6ull-var-wm8904.dtsi"
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
> index 4905abf5aa08..82920ebd812b 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
> @@ -10,6 +10,7 @@
>  /dts-v1/;
>
>  #include "imx6ul-var-som.dtsi"
> +#include "imx6ul-imx6ull-var-emmc.dtsi"
>  #include "imx6ul-var-som-concerto-common.dtsi"
>  #include "imx6ul-var-som-sd.dtsi"
>  #include "imx6ul-var-som-enet2.dtsi"
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi
> index 0e6d9b945eb4..bef0a60abfa9 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-sd.dtsi
> @@ -4,8 +4,18 @@
>   *
>   * Copyright 2019-2024 Variscite Ltd.
>   * Copyright 2026 Dimonoff
> + * Copyright (C) 2026 Variscite Ltd.
>   */
>
> +/ {
> +	reg_sd1_vmmc: regulator-sd1-vmmc {
> +		compatible = "regulator-fixed";
> +		regulator-name = "VSD_3V3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +	};
> +};
> +
>  &iomuxc {
>  	pinctrl_usdhc1_gpio: usdhc1-gpiogrp {
>  		fsl,pins = <
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
> similarity index 98%
> rename from arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
> rename to arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
> index 6d16ff7909da..36db8b87e806 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
> @@ -64,6 +64,7 @@ &usdhc1 {
>  	pinctrl-2 = <&pinctrl_usdhc1_200mhz>, <&pinctrl_32k_clk>;
>  	no-1-8-v;
>  	non-removable;
> +	keep-power-in-suspend;
>  	mmc-pwrseq = <&usdhc1_pwrseq>;
>  	vmmc-supply = <&reg_sd1_vmmc>;
>  	status = "okay";
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
> index 880b72833091..2a3c75ce8dfa 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
> @@ -9,8 +9,9 @@
>  /dts-v1/;
>
>  #include "imx6ull-var-som.dtsi"
> +#include "imx6ul-imx6ull-var-emmc.dtsi"
>  #include "imx6ul-var-som-concerto-common.dtsi"
> -#include "imx6ul-var-som-wifi.dtsi"
> +#include "imx6ul-var-som-wifi-brcm.dtsi"
>  #include "imx6ul-var-som-enet2.dtsi"
>  #include "imx6ul-var-som-enet1.dtsi"
>  #include "imx6ul-imx6ull-var-wm8904.dtsi"
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
> index c481839a98a5..3a527e7de682 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
> @@ -9,6 +9,7 @@
>  /dts-v1/;
>
>  #include "imx6ull-var-som.dtsi"
> +#include "imx6ul-imx6ull-var-emmc.dtsi"
>  #include "imx6ul-var-som-concerto-common.dtsi"
>  #include "imx6ul-var-som-sd.dtsi"
>  #include "imx6ul-var-som-enet2.dtsi"
> --
> 2.47.3
>
>
