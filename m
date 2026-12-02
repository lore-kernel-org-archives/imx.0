Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205375;
	b=gg2FCeAO/f4zD+ndV6LBB7/0gkYIcP0x3mINJnBUoR8ax19/SdzaRgx3MCOROT3oQT8+
	 R9ee/D94yMPjjGfhWnUMblVfKKnkJD/degZyvJnTYtI7ns3xdLf1pyt1XO+Widij7ocbv
	 jC/r8tfOFOOnrNNASL/uXzfkjtSOxOa5v3R5Ktab4xBuFIKL3A9CApEIrkhU20CuA19iP
	 djbzPbR6sUM9c4m0FLTVV2N6ifaenuxC/AxmY9/7hVAUp9Ir3B5wDYwEMjFuHAD1L6K8V
	 QwgTnxBrTGJtKYXOYaJqi3mW0c9cX3DWVufkg1ozPT4v9ad5JfAWkXGJX4fH0hthYuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205375;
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
	bh=wODIoyJj9T4WdBzwSg72i61tRXB5GGIL7kW77TOxzfk=;
	b=Gk+9pM84PS7O/3RAID7kgSUYbPhj2yiBIX79uvNAFVt6+oir81qS+gdhbUbc/MZ6tOOE
	 O1mF6BdGsAgEl5Bpg7P0ABtjtoRol5qcwzAgXSy3xVY2TxkGWDrb79B23r+YLuKFFaaYV
	 mBAve5Y0wvn+rfU2JBE0SmjRIZaSS8J+LNfWvCpM7xp+gpKnDKqwIKFFH2zIeRQbg5BD+
	 bfhqzCRJkckyTQhf/LRdkIBc39WxOwteSseoFfHWTATzQvngvgNr2VbkyNpfOr4Hl4SjU
	 iZ8Bz92GM0CwEWyLgQMhGW/0h1ltN66cggPxhfcZof9lt2XjVwNV0BQEZuzW5LVQP9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=W3i891tg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.31
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011031.outbound.protection.outlook.com [52.101.70.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F57606A329
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 09:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F57606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=W3i891tg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aXUzOYiHgq3Cd1Jz2F7ttlkQASnK2M7CHjNrL0ks/F3vnj6S0u+BoePYI8nP8gynohLgS2LWELPJHh6W8an1nWf/soGG5Wc66Oua3C1FKJ6R1+IkDIeJPh18zQoVodxf35CmtJQ5mr1yr40srPE8V1Ig/+qQuFivOt4IxXZBn7l9ICpTCkKyxzdNhUBUX0O1zVr0M+mDDxG+CSNiTGBcJ7Qkwc2MhVicy+lcXPysLt0YwyCADSw8UBbr7u5AlLqTu8kH3Hj5GvUD/iUbSUSWdBCXwA+wertUQaDeIyiy2aF1bv3QF6ucrn9VOZWpnYV8diiogNXodXpSfiNCQThBKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wODIoyJj9T4WdBzwSg72i61tRXB5GGIL7kW77TOxzfk=;
 b=ora9XXDodkwoy7ZP7zMlIMMxMtLScuMep94RrQqK6Bh1ehaUwGCZdAnd1lkhHghJiXQxXucgEtfcHRMDygNwkN7I+35xJQb6t5TeK1/I4KcE44gsT+RO5r3Kuh1Utf51D3N3sG9gCwQyarrVnxRZCicIdj0Tf6G4Zu+hshe2akgG6dZYOTYzY0Qo1VgRN2DoajQkhH/sfJafbeLakDadSYauUYmlDvSNtDzQG2j/yXpH+ZGu80WVMljC6S4vPejJOuaIQYgGAxqCZkXHPhlsc5rnLkAnlqKyWmOQDXVZotIJnivw+3F5nu+Q10e0XoVy/kX+rhMFHm+fioWl2/xs1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wODIoyJj9T4WdBzwSg72i61tRXB5GGIL7kW77TOxzfk=;
 b=W3i891tgvcwCqeeVCAlphUhYv3ZZN4sTgMqna9G3jat2kICmt1/RkE74dYSdr/SEAtbBQhxQgEGduABi32Pra4F9J0EY9v8sS8cuxmrEj/3ucgSLpMqt7Us9niag6gL4uVlA6FrdXjoGjGJO3BfqTE3DN5fUvB0TaDxShGEYIeh/QiMS41EPERNm1Aq/cRvrk7EAKj7j4pdPXVfAG3VKBDfufTtLU8fQjRg8nhi3s/xbcAxQSEeDyIqk+Yv+7kIQuYI3JRU2HiCr3oDeqMZYArP0/PT/lbiLYL4S8VDtRaS4tMelACDVDGET9sb6VtKLC85x5Rb0fgUafkL8s7sQ5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by DBBPR04MB7867.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 09:56:11 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 09:56:11 +0000
Date: Wed, 2 Dec 2026 17:52:58 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank.li@nxp.com, will@kernel.org, mark.rutland@arm.com, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH] perf: imx9_perf: correct event IDs for counters 9 and 10
Message-ID: <47xpmucxn742dinmpn57nopr6ms65qqykleehh3sv4gplexajw@evfmv6ecp5uz>
References: <20261201060723.1610435-1-xu.yang_2@oss.nxp.com>
 <aw75zlHfkrw75uW1@SMW015318>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw75zlHfkrw75uW1@SMW015318>
