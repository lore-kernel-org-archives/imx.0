Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.130.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797539091;
	b=W4A4KbfhXzIdfCzAs9rBaQoh7a84t9+lOak5mdWjvCHwRSEZn/mqnZLzY1qNLQg0gud1
	 CDMWBgdw5S44KzMsYRVWIcdN3/820raUoz9cPuPHX0UTTTM3NImjvMQZ81ozwsZzxPaZb
	 wt2Vox3OPRs2FA8dghT1D3ORSf9ALWTD3/YawuyfvT1ADfSrrRivNJeyW0Wz/Pe4TGuV8
	 jlmNFIGBo5M5LIdaN2Fzjp4x4g0s/DQwVdct64gAAQgw07SqsQM/z4AWZ6yh/m0v2ONd5
	 nLCloYh5a4KPQ+QcrOb8lbD9r4oVq3chxORO6HTkWIFRFfguu3XSX7JW9pIsYj7LD3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539091;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=TzLQKEDX7iXEj4z910LbjuWAJF7tGfoxWus/VmMi+9Q=;
	b=G4PRbJEr1QXxhA23FIneU+q7Y1Th530uOCmT575ar+wTFMmi7KxLUvKGVk3X5phNg5y9
	 G2hJ0sO7DjnGW8/4nwQUT8F9QFgPHXq8d8BmPRluEzmNzGhHWDsK2P0HJtfNZ9DjzLP6i
	 C5ht1/4Uog8zejLdhSRaaE/vgZv8L9hKUCWKs90SBIgs+25BVZCuFpMYD/aXqMEQnsHV7
	 3hhWc+S909ozwutSo2x+QdaP1+qUe9n4tFp4zCbDokeaJAvRsibc/BPMBceGhZT2W/46P
	 3ffuSQnw5NujsamGeNJtN6cTx/k72RlJ5OxV+hXPEli0gfkw80ZdAVooeB3Rf4c1t0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Rpj2NCBI;
	arc=fail smtp.remote-ip=40.107.130.2
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011002.outbound.protection.outlook.com [40.107.130.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE75E606A323;
	Thu, 17 Dec 2026 20:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE75E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Rpj2NCBI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H8uiufUmCTVZUjryi9l8VfM4jLYv1TaLRHPFCUXBgj9OjKHU7a9hKOS+ABMziYdA6jCkY+H/+W2xDNCJVgBBXxh9ExEgx3o/bLkPr7W54JhMVWQIb1fRrz+RUUfsZz02I5JddTyr9ExLxQP1fCPVxzptnqIoQWye/U+P1CXBXYUdt5qUH9O791Iq5ZgoWDTbBP7q7PZMIR55PmXoamjdw+TJf7gMpahZ2RKWsr8ntzCs0k9dUPjfAlK3INcwYVtWPxjmAlm557v5SYS8cxDN8E7XuIqMANHrXcuHJ+kLAQbDXOb4aA3tuS+jVhDRhfqEDEXCf2IphT36nS+mlUiO4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZHsXyil/d7F2KmuGShH6wXUJJDGZDcc0oEfLxqayq+U=;
 b=r0HMo3cj0Gag6NNVxr2E8RvZYU1SW/m85hg38qyEFmMQ+eGh1xH5ApOfzOxov8HZhaImX5l4+BII/E/CQHaWmpqyrfiZjoSiZDmsAPNbYuyCwzYLvAxqEzVn6jB13havDQgfonbAVele8ogDMw1zDCNLwbeYNsA5GT1KWy5D5CLXsPSndaXciCZi3U1EST2YoHqxkpB+jhBuf8eMEubQTmd8VXuwf8i1dnoZ6bldax5+V9o/2U2+JzdDPuTZpJiDKFZSAy+f6ImEqmzueNrxq7PsiFHjVyWH+cL61sN5H1dlQK81J9ROAj5PlP4uqaCOkumTnHrcNpaaaSG8oyUafg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZHsXyil/d7F2KmuGShH6wXUJJDGZDcc0oEfLxqayq+U=;
 b=Rpj2NCBIWn8CYnPWcB72WpC4u0o8z0Wo9qR1PKEhMkxBQEjN/Iu1PGO4j/GxSSXhf18subxkyad4iyyQn5OvLh2zws7tzD1OrB+yOaQMwP/cAuU0wqwsjSFEVqhQMMhLTsK2L2nZ3fWwiWXcuQePPZXvYYNAorKQP0tp3hCistZBGruoZRdwAlVEN8EpEKPzvn47YoHKXmZB0Lb0pjcRM5tfBYY/rPuvZR7cYYb4+soWhOUCtp+mKnYMcVqAqNdC1qpD23fqsN9fChja/vs3vbgkfnULZxNLKGHeHjqXkOFGAzBW2b3fk6socaDJTURNoguRmGsWu7MRxW+QZqw72g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA2PR04MB10374.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 20:24:45 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 20:24:45 +0000
Date: Thu, 17 Dec 2026 14:24:39 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Ilko Iliev <iliev@ronetix.at>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
	Frank.Li@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Message-ID: <ayRFB2_ghObhxske@SMW015318>
References: <20261217170004.835405-1-iliev@ronetix.at>
 <20261217170004.835405-3-iliev@ronetix.at>
 <sashiko-outbox-275739@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-275739@kernel.org>
X-ClientProxiedBy: PH8PR20CA0023.namprd20.prod.outlook.com
 (2603:10b6:510:23c::29) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA2PR04MB10374:EE_
X-MS-PublicTrafficType: Email
client-request-id: 454a1a3a-d489-404a-952c-fe92ff758257
request-id: fcd6bd13-ddab-4229-a6bb-08df5c7bca3d
X-MS-Office365-Filtering-Correlation-Id: fcd6bd13-ddab-4229-a6bb-08df5c7bca3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|376014|18002099003|22082099003|261022105027099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261022115727099003|261026121527099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	UV1k0kikgQGV67PFw2B6DFSUQel0Mg6R7onG6jbjfobuuuYwZgacB5krm3xLnlbQAS4hrkNkgm0oR5DGIOZjcPs641aZLsIb7qY9ClTDttLK+McnGaCBbLsGEI58WSRcmXZZpzGT+LcIlimlMCH+cdhH8hcCwWbt+0ZfRfEUSqxYn9+O/ZrZMQG4QgA5PTNPky31mkMY/jbOirTKIutgHYW5OJZ8s6GNh22yWluY9ERBtk4bBmxeQxd2l5tfoFGbiClcgI3k0m8ZU+P4idZQtQgeYxB+w9r7pU89sQkkZTdojzaaepm6cvXi9HI4k90ASJ+o6rKuY8WKimXAAYN0vr4j5ENwuRgekZC80Ys2/c+ObWGKkeVr3ESU9Jih40nEeYyeC5/4HTCzmvxpCeiT629TExszwoUIpM0i7QlfVmJ7l8oAf0WMwlQMOS7+Z/Ij9+lkpYgparTjPW2bInUb0n1DIKoEEbBKGRB62dnCJIpj91zGSto2+ejyQyR55QettAu4d/4Y+F6gU1v+kjqfa8jTn5mq+UqzxdXYUL6MxZkMhi5w/Fj9xJJ0yn6Bc9cy3Zt2kDqCeR2MYW7z6nrMckdHfU0/oFDMwmC7C0nLFrQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(261022105027099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022115727099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?/O9O/aLaOhNRgs32i+Z+y8qaocpTHU0hSdtoECIUE8XU2+GTiwFcke2OTU?=
 =?iso-8859-1?Q?5qf16wU+OyiyVJ8Q7IAwucJJBLpQl/HJwxnLwm5vu34uhOBdEKcaC1jsbb?=
 =?iso-8859-1?Q?YoNs180ALxsVIxnUseTFnjeWtoEm8ICGNL1TzbV/ZVcbtlN8qSpkx1nyIN?=
 =?iso-8859-1?Q?DGs0y6qDP6jGC5LWw5FPrMkT7o/Nd9sSdC0dC0j5A0oTOjSMLTUDojwdQu?=
 =?iso-8859-1?Q?N0a8wM0XI7UWlH1JpORvlcripO1XPehJOU2UJvSnC32773vNUoVvqh/7BU?=
 =?iso-8859-1?Q?rvBJWuqeQKrpL6ehdFO7nLIHau29Ik2TaOkexSgl5NCBAFqLhjYUNp+fIZ?=
 =?iso-8859-1?Q?nNbxO8CfgWYGZpUZh6dbmCy1Lcv9dv/UMTsJb6UXjO/iMXDzQZK54TljJX?=
 =?iso-8859-1?Q?AYBWoxne/FmfCUTFS6BmGlIrneGaOK7cFDds05QBO6/aYM+flJZTkoqZ2U?=
 =?iso-8859-1?Q?PU5FPp4nOt+bUGfC8eiKPFtyljaTfRAMIN3MopybarjPYFZUj9d5+QNDwW?=
 =?iso-8859-1?Q?SjY/axB5mDnOTPQbdUgnVY5P0VdiEfpLVKpEOuDURMau4GJEdNFTG018fw?=
 =?iso-8859-1?Q?wLoZ0VpLWK2pSg/F3HU6BB55Dxyzel1LXzUKHeN7qHbHxOT/z4DEMSF2Y7?=
 =?iso-8859-1?Q?4TzlFnKb1FLXnWw5Ubg8o3uJiFugu0NIGriCkCIoY2+trBj2Bt/xU7BObK?=
 =?iso-8859-1?Q?yq79cFHTPY85giRJ7lTprnQ/K5Vq3pIDlZYPZJrwyd/1Jdtqa8uiAc2woH?=
 =?iso-8859-1?Q?FiJFarJPtEtsavll++seR1RLjsDB8ZqGTpW0OX5Bt6Pd3EFWyGkjy4KKhB?=
 =?iso-8859-1?Q?oQ6MiDSCqkRmlo5MRVC9sF1oX6uV0NNHFUbIIFy9050jOdU3konwG3j8Ua?=
 =?iso-8859-1?Q?ZYCLKPvBRmZw5nnxPGTE9DLfq5pJ+mUDG/YaamDa3NHnpGCm+ofYQ0t1bL?=
 =?iso-8859-1?Q?8BoeO+z52qeXBnz4loiUVjGp1dbp7YvOQuaPOGLfo91H0VAzDu5i1I5Wfp?=
 =?iso-8859-1?Q?s19hQZdmUlk5AtInfJ9VfsLa+vHNcMBiJpho0lbHWXdSgGJq13+B0+LZo0?=
 =?iso-8859-1?Q?V+W3+FC/0gFD4a/vHJUi63msSFf5jRtE4dZUfuX8SZazLeM5Td5WDToiet?=
 =?iso-8859-1?Q?SnBvpdg0yHKN8d9V3Q0cw+cvQKkbtFRo/0EEhmpKnmvc9X2ZxXk2nYHoeF?=
 =?iso-8859-1?Q?Oce77DSD8ZCF6h/PYRQMGUFPa7PkhYmUkBbIN4FW463leZ4NtZJS0yAUcS?=
 =?iso-8859-1?Q?/lMKatv8RhLIHyOoF8KzWl90EKEDd4kQeKsUrTYJdrMAKv5KAcRkN9PRPE?=
 =?iso-8859-1?Q?KuMvf8Dz3iwwRh/QG4b6oehKPFfixjo55xo/9ko+P6xh55QywZjWIinbkz?=
 =?iso-8859-1?Q?u/isABNPp/+GtwXqdfzZ7UmhXdmTFqvbx8IS4jfVORZsVl0oTBUJV4PzvA?=
 =?iso-8859-1?Q?2meR/E9DURi3LB25y6LC9h0Vug7RPkpTVW5YmgOwvqBNbEXBOo2XxNsjtx?=
 =?iso-8859-1?Q?2CvRl77QkMFILBzkYuIgCC+hoVqRMfG3VLwsxmJ/dzjx1fhTRPL5dm3+qe?=
 =?iso-8859-1?Q?n87FgjanuczovgF3N28yNfUJsuZ24UagZ9Ri5nPmZpMUGp6s6UgOs2KnXT?=
 =?iso-8859-1?Q?FHBo8glb/BoAJlcU28NTypexMf4iGdUXvm8vCckUJ5Dn2yMb0NN0MqZ3dc?=
 =?iso-8859-1?Q?lKIaahBN2n/Pqk02OEY/jbh3toVcG9j5rzf8EqOiuX1C4o0bBWz/ko/1Id?=
 =?iso-8859-1?Q?733nknYrpTSn2peCnPpgg3IJfqdJvEANgnwZVT/nL7jTU5rafXahZgjZAY?=
 =?iso-8859-1?Q?HF+I6i3YJ/W33OsWTdDs86e5r/6tIvB2hdwqmYvpx915yuQ9DPPd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fcd6bd13-ddab-4229-a6bb-08df5c7bca3d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:24:45.5700
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: earQjs7p00rKgeufnVdnb5Ti4961+NXXYIg9bP7NoxoZdQx50Gv648Rat6kN/Kdhd4bamcKGeh7M1NhGoTQjPoec/ZkL6Q/CdHDDTMRWDMyYn06rZMdC1p2Z6YrtyTyT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10374

On Thu, Dec 17, 2026 at 05:11:36PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: imx93-rnx-smarc: shared PHY reset GPIO on eqos
>   breaks fec ethphy2
> - [Medium] arm64: dts: imx93-rnx-smarc: wrong edge IRQ trigger type on
>   pca9451a pmic@25
> --
>
> commit c733ed923f24f7c5b0a70989b6c8cbe6ba9f3581
> Author: Ilko Iliev <iliev@ronetix.at>
>
> arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
>
> This commit adds the device tree for the Ronetix RNX-iMX93-SMARC SoM and
> RNX-SMARC-CARRIER board, enabling the debug UART, eMMC, SD card, dual
> Ethernet, USB, heartbeat LED, and carrier RTC.
>
> > diff --git a/arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi b/arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi
> > new file mode 100644
> > index 0000000000000..91f561ef55850
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi
> > @@ -0,0 +1,322 @@
>
> [ ... ]
>
> > +&eqos {
> > +	pinctrl-names = "default";
> > +	pinctrl-0 = <&pinctrl_eqos>, <&pinctrl_eth_rst>;
> > +	phy-mode = "rgmii-id";
> > +	phy-handle = <&ethphy1>;
> > +	status = "okay";
> > +
> > +	mdio {
> > +		compatible = "snps,dwmac-mdio";
> > +		#address-cells = <1>;
> > +		#size-cells = <0>;
> > +		clock-frequency = <5000000>;
> > +		/* Resets both PHYs, ethphy2 on the FEC MDIO bus included */
> > +		reset-gpios = <&gpio2 29 GPIO_ACTIVE_LOW>;
> > +		reset-delay-us = <15000>;
> > +		reset-post-delay-us = <100000>;
> > +
> > +		ethphy1: ethernet-phy@1 {
> > +			compatible = "ethernet-phy-ieee802.3-c22";
> > +			reg = <1>;
> > +		};
> > +	};
> > +};
> > +
> > +&fec {
> > +	pinctrl-names = "default";
> > +	pinctrl-0 = <&pinctrl_fec>;
> > +	phy-mode = "rgmii-id";
> > +	phy-handle = <&ethphy2>;
> > +	fsl,magic-packet;
> > +	status = "okay";
> > +
> > +	mdio {
> > +		#address-cells = <1>;
> > +		#size-cells = <0>;
> > +		clock-frequency = <5000000>;
> > +
> > +		ethphy2: ethernet-phy@2 {
> > +			compatible = "ethernet-phy-ieee802.3-c22";
> > +			reg = <2>;
> > +		};
> > +	};
> > +};
>
> [Severity: High]
> Can attaching the shared PHY reset line exclusively to the eqos MDIO bus
> break ethphy2 on fec?
>
> fec precedes eqos in imx91_93_common.dtsi and the two MAC drivers probe
> independently with no shared reset coordination.  If fec probes first while
> gpio2 29 is asserted, __of_mdiobus_parse_phys() logs ethphy2 as missing and
> returns 0 instead of -EPROBE_DEFER, leaving ethphy2 permanently unregistered.
>
> If ethphy2 is initially out of reset when fec probes, eqos later pulses
> gpio2 29 active for 15 ms in __mdiobus_register(), resetting ethphy2 out
> from under fec and wiping its configured RGMII delay and PHY state.  If eqos
> later fails registration or is unbound, mdiobus_unregister() also leaves
> reset-gpios asserted, holding ethphy2 permanently in reset.
>
> Should this shared line be modeled with a shared reset controller (such as
> reset-gpio) referenced by both PHYs instead of an eqos-only mdio reset-gpios?
>
> [ ... ]
>
> > +	pmic@25 {
> > +		compatible = "nxp,pca9451a";
> > +		reg = <0x25>;
> > +		interrupt-parent = <&pcal6416>;
> > +		interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
>
> [Severity: Medium]
> Should this interrupt use IRQ_TYPE_LEVEL_LOW instead of
> IRQ_TYPE_EDGE_FALLING?

Please fix this one

Frank
>
> The PCA9451A INTB line is active-low level-triggered, and pcal6416 supports
> IRQ_TYPE_LEVEL_LOW in pca953x_irq_set_type().  On initial probe,
> pca9450_i2c_probe() requests IRQF_TRIGGER_LOW | IRQF_ONESHOT, overwriting
> the mapped virq trigger type to IRQ_TYPE_LEVEL_LOW.
>
> If the driver is later unbound and rebound, i2c_device_remove() clears
> client->irq without disposing the irqdomain mapping, so
> irq_create_fwspec_mapping() rejects the DT IRQ_TYPE_EDGE_FALLING with a
> type-mismatch warning and returns 0, disabling PMIC fault and thermal
> interrupts.
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261217170004.835405-1-iliev@ronetix.at?part=2
