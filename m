Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797010596;
	b=HhqZC73Zrqzu7YiCWoguHs5kqdpGKWX7tiis5mGFqct+O/k0ztklI6ZOAKZrU88aYeis
	 /J/SVBgFPLDgOhVukzJiLgt61wsDlNJkFcIoFErIiFzWBsYEN3gdIuRPBwLYDCSytVln8
	 eqCE8Q29B6zkTgXmO1uU/QJDFdpOyqz/eyuC7z8P71YWmt0sCnHfCs50ZMfTAQRfjsjEx
	 9Ti+tAdvUzYI/aqoOUHxNMj7TetR+vC2AEsN3kOIJR07fwDCUUxaezoANTFdgf0rL4UR+
	 s14xA8qwQvfFgDffHMdeg6sW0NE5ANZ/UldmDL3Zw1LNRknVUGTS99f0BbpBhKw7nnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010596;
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
	bh=pYdWKeWIHaWBM5nA6YSDsH+MZxBMKMmnmIoxh6nvyn0=;
	b=GV3r71BKHlRUNLanVfe4I5wdRkcpv86cm78VCRQWr3w5TiSblvmUYl1HhVcf2i+daUjZ
	 r2Q49r09uBCK9Y9w8thSIwZYO+xlAJpiMVTO9Yos2AGta809N1OAwRq4bu+kj0MLonLZc
	 yWa9YL+5hfWWxq2nJ9NzuAejsEf7o4QNwqWPbqOA8WQIfKcPnxlsFdZrjToZUMIuauPVd
	 1h/IhWA9rU6aHNIYRB9aH6siBfp/yXHEcMD2veGphqxr0Q+AIz8qbEZJzxTcrtTiBeF2T
	 Ndp4sT9LaijIA3iA/E2wbvRYvZEU0Gf7Gd0jNmS1cvqg9dKhkneivFdDouEX1QhPPyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KfaHA6a5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.29
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011029.outbound.protection.outlook.com [52.101.70.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B723606A32D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 17:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B723606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KfaHA6a5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EFN8GJGH/R9nrtIEKVjnYFNzwZXPtSEQKUz8lxLCi2jjmkW36gdpU1r6bNmrSECN4jnsAFKAwe2MV8RwO4EHMB9rjuPjBUUghskofNJ6hvEGUrSCP141OdWSiPjc7/A9XxEjnmqishxeub/TGn6ZWlUloLz/JhpxbQzhCPNN5/APz/aOo9/uJ8BOxDTnSgsrCWqSwsaI7kTNz5fap9OuLmeZ2tCCDkbK69inz+q2lIP+hjGKKkgGXqGJYqNJQBTNfZ4jQJq9o/RlBKUJfoXfIcXe0l7/nwGostsFLB4zBsjShU4qh4Y1IEi00oiXt7YCdesuqDGH7QUBz133LL707g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pYdWKeWIHaWBM5nA6YSDsH+MZxBMKMmnmIoxh6nvyn0=;
 b=HDlb778lEYJs6EeN6yFaquiSVTs8m+gYSlmXjCQjtvA+JClBg4upDsykknbVNvPNGNJTm4IIIVWsM4S6X0PFBLYGRhSBHjsEJLa1V8mWL+uPilzLJ4f2Hm42rTAHGZ3gybt68aUMm36e9fbvbXbKS2jNrQYPVoomMZmXvpev0Ok1QRouXHIME9yR6bL/WWuKj//3vFGBa2DHbsre8IM/2gVbRnVNdkBh0J+7ME9P1cETbKHIW4FzPYMG1edS9txjOLOJnPvxczye2KHgrX0Xj9WAJCmJbd++W2n2wfCpt9EANvY0O6Cuk1ZllvMs5uV0Ku/O88LhAeVOE51N/ok7Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pYdWKeWIHaWBM5nA6YSDsH+MZxBMKMmnmIoxh6nvyn0=;
 b=KfaHA6a5C+L6mYCJCKzxQ6gE3dCu6bOtApffZiu1keK0pHdBhky0fDjaH5Op2lEpMp7ORIh+1oG7oIOHKzeVY8/S72eRLBZT5zXP7MYvJBISmUIvl6HxdxKzxeRMAZSQRqegigyAIixC4xd18BCoM5Xoje8JX34rIusmDPVZLL3pIEzvUFFNqNZRWzxQGpgTPzqtM3Z7p/JRqKpzmGHJ9oRnqVIa3HXHNB4U6Fl2H/XBPVUf4ltSajhLufMXMBqY0IuqIeVvloWSJDYvI0VdxMD30TCqnbcia7/dEe1FRg86eQ/3bR996HQe1rVEPxHquuYPw83bdNNh1UzqHizz2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB10007.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:36:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:36:31 +0000
Date: Fri, 11 Dec 2026 11:36:24 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY
 addresses
Message-ID: <axw0mJn6rK93onna@SMW015318>
References: <20261211155536.916824-1-festevam@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211155536.916824-1-festevam@gmail.com>
X-ClientProxiedBy: CPH2EPF0000012C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::606) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB10007:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1ef53e7e-e324-4361-a804-62719f2f3315
request-id: fc8bc842-c928-4804-c1a3-08df57ad4b32
X-MS-Office365-Filtering-Correlation-Id: fc8bc842-c928-4804-c1a3-08df57ad4b32
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|22082099003|18002099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|10067099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	hIt2WCB+KwL2ilqO1FcLs7M+A9jOGRuoih1ojlKo32LSWmtaOzS86dxj3P+A/nMiA3FsadDRNF9pK1rB/sWZ5x6bq1LTl/WK7BTntkWX+Fe9KOG01ond/Cr5svudL2xBxcKPVvgfsyDa5vF4Y3+MhfmAW//M3aK0KuffDosAh92cySD60cHLroBCzr5528/SEjb+BBullfJLpxTHjE9BTOOdPV6GOmU+ZWVGPVYrxv9tajk7/z+sCLsUV9ZGqKFjPlpyhpcne6FqWKBi6byLXA+OryNz4rx9ZrqkbflzNAejjWAN9Qql5Gn7Tk0uPjfkJcew4tEXvB3Bc7K9TCWcxa0rANHeWhzl028MQJdB+tjFqRaZoat3VvRLWHUv1vGOiCnBj7wY58jYJvsERRaJ3frCY/krcnI8NyvzYzpCmMaNLnlcqZXMugWVnDCxki6CFBVXhrYD86HryLCADZdbKWgPdJderkcda5KmfMEtmuvixsBzY7ZDwAfYncOEsn5odsBfp1i2nXxeX6CdtvzEVPyi0p2sPpA1/Cf03ssLHFgUWHISnpDXDy4BJ0G2DpMI3O4KqkQ0fNE1LJdiWA/rntYWOAwXCEJb5b1EUWuBDoN9DKQ7MUOaGBvE1M7l/dR/
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(22082099003)(18002099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(10067099003)(11063799006)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dboWp1CkTnBtow8P4G8KPkF+EO8pmkIOSY299cF8I3sS7gmuMAnD843ruVP/?=
 =?us-ascii?Q?LdXIWDmeeqs7yI3uqWHBEXkLYRv387YDWgK/3ttP6iUgCng/bLSjHYqqDm6A?=
 =?us-ascii?Q?b6bFFHXU/vlixvtzTJFoVIC7Apme0hAUADizlyPdjrfQnIZdE6SWEI+V3udr?=
 =?us-ascii?Q?WzMNnmm/7edGKA+n7NXfihkc7erzYBmZLZtN2adyoK8XMKKXBv0Rds117MGl?=
 =?us-ascii?Q?X7fNdE2l/raKderFbovnSNGECutf8RP1LQKYmkKhxWtl5ivHSW5cYRsemgbL?=
 =?us-ascii?Q?WnGhWVme5/0ll7Sv2HjxbIsyH65Jw1lVZt2+lsWnI3SQjPVsyuPFxAjWy8F7?=
 =?us-ascii?Q?WNnXbgh9a/B5A6UWAc8BtJiYQAiioSnkCeDyRjlesnGZaQoMgX/uR5cXfL6G?=
 =?us-ascii?Q?h8pCy2qG2FSGYcTg7vuXq4CNAVM6HJFNCxHamYROxkq9HpH0J4ycWKscRHuV?=
 =?us-ascii?Q?Avr4BhzN4FtcxlkBcwueEzQ5L26hs+IB2zVkiR7OyXUrmrthjlmiM1tlwt/d?=
 =?us-ascii?Q?JLHHTxs3kzhnbKz38q4WxyBFlL/PcD2HN+cEtJLDM6gk3uLybS4d5+xVDoi3?=
 =?us-ascii?Q?SEEpLQrtj/9c5/hh3LXzWBV9jkYT/uAKoC8nsUhq3dIRvzIKiQONLv0O+6iB?=
 =?us-ascii?Q?KFxF7AvYc05Eow/rj0CEHibzd8WpK0XbxLwW8vH8fEvUxaBUcbC3TDEnZaUY?=
 =?us-ascii?Q?5RAmezroKIuigiEc97cD51FNdTQZSBEfTnoQHyxvheL0vRG+fiP+l6dMkbsZ?=
 =?us-ascii?Q?+Sv1RhTaP77mPN6sGblD5wCp4XBh5lard84GZK0Lz60CFHjz/weDzaxviCEA?=
 =?us-ascii?Q?jT4raECWO6FMyxHpZkv1YV3bzpmEuMjGPCqjEhJ/zTN9z/IjZshjkTpaok+o?=
 =?us-ascii?Q?4nQj+ZaZpL5VH1sEp9jgPeVz/+RxIqixnc23Je3op0RANAvmcqC6cT+2x5Kx?=
 =?us-ascii?Q?s+IJTV6WmiA0exQKPjG02iT7lWaFpck2QYv+4VbJBrNUsSdwoV5Jwv56ID9H?=
 =?us-ascii?Q?cAVPnrEPnjjYQ/hUReJAn6swlhNssYp5q7I5MKncHWNEMBZ2K/ArKqd+S60s?=
 =?us-ascii?Q?WErNLJEpimnZSyFtESg9aoOxaTTMK/4G0fFuJtmJ4PbpxmWrIail/+bQuF+n?=
 =?us-ascii?Q?s1fojlXTlNjiaiaOKsgLIb0e87Fe0tZvDZ9FU31k4mQXVBvKYJcynDkoMRtP?=
 =?us-ascii?Q?k4bCq3vIbqLteOT/MCzaGIF9vv0YFtz+lSc40yOuKe2+PtscujiNxiCBL4Sz?=
 =?us-ascii?Q?Z+2yXG1NPIPzXs/UX6duz5c0sSXASKZPrw2B+nM/bh6PEL83At+bAcu7btya?=
 =?us-ascii?Q?3bxLeOvSKXUNUipss/A9RsBp3W9j4QXz3lg1j0pEFr020nmygj93x/ZYJ3xS?=
 =?us-ascii?Q?PHfpBV4BrA+aSIBO0ZoSbwuhXfI1rDL7IGD9TgPukCg+WO33CNqzB5Jicd7K?=
 =?us-ascii?Q?EH9N++xaYyqlhW22yAJOWrI0JCW0pt0erFq3c74W1ROVHeVnRtu55P3wkg73?=
 =?us-ascii?Q?uiNMGF6ou8n55Z3WExImbB25ZbLwqqDRBHTNcTYULGEixBIWaZgQIPmkpWhY?=
 =?us-ascii?Q?NH7EaILiK9Nup4Te8nxcoZl8WHV1IpMiUp07Cp8X82nbAR7HnpHD34o9UD8V?=
 =?us-ascii?Q?RnrrXQgvX71rlyQeUKyeQXJqWN6dLFHN12cxK6FaiV+EuXa+xLUaoomJTA6e?=
 =?us-ascii?Q?vIiVRUDI4TtkEUDP4ExEBvHIMi1Qj/oPmoVffzbNHgOrPIMgN+lEoQLkfJLH?=
 =?us-ascii?Q?HHvD0ciQf9Qtu5gLv91gdgBKXJXEBoPeCpM3vxpUrKuVCzKHkD+S?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc8bc842-c928-4804-c1a3-08df57ad4b32
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:36:31.4707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OAQmrtcScTo5vCMXzUKXgU0tUEyRIS4Bwwv4aA3BtdsB7DaQEjSSRTv9X9R5ULdUlw/ctQqW56KXpaGQlNEWj54ISp83MyElOn4vILO+LwBOxxDhbNqbwqhlfR6Qneh5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB10007

On Fri, Dec 11, 2026 at 12:55:35PM -0300, Fabio Estevam wrote:
> The Nitrogen6 Lite, Nitrogen6X and SABRE Lite describe an MDIO PHY
> without a unit address or reg property, which causes dt-schema
> warnings:
>
> mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
> ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property
>
> The PHY samples its address straps at reset, and the jack LED wiring
> can affect the address. The mainline U-Boot v2026.10 nitrogen6x board
> code has a probe mask for addresses 4 through 7:
>
> https://github.com/u-boot/u-boot/blob/v2026.10/board/boundary/nitrogen6x/nitrogen6x.c#L287-L294
>
> Describe the candidate addresses in a shared include and retain the
> RGMII skew settings at each address. Omit phy-handle so FEC can attach
> to the PHY found on the bus.
>
> Signed-off-by: Fabio Estevam <festevam@gmail.com>
> ---
...
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> index cebfd622df68..409fc889fbcd 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> @@ -4,6 +4,7 @@
>   */
>  #include <dt-bindings/gpio/gpio.h>
>  #include <dt-bindings/input/input.h>
> +#include "imx6qdl-boundary-fec.dtsi"
>
>  / {
>  	chosen {
> @@ -181,34 +182,12 @@ &fec {
>  	pinctrl-names = "default";
>  	pinctrl-0 = <&pinctrl_enet>;
>  	phy-mode = "rgmii";
> -	phy-handle = <&ethphy>;

Needn't phy-handle now? If true, use sperate patch remove phy-handle

Frank