X-ClientProxiedBy: SI2PR06CA0005.apcprd06.prod.outlook.com
 (2603:1096:4:186::12) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|DBBPR04MB7867:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1e2ce9de-89bc-42cf-b5ec-a2d57650d226
request-id: 73912bbe-0100-4e81-7e0c-08df505a7e9b
X-MS-Office365-Filtering-Correlation-Id: 73912bbe-0100-4e81-7e0c-08df505a7e9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|19092799006|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261026140227099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	8QGwlO8WaPI8dLz7eORl3wYISdOqSx5chxtyYrD1iARkocQwlCqzPVgkqu0jqjSDtdOyY/87sHH6So5zrWq8W7uyOp/ZqqzBkyBoY646sC+dyrD8AmdzlE6vkKNJuPRrUylBZ9Q387AUDqg8cW/vfmYEKGTJkmCst+42q0O+T8QsPOuUeaNRVisZC8+xZC5gAgYvfcAjsP9isOtz+v1a1FxJo21lcN+5q+B5th8V+8zg6vRxLDg9W6BJeth1eBw2LQV4F67IHUQnB3q7dbokxTw5GrspSR6s9Tpd8HW+j5fZSlBgTxlPIBOq0HTzgOr+3u7ZQ9mtL74HlnkL4oN+mr2ofFWRH3tGhIjEknOQYMa94h1VrclAdCaLm7ZMC2p/eNwFN4l+gtN1PCWmrupCTFCAtGH5nSj4Wu6WckHG6zyTem9qes0GaeA+mYOxwUM/d9YjNhKMHxdckvk/rlRnAwhCPafm/ELahtQ6ZgGCQoViKgP8ayxUcEPE1l5Yupmf/I+Rs51kpPMdXQSR8CDVRadZBWUJLP2Oc/JK9/mUcHja7StZFbPCcwuKGvuQEPTaucgxD+qBPuxUgs7gzt4qCYGlDige8aEc896Td0Ih52bsbicmx6peI0r44D6rvO/qJITjqaSj+IsSzqBEruSzX8BE8fylzUd1RYYBa9uikMc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(19092799006)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026140227099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kP6Lyl56N00ayMx0dU+Bkdms2eq/ok1vZDIv6J4piNjPFQipA2aHixLHJ9d8?=
 =?us-ascii?Q?NYceCVJyEX9cellKAHIzhsf5VWvDUYBwQKY7QMu6OWHeUYkv6uMMraZyR/89?=
 =?us-ascii?Q?Z4QIhK4nDTa87/qNd8Ix8aUSJiP9+Can1RlqnsqrWQtpVKLBe6YVJUi1TKC7?=
 =?us-ascii?Q?v/2kH5xt/S5q71639zE2M/+YsvLEHXkwzew66VCkmcVeiodflOzQmK1IpBHo?=
 =?us-ascii?Q?uVAQ0+gSOm0IoNg/Gq8MMzWd0NVmJ6JC96bxpLIutVHgj63sX8Tirt8kFBgB?=
 =?us-ascii?Q?HZVNDY0rjPi15wcah2eaTngQatM/Wz7KraHJfZG7UKxoITgo+QGWG34Tj08k?=
 =?us-ascii?Q?2qrneoy/RZCAj1vLDBN0+03Nsbb7FxzRh2lS2Gpp4pYxMQULgb1E1Uhu/dJw?=
 =?us-ascii?Q?f5A1qnskk0m/jK021QujviYnr8aDibqlONRtDgKqQOYV+DdHh9X9wTBoFtWD?=
 =?us-ascii?Q?AdT8pZFEsgkIOQO1SKRE87Q9TnQj6TR3/LUQa4T2/LzGBRpWWmPKdPVMGhXC?=
 =?us-ascii?Q?a6H6SO6MeCe8jRbrDN7+KXWOB3NiMHcj/2Vjtn0GsYICsMfktuomH/hf396p?=
 =?us-ascii?Q?aPoy62eGZ/hJ6MU8PCORBYGJsecCrZpC/MmxwyU/JiigmELf9UQ1j75pNX/r?=
 =?us-ascii?Q?aUfBuYjjcvCPmr1y/TQK3uKz1yvO55T9WMYpuI1pa9lAbXb1LWMSIodTOpI1?=
 =?us-ascii?Q?wqNFj4ASsi6DPzrQLgc3jhxBZVa9SSB1+Mmt0610RHUwgIUYVkHRbdh+lvjz?=
 =?us-ascii?Q?jYKdWPoUzQptcKkey0TJvzFVDCog4SHXOwYa0XCa0L5VJl6b5/NWQ6uPygU9?=
 =?us-ascii?Q?iZB276cISiZTPK+cGChDF1GvFbnpuykbV1BNcnScudNMC6AXXqjgkm1Oe2bl?=
 =?us-ascii?Q?lBU3/eZG2pZmiZldve80EnPYsf0vU6qFQ6WpWo3B04R4loL+Srsr31J3hfML?=
 =?us-ascii?Q?DqLZrBT1NOMcKk+lzOy3LFTvE7O3KThP5aElnny0WwK76iiMFnT3rvaaV74z?=
 =?us-ascii?Q?rn2wNDthZz7F6+jLVhdYAUUFiZfhrN469zpZvnR4Mo6qjb2UXk0tZOdg9agT?=
 =?us-ascii?Q?Wu0WtqJ9jZ6PINrM4STTXhzBio1o8xYnK9o/DloFmhUesjg/VydcdK1CBS15?=
 =?us-ascii?Q?rq7JxIRK4ML+hHIY44MWMYAm2vh+2rNyZCpEmw+mUHPwYCkkgPyxs1VLfdaa?=
 =?us-ascii?Q?Y1eozhvFlu6LPrAtPAmbl84jd/rk/ADbEhCR9HgUjqcaRMXiv5KhwSUB6JCj?=
 =?us-ascii?Q?mJcQVxNkCGaCYq0w/236eiKtgKh4lfunliELZbiNPdLhMTHDfnAZARHhXZbx?=
 =?us-ascii?Q?02/XLfwTizhji33Qm2x7fHY+pgjP60G/W48uJO9dsCXbIvM1sBsZ0Qs8q+Ze?=
 =?us-ascii?Q?UtTomYC+Lb67ISrvzgsD6BlTU48oNBeSZOxTaagZWy8DZaNI9SeIcPrAVUNe?=
 =?us-ascii?Q?U+uJWsACN2cQPVzTqaWomzNEusMmwtTuLuJFb6dLIfyepFOYS8zD9PfkVafg?=
 =?us-ascii?Q?mWyINqUB+uPEPxgKlxrzr8sp0wszl/lnPJrbOrqed/f8ew72+IhkCkHwCUnR?=
 =?us-ascii?Q?uutCy4jWF5f5eTRx3f3wUnDJsVQULyAbc+mqHHist4fxgmsGzpDT63+GnHZZ?=
 =?us-ascii?Q?UvdcIxjuilcqPo3XePYCwG8yUHOOl1MghtMh2dToGj5BfKW2GJsY6acaatpD?=
 =?us-ascii?Q?WRJqDFLw8XWpXO0nvJXE4n4xCSX4H+hw4vn40NhAAVOV2GNFAFUtsqKYAw6E?=
 =?us-ascii?Q?u84OXTK5QrsKVHzDzE2FqicetxI545Fh8ABTDTL/x7Gt3ORccDKC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73912bbe-0100-4e81-7e0c-08df505a7e9b
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:56:11.3940
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OOa+W6e7BZAKDQyNda0jMM6ldr4K3d7vTNimUjwpSp13uCXuA0sqB6bq+cmIcZYinkdvzHOmvCYBvbC4cFpH7jtoshxJH7mshmJcGFz9SUDCpiANZgdnos8K2J37JWt+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7867

On Tue, Dec 01, 2026 at 10:46:06AM -0600, Frank Li wrote:
> On Tue, Dec 01, 2026 at 02:07:23PM +0800, Xu Yang wrote:
> > From: Xu Yang <xu.yang_2@nxp.com>
> >
> > The event IDs of several events for counters 9 and 10 were derived from
> > an earlier RM revision that contained incorrect values.
> >
> > Update the driver to use the corrected event IDs from the latest RM.
> 
> Please provide version number for latest RM.

OK. Will add it in v2.

Thanks,
Xu Yang
