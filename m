Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.66.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796068398;
	b=IFm4N1A4CpGKxp1/6A5Qdg+w4oXmNNOcSfi9e8XclauUIQzF6sg8M5rvv0UyCJfs6VRv
	 +Z4ldQhN8qr5bRNne/os+rIjIcp0Lku+1mLDBC0n9QznbDfPrH8dVCTc1xi60NeGzy/jd
	 Gb6f2vbUZ3XQlHkHEH4Cz0u+5h74+zkQKMIMQXvrhfXMUOCf9JsciNl5LERX+NA4Bj3DX
	 YrA55FUgqRVWB+oJuNGzrFl6S4n3+FEjCNTw+bj7NbBuNxluLqSm9ZqhkYNqzY4OlAm78
	 7nBRvELPw9ZVPWL+YRvVNol6Jfr2hS7gHWr2cqns6lusaSlkOnxkaHm2SiZIgu43i0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068398;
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
	bh=RsyAAEuLX7VCjpGXwY75dlkK5DAlvEhU/Xyt3ni0tz8=;
	b=mT8kqKdre0dDAb6Wc9SUt5Ar9j4Xm8aFmiMIwxeQaWosD5ZOlzIlJPOfWNJz5KXjEXT7
	 g1T5MNen69hwoUK5heBN2P4m33JmEM5+SidR2BVVFZfCUl3OGjDTJwyw/OyEyIfXAFSL4
	 IxZmr0NJpOVf79esDE9QsXZQtRSHEZnpqq7V0qu+jQgZS463je4m4dxkrCB8MHRRX3V1h
	 jeC2HSWZLdvncsLvTKHCbWBpTP7aG+/4VRFtZDEg6WWlkN7Mtb436gLQrs30w/YvI16hO
	 aNVScW2XuVS2TQh3ln3E6pKDqdB5QtdUTWevvoEtZRWMakVmu8IfKD5PlrreWbPl7xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UkJTVXno;
	arc=fail smtp.remote-ip=52.101.66.50
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012050.outbound.protection.outlook.com [52.101.66.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A84606A320;
	Mon, 30 Nov 2026 19:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A84606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UkJTVXno
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cqVvvMoBh18/2gXQ5CAMNrVsi2b16r5bH5lL8GOunR3lBYOvEEaKh2Oas9/9fRrbTcHPk8o7U4nwdm+57xw8TsUNWSqtpr7CkbG9k1sCAClTfQa/T9aFTNiskRQA+t3R8Ko6kbycj259IggyTAw85WeK9M3xkc95FqIIm3BcrBQ2hkZVFyckhJSj/eKtV7+Q4/QMXjpUdQ5nKVZfF/Clm0AbKLUULrRjHDbk0KfeqP9H6Is/TLXOsxwhiUmWPoUYqaJanjLFgLwpdnqAbSxphzUrbbM2QBSjq8LEdiAXYx7RT4gPAyaihFvHF/49vdHdAaf2cP/+p7e795sECTZ0dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S62ISOuq7kFU3A3BR+JR6SyS68clYlrB35L+iSlzJUc=;
 b=TcNX56keht04/NwdUt9S36qzLyxr/aCYvt94xZZqa9mcwszU8HBzYp4JB1OUP+6K4Jx1ekFu+/PkKc2rJLeurYwNZ7DJA15jAUFTNe5EZXSDpdmloTHElOfjEU+EVywq6QJLnPQIKS2MskdRh4L7/POXnv2rsFy7h6GKtvgFtMfF5cMPNHnsWxq6h7mNyzEEoj9NgFxAIyQ7hLICrF3aGIKeFLelqmdC1oB9LFMcEbhplSGzoqSorCaQPYFi744eV+m8T/M0Hjk43hplkZROqVPEc/YfWgOYe3RLX+tyPjkv/Ycc4w7ZA/MdM+OgSqUeLtPlMJqoADQMAApfSkBOaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S62ISOuq7kFU3A3BR+JR6SyS68clYlrB35L+iSlzJUc=;
 b=UkJTVXnonBU9lYc5kAVHiVIL3RmYJRRCFeAEMKBvNLSjOu1d3HRLjnIH0rOtV/E9rBG1fwBSFbFxbqyjGA1zKNgQXQPyE/xSs/3EFea4zRMsR4eu9qYCge+SHcx9dgr+vvPn4rKdoQPA0V7iqb1HxQ4cZ2z3yAVJKAqb1x5gGzGJNpN9jnxApNwbNbB9Nd2BDZXyRnSr/5DTRjX9uGOH1556h9CEWRm/twUvIJmv+hWwJ2WO3VLehiOACczgP6KjYCut9A7DPl48OwUlTfYvk9YcxFJQF7KRume2m0nkQGu35Wjnz0eic4ljuGXseQBxKqpbNRFFZE5bdnwbLBZ3yg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10510.eurprd04.prod.outlook.com (2603:10a6:800:233::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 19:53:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:53:11 +0000
Date: Mon, 30 Nov 2026 14:53:05 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Benjamin Hahn <B.Hahn@phytec.de>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
	Frank.Li@kernel.org
Subject: Re: [PATCH v3 2/6] arm64: dts: imx95-phyflex-libra-rdk: Add
 phyFLEX-i.MX 95 Libra RDK
Message-ID: <aw3UIQKHOASh-qcX@lizhi-Precision-Tower-5810>
References: <20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de>
 <20261126-wip-bhahn-imx95_upstreaming-v3-2-a2bda009bac8@phytec.de>
 <sashiko-outbox-235805@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-235805@kernel.org>
X-ClientProxiedBy: CPBP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10510:EE_
X-MS-Office365-Filtering-Correlation-Id: 9235e857-dfd8-4993-cc4a-08df4f1b901f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|10067099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	ezdgIYUCEEQHdzCISDsTAIvPG4d3BZjmM3WF6E2T2R2AlPgSS3Tnex6h4uxJxh+fOoM4bvybkaMCCIFxSunXqh821qcla57Yy6Syr85VkVAu3H9tMAzJ7abd7w85pDnb+J5uO3E4loWqFlUksgMspYFIP8mfBg2kxmqdbODNTFP7xalp7zkTZSI9zPLiG/oIrEAznHFhqkuXFa8aD0QMrq57mJfZHRE0x7YIB6EYQhy1STrf+MLsDlODlW7RjKx6uafgRb4qhCPp4lJaJQbkofVJ/9Iv2UpBZ0ol0eA0hlRQZhqYkS9omU7NxUS4a6dhSUIZDdMX0fFaTj49/6XVIk6syh75LkHbDSveSdbVGK1e4ZkD82689wuJ4qPkQsOgXvKjHnUct0tcd5HxpDIsNmTvk+dCxAJebR2xEOjqMSATeefLIQ9hSN+zUCkdapL2UT4eyQ3B1OSBBvBWSmKFwHmC5IO6OxuyckgS5RFU2CZ+2tp4SSXN0k+h8dCADV33GUrOCvF3Py88y2y04qBpVU0ihDdtVvR2aNSPgpS1vRip4JvXYS5lRyXn6ML2oz9ADWpIZ5aTJZajJuh5SYFTmiUh3bnNCVaHmVeOOpLIM2w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?Wog0sRS3YW2xWwxY8JrFYpH2VMIJTA3YfEYVhFdMhQKe/EBwo44XwG/Ali?=
 =?iso-8859-1?Q?Mx+6YCDVmNAoXzMX/72ZOfSLw66ExbJW7am8iw28f7g78kx0RMvaMUBWFR?=
 =?iso-8859-1?Q?H27iIfSM8TxhlAMNdJNhEsLz0TF99nojjDW+WxpYt2N0tZnp0SCyyGLpKM?=
 =?iso-8859-1?Q?PUlp75p9i5Q/N3F0Tkxd4WHElwgRuqcF8Vh3SMqE6KuQjbOSW1Zvegm5qn?=
 =?iso-8859-1?Q?lRR3aEDCRzn8p+XdnuJ8byUY45ySeqwMZWlUioGmv6NGY0L+LzRcbcI4bT?=
 =?iso-8859-1?Q?niOvHhY0KadrNUgx2++wm/RC7jVQ13C3VzwpEiSIeT280Bk7ez3SAp+7dq?=
 =?iso-8859-1?Q?T/BrJKVr3wQR3LgXQwIUforbAoOTKSZO+faORLzC7+hQWEyozQ1Zr5LjP/?=
 =?iso-8859-1?Q?naxo8I9AQDLKJ8gMEC2bbQZYRIHpCElhQav5kUIXTG8vfCSpL2exbtLOvZ?=
 =?iso-8859-1?Q?NDMC7ii3tAvlRCfYQCw3HFYNj97qDWcTmyrKiQpA9RFCpTZW6mzXdk+ShG?=
 =?iso-8859-1?Q?qEcpa6SbYJ2tJiIXWJuXRKFlBbP2+4yMoBoFBUyJesVjk3/T3ZQF2tldf5?=
 =?iso-8859-1?Q?TRs9wxI78e+zUj2Ep8NHmEzERiPWWFaHnhE6eIQHMe/3grttDw4HPYFtBk?=
 =?iso-8859-1?Q?MGjbh9a1UouTWin7VDcfq8VhqS94v9F65sYZhar/uokRvD8rsvDZdF6gXx?=
 =?iso-8859-1?Q?cVpn25G/9dpQZ3lBAYtZI/IFLbwLod5cYofKN0tDJ8OqvDTnUhMYemg+g+?=
 =?iso-8859-1?Q?aS9rbk/m4MorCtG3kUGlgU56jpWiAQchzwYkie9OE+TVBaKyumGJd9S/g6?=
 =?iso-8859-1?Q?j02UizT1LV5VPlv8Gu5bemrAbzjNp7KC7oWkxO1iTPdHlcCJ7AQvGKOMMV?=
 =?iso-8859-1?Q?pJaKTgTtJISjj5JhiBwAYEHTWnzaZubqYGs3C5Zpp/BDPPBd69wxZdyplu?=
 =?iso-8859-1?Q?mP794HTBc9GFmooq2Z4p62ItnTqBUqNPYp9w836g73APnhKI6mL21lgIjM?=
 =?iso-8859-1?Q?yutqwkQm/jKqnVwVO1FGzqbxHihYQJQN3z2Qe62pizEeyvCn3LXH69WjYa?=
 =?iso-8859-1?Q?5V+qqyL7aeNxsCrsJbzzXbqE+x7MqEj85x5ayPZpVbEhchThsmE19UrtT7?=
 =?iso-8859-1?Q?TLagpLgkAgEW+yWBUGzQqIY+56blijv9EiA4zWnI7sibceKXVaPCXWveJo?=
 =?iso-8859-1?Q?vr8CihZzYeUehk5C4unXnGNaEJVMYgJm9HwsunBF11u92WY4S8yrs+EQRE?=
 =?iso-8859-1?Q?hdyv6eiMi+T2i6YTe6i3i1poC/PwkyPqK17+Ief0hTEmOys6I+OvWdHKxt?=
 =?iso-8859-1?Q?bwdQHimcjDq7PsufP+CWGjZlsWsuodWEcW547QE01FRJTayRVwX8ZTtum3?=
 =?iso-8859-1?Q?synzmixHYqOzw/FsxMpYNoOvTXANX7rPMKtRXp+rlNe0SIVmbO3FzuNl/1?=
 =?iso-8859-1?Q?aBUlQTD+Sug7gLIN9GrBKpVpU6H15/cGleEai7RjuExxVWrpXwKhhkKdp/?=
 =?iso-8859-1?Q?Q4HLokyeGE0bvDksorcPxiNIObzzY9cmwcbu9XlRrBTaXFGu2SoW2KJmQj?=
 =?iso-8859-1?Q?rrqgxl7HQDG8Fu60/6+HWbu0/4BuRhpTtnWYnx+SIJg9J8gk7jogCEmvmz?=
 =?iso-8859-1?Q?dshbEFcDHgwaQnEHkL13TRb/2mgN6Bk1KS1wcALTqx/+MLu2A3TYBCM7Gf?=
 =?iso-8859-1?Q?eITHWAqOa6P8lwto9z/5c+ZcjFTXvIW9fv5P8pBgTP6ry7iO++LwgVBoIu?=
 =?iso-8859-1?Q?K3xZjizUjpzms4iuqOGnwuX1s9xWdv3g7qNAqkCEML7q6noI/OpKAUuh9d?=
 =?iso-8859-1?Q?4Zw0CRSmwFY0Mr2Ie4qsGcnqJvA1dSs=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9235e857-dfd8-4993-cc4a-08df4f1b901f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:53:11.1935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JXOWtXzeQ7H5VIlHzDnjnNsQOkWpYcN4/AZxXSagoTdojmcqDBscnv1tXLK4MWLVhPub1CFIIBnyzTG9q8Gal0yAe59SwVeBS6RV4FZ/ituk9pGX4W6X2DvpVPe9WakB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10510

On Thu, Nov 26, 2026 at 03:33:12PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] arm64: dts: freescale: missing OF graph ports on M.2 connectors
>   disable radios
> - [Medium] arm64: dts: imx95-phyflex-libra-rdk: descending
>   cooling-levels breaks pwm-fan
> - [Low] arm64: dts: freescale: custom aliases in
>   imx95-phyflex-fpsc-g-som.dtsi
> - [Low] arm64: dts: imx95-phyflex-libra-rdk: deprecated clock name and
>   dummy regulator
> --
>
> commit 344d2e7761b7f7fe50aadecc9f7055eddf8720b0
> Author: Benjamin Hahn <B.Hahn@phytec.de>
>
> arm64: dts: imx95-phyflex-libra-rdk: Add phyFLEX-i.MX 95 Libra RDK
>
> This commit adds devicetree support for the PHYTEC phyFLEX-i.MX 95 FPSC
> Gamma SoM and the phyFLEX Libra RDK baseboard.
>
> > diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi b/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi
> > new file mode 100644
> > index 0000000000000..2611f6ee5a1b7
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som.dtsi
> > @@ -0,0 +1,746 @@
> [ ... ]
> > +	aliases {
> > +		/* FPSC alias definitions */
> > +		ethernet1 = &enetc_port1;
> > +		ethernet2 = &enetc_port0;
> > +		gpio0 = &gpio1;
> > +		gpio1 = &gpio2;
> > +		gpio2 = &gpio3;
> > +		gpio3 = &gpio4;
> > +		gpio4 = &gpio5;
> > +		i2c1 = &lpi2c2;
> > +		i2c2 = &lpi2c5;
> > +		i2c3 = &lpi2c3;
> > +		i2c4 = &lpi2c4;
> > +		i2c5 = &lpi2c1;
> > +		pcie1 = &pcie0;
> > +		pcie2 = &pcie1;
> > +		pwm1 = &tpm3;
> > +		pwm2 = &tpm5;
> > +		sai1 = &sai5;
> > +		serial1 = &lpuart8;
> > +		serial2 = &lpuart5;
> > +		serial3 = &lpuart7;
> > +		spi1 = &lpspi7;
> > +		spi2 = &lpspi3;
> > +		spi3 = &lpspi4;
> > +		usb1 = &usb3;
> > +	};
>
> [Severity: Low]
> Should custom non-standard aliases such as pcie1, pcie2, pwm1, pwm2,
> sai1, and usb1 be dropped from /aliases?
>
> Devicetree sources only allow established subsystem-generic aliases, and
> pcie1 = &pcie0 / pcie2 = &pcie1 also conflict with the 0-based
> linux,pci-domain values (<0> and <1>) defined on pcie0 and pcie1 in
> imx95.dtsi.

Please remove all unproved aliase. Krzk is cleaning up these.


>
> > diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts
> > new file mode 100644
> > index 0000000000000..0f44d7f99707d
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts
> > @@ -0,0 +1,576 @@
> [ ... ]
> > +	m2-key-m-connector {
> > +		compatible = "pcie-m2-m-connector";
> > +		clocks = <&rv3028>;
> > +		i2c-parent = <&lpi2c5>;
> > +		vpcie3v3-supply = <&reg_vdd_3v3>;
> > +	};
> > +
> > +	m2-key-e-connector {
> > +		compatible = "pcie-m2-e-connector";
> > +		clocks = <&rv3028>;
> > +		i2c-parent = <&lpi2c3>;
> > +		sdio-reset-gpios = <&gpio_expander2 6 GPIO_ACTIVE_LOW>;
> > +		sdio-wake-gpios = <&gpio_expander2 5 GPIO_ACTIVE_LOW>;
> > +		uart-wake-gpios = <&gpio_expander1 13 GPIO_ACTIVE_LOW>;
> > +		vpcie3v3-supply = <&reg_vdd_3v3>;
> > +		w-disable1-gpios = <&gpio_expander1 9 GPIO_ACTIVE_LOW>;
> > +		w-disable2-gpios = <&gpio_expander1 10 GPIO_ACTIVE_LOW>;
> > +	};
>
> [Severity: High]
> Without OF graph ports linking m2-key-e-connector and m2-key-m-connector
> to their host interfaces, does pwrseq_pcie_m2_probe() leave the M.2 Key-E
> radios permanently disabled?
>
> When pwrseq_pcie_m2_probe() binds to m2-key-e-connector, it requests
> w-disable1-gpios and w-disable2-gpios with GPIOD_OUT_HIGH, asserting both
> active-low disable lines.  Because neither the connectors nor pcie0_port0
> and pcie1_port0 define OF graph endpoints, slot_pwrctrl_probe() sees
> of_graph_is_present() as false and pwrseq_pcie_m2_match() never matches a
> consumer to deassert w-disable1-gpios or w-disable2-gpios.
>
> Connecting port@0 (PCIe) between the M.2 connectors and
> pcie0_port0/pcie1_port0 in the base DTS does not claim lpuart8 as a
> serdev (which only happens when port@3 is linked), while connecting
> port@3 to lpuart8 in the Bluetooth overlay allows btnxpuart and the power
> sequencer to deassert w-disable2-gpios when Bluetooth is enabled.

Please check this one.

>
> > +
> > +	uart1_bt_rs_mux: mux-controller-uart1 {
> > +		compatible = "gpio-mux";
> > +		#mux-control-cells = <0>;
> > +		mux-gpios = <&gpio_expander1 14 GPIO_ACTIVE_HIGH>;
> > +		idle-state = <0>;
> > +	};
> > +
> > +	osc_mclk: oscillator-mclk {

clock-mclk

> > +		compatible = "fixed-clock";
> > +		#clock-cells = <0>;
> > +		clock-frequency = <19200000>;
> > +
> > +		status = "disabled";
> > +	};
> > +
> > +	osc_mclk_gated: oscillator-mclk-gated {

clock-mclk-gated

> > +		compatible = "gpio-gate-clock";
> > +		#clock-cells = <0>;
> > +		clocks = <&osc_mclk>;
> > +		enable-gpios = <&gpio_expander1 8 GPIO_ACTIVE_HIGH>;
> > +
> > +		status = "disabled";
> > +	};
> > +
> > +	fan: pwm-fan {
> > +		compatible = "pwm-fan";
> > +		interrupt-parent = <&gpio1>;
> > +		interrupts = <4 IRQ_TYPE_EDGE_RISING>;
> > +		#cooling-cells = <2>;
> > +		/* startup 35%, duty cycle 30%-100%;
> > +		 * polarity inversion does not appear to work
> > +		 */
> > +		cooling-levels = <255 166 96 0>;
> > +		fan-supply = <&reg_vdd_5v0>;
> > +		pwms = <&tpm5 3 86958 0>;
> > +		pulses-per-revolution = <2>;
> > +	};
>
> [Severity: Medium]
> Does configuring pwm-fan with descending cooling-levels = <255 166 96 0>
> and a pull-down (0x51e) on IMX95_PAD_GPIO_IO26__TPM5_CH3 cause the fan to
> run at 100% speed during system suspend and after shutdown?
>
> At cooling state 3 (level 0), set_pwm() calls pwm_fan_power_off(), which
> disables the TPM5_CH3 output driver so the pad pull-down pulls the
> inverted fan input low (full speed).  Because reg_vdd_5v0 is always on,
> pwm_fan_suspend() and pwm_fan_cleanup() enter that same disabled PWM
> state on suspend, shutdown, or unbind and spin the fan at 100% speed.
>
> In addition, pwm_fan_probe() starts at initial_pwm = 0 and skips enabling
> the PWM and fan-supply, and pwm_fan_update_state() assumes cooling-levels
> is in ascending order (`if (pwm < ctx->pwm_fan_cooling_levels[i + 1])
> break;`), so writing to pwm1 or pwm1_enable corrupts ctx->pwm_fan_state
> and causes pwm_fan_set_cur_state() to skip thermal state transitions.
> Configuring IMX95_PAD_GPIO_IO26__TPM5_CH3 with a pull-up (0x31e),
> PWM_POLARITY_INVERTED, and ascending cooling-levels with a non-zero
> minimum (such as <1 89 159 255>, as on imx95-19x19-evk.dts) keeps the fan
> off when disabled and preserves ascending state order.

Please check this one also

Frank
>
> > +
> > +	reg_usb3_phy: regulator-usb-vbus {
> > +		compatible = "regulator-fixed";
> > +		regulator-min-microvolt = <5000000>;
> > +		regulator-max-microvolt = <5000000>;
> > +		regulator-name = "usb3-phy-dummy";
> > +	};
>
> [Severity: Low]
> This isn't a runtime bug, but there are a few devicetree binding and
> cleanup issues in this file:
>
> 1. reg_usb3_phy defines a dummy regulator ("usb3-phy-dummy") only to
> populate vbus-supply on &usb3_phy; vbus-supply is optional in
> fsl,imx8mq-usb-phy.yaml and VBUS is already supplied by reg_vdd_vbus on
> the usb-c-connector node, so reg_usb3_phy and vbus-supply on &usb3_phy
> can be dropped.
>
> 2. fixed-clock.yaml deprecates node names not matching
> ^clock-([0-9]+|[a-z0-9-]+)$, so oscillator-mclk above should be named
> clock-mclk.
>
> 3. &flexspi1 below repeats pinctrl-0 and pinctrl-names already defined in
> imx95-phyflex-fpsc-g-som.dtsi, and the dt-bindings/mux/mux.h and
> dt-bindings/pwm/pwm.h includes at the top of this file are unused
> (unless PWM_POLARITY_INVERTED from pwm.h is used for the fan node).
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de?part=2
