Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.104.109.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209414;
	b=jWM+jHbRVJKd49KsO4WTrow15RcrBlZOdEmv8M4+UZdhQqR82W3Y9J/G0V97IyYfquup
	 lbxsecLoLjcV0n7GUrmen8TX3N4tuSEEFadyrTQ9uAsc3czqC5aEZA17qb5slTylQ8enn
	 XziydFdOJ5vi6+guJ46d7tz9hGy5Tuz0UeRYaMmvgSL2nHOxMthmJdigHieGd1CQU6kmb
	 F6YvkKy8DEJRn6gsfrXg/N9/N5UPOg8OSGAo4hzRZNVqWHjikA2tFZazMhS4LGbEIOxRL
	 O1ekHKtfuVpm4iDhoONftJfsEvv+WIpOf3IEicI6la/U0XmtXYvNUv9EVt+VrGJBphw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209414;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=a/sRm77Qt9KESM/YXAnNgT3DLpGs6dM235bB64iTYVw=;
	b=oUzRTtiqTvEEe2ZJcaQSe5tsdu62XqJUGYmVgedzVY93EBrHGmdJj/Ad4PN3NTznvb6Q
	 X327x7O487lfp72UzTto11w4qsUGWW8oN1l82Ht7+glVi2omz1gxR7fjma7auhCa9Ybeb
	 oQJnw3gHDXTeXkX4R5TaRyx4tUbMq+f7yYz/U2lA/MdLzS7LKhDqxUuerJHW2N272wDeC
	 pJs4FqpcdiGP5Pehea2Cl+PdsoGm04Ek1+Wa//9+UolikOuA24DSGjyfxvtndFZCzLX+D
	 583D91hK7fpIRldGVPRvyrg13QNLnzZ2rr0pl67eZKUQ4rCBiXwLcyfI1FLh3lfFsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toradex.com;
	spf=pass smtp.mailfrom=toradex.com;
	dkim=pass header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=WPod3Bz0;
	arc=none smtp.remote-ip=194.104.109.113
Received: from de-smtp-delivery-113.mimecast.com (de-smtp-delivery-113.mimecast.com [194.104.109.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66517606A327
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 11:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66517606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=toradex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toradex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=WPod3Bz0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=toradex.com; s=toradex-com;
	t=1796209406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a/sRm77Qt9KESM/YXAnNgT3DLpGs6dM235bB64iTYVw=;
	b=WPod3Bz0NSp3vpf4B8mkjRZ33mC1EGYdCQkgyl6UY+6vD5ywVW1LOSw7ZcSrngXuL7ocwD
	IJXQsMO8PaAzb059YvosEzcg8lLLqA7g3J94dn4Hk9Mox7iOI2/DBX8HnERU+5L2KekunT
	WleSiVMGCHvtrvJEaRV1fq2yIYR00sc=
X-MC-Rep: binary re single
Received: from ZRAP278CU002.outbound.protection.outlook.com
 (mail-switzerlandnorthazon11020093.outbound.protection.outlook.com
 [52.101.186.93]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-41-RFyM5zCbONWaK4vX5EpZrA-1; Wed, 2 Dec 2026 11:03:22 +0000
X-MC-Unique: RFyM5zCbONWaK4vX5EpZrA-1
X-Mimecast-MFC-AGG-ID: RFyM5zCbONWaK4vX5EpZrA_1796209402
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2e::8) by
 GV0P278MB0003.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:27::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 11:03:21 +0000
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2]) by ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:03:21 +0000
Date: Wed, 2 Dec 2026 12:03:19 +0100
From: Francesco Dolcini <francesco.dolcini@toradex.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Leonardo Costa <leoreis.costa@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-bsp@toradex.com,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Leonardo Costa <leonardo.costa@toradex.com>
Subject: Re: [PATCH] arm64: dts: imx95-aquila-lotus: Add internal voltage
 monitoring
Message-ID: <aw_698pxeyT1SzWy@francesco-nb>
References: <20261127-v1-aquila-imx95-lotus-add-missing-nodes-v1-1-162c7ad8c302@toradex.com>
 <aw8MZ5D_DAGE-k3r@SMW015318>
In-Reply-To: <aw8MZ5D_DAGE-k3r@SMW015318>
X-ClientProxiedBy: FR2P281CA0162.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::12) To ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:2e::8)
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
X-MS-TrafficTypeDiagnostic: ZRAP278MB0495:EE_|GV0P278MB0003:EE_
X-MS-Office365-Filtering-Correlation-Id: c5891cc2-a7e0-4fc4-917c-08df5063e0bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|56012099006|10067099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|4143699003
X-Microsoft-Antispam-Message-Info: tR64lLXydOPsICckQ8w5lpKlbfo/JD0zucXVj7w3ss3eho/5Ufwp5XNjdQC4Wll5L0D3/Dg7ZZtZKGAVmZSP0DmqRIhbPRi01TMmgVFO+1L6bwswu7DCykAtmc0YYT9gXVxEDWX7qN5oNwYlKf9SFYTJVyERmqmY6Mcvno7fDPC88XyQPYRiDlKEVruUYtYH2Cy+9AdJnNt3uHG4Tb7DQt+9Lx0hx4MPd1uf6ELQlFwAyr6wmpqpi523ikcVBF4oNj4pTsAkHbSJC+zC+mJnA6mH+uRepk0RbsGReb0lKk4eyMKnZBEFyzM5LsmGMS0bJB5LGKkukqA7IAeWDmeXiGOyUh2HJ0dVRbMslipDD2QYnQNxrrKJi78qepu3obBr9izNCJtQYygV+aO8Z9xgM65ycBavuhjvqxSa1cAzOuOTghCuRJ7T6jISKbhBjKwW7z78iBj/tcLF45OLDQ6xVBmhNXp9G+v4Mk2Xgl+uEptnCgwIU9HHYxEArOQNEHJS5HN09Pu6eiy2DAuXcB0Jz7xl6j7MzriH/S2meL+uRoZWTPmtdMT86BBa5fO+NOMB8YEQUW39BMv3Jr4FSHjBc1Trzc6vrhQYw5c1ZKiCk7ZjvpAI/4GskF7BgTzPtpqP9O7asZL7+l5dA3pi1ErAOX9BnzT9a+x9O6zkPY1Iisg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(4143699003);DIR:OUT;SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Bp6JM7obL+bnKCXw+Y57DcTvZ5yvJ8xytJc3m5BxqRR1k1QlXeibcOjL7XeY?=
 =?us-ascii?Q?3MllkhAN1Cfcb7gV+3pv/6xe8IpBsABlPdiTdOCFOYqJeNQjK8zVMYJjFrbU?=
 =?us-ascii?Q?NqM0IvsR1mzTOewJ1fjNnZtWttP26swFZlGeofo2ZRh82pcnk5ztM/HHfi2W?=
 =?us-ascii?Q?PBPlGOX+v1jW5swpj/LsJePsb8aKXVKei42KLdzJzYybSQTJwgwEgmbvI4rB?=
 =?us-ascii?Q?AdGfDTIud7q+IBtF0sw9Oop6VBMLhxkn2Y857CuKbJl8b/EFaLoVZbIVyAtm?=
 =?us-ascii?Q?OLkdRPnDYpqHLxX26qL/8LrX1J79xwIXpiCnYeUaKhx2hh2nQDtpGxd5CM8v?=
 =?us-ascii?Q?DLOqP4pELWBhg6euRqXPkCIm7yPbytnNUPbOeS3PFjqO4mJEBOJ7zh1BnHaB?=
 =?us-ascii?Q?zR0EgZPDZ9VHW0kqSFfezyv59H2a63DsAtQ1ib6X2uGw/bxWfbSHLpAAz7Mz?=
 =?us-ascii?Q?vUHBULmji3k2mwd/6PyHs199WTiWygMjPvzpu6VxRL2redU9pSsiOdjrc4GF?=
 =?us-ascii?Q?aguWyOlc+IhThfE566FEcfIxH//gw7Idy4pib0eBaYE3X4xoqyZRhYz1wy0Z?=
 =?us-ascii?Q?IKjyWJXSIr3+dz5nXlD8NGbpZw+OzpFvIMPUhy8Nh7dHb5kQprDw3yHUCO/a?=
 =?us-ascii?Q?S1L2Du7ASNDuka1TL1kHW8EC5qThxbpleyB5Pj8+Ka0fMdTHTyZhWMI1y4Ab?=
 =?us-ascii?Q?q1MSq05bwfdiIzdYL4k04CCAtbTArT4NuNLHXCcGtnC1xVTY4UuJZJp2sGmm?=
 =?us-ascii?Q?+8VxAVKHCVbC+rKJl7DawrG5BL7u700pPTVAYJBxJ/fA0/JdfTQFmIBksFFX?=
 =?us-ascii?Q?BEBtqo9O2DhxJYb3/XPGFEHSCMNwNdE2WaiyuLCdxkoPtqEkSI/5AjghqtHC?=
 =?us-ascii?Q?HNmnlEsBB03zxxHbBAAb7OoAXCybUT3gOIz/2epFffkZLZQAiL8ieysOTGZE?=
 =?us-ascii?Q?b/HktjsglZCDENoV8DN7wVJfFZOkvelIgXEeZ9FPAL5nfasKGL8jM0fJq8Oj?=
 =?us-ascii?Q?GNGKzA9EpSuwGnDnhXgH8FISsBGCrpQAQyiCchPWRZpdW25TaeOOL9iT5O9d?=
 =?us-ascii?Q?CDJTtmEGuIooNaqXKcP09eaCEGoyM6NZQCwkBIMs1Qupj12KvhmPIKeFx0W+?=
 =?us-ascii?Q?XP9VA/seuv+wtvKdoeLyXT7Q+9Dca2+z3q1IfLF1pAvy/TITtv5mt7c4czGh?=
 =?us-ascii?Q?tyfB1MhmgFxxdJIyWsP2HbD9HdLnsKarWIpUtjpYHNTJ5U805vEgDVrEzE3p?=
 =?us-ascii?Q?Pxhq3RB9JBgjBiv/6ee8defIfBZMzmtJPAB1IBd36KUc5cz5Zk2NtPfiS7tn?=
 =?us-ascii?Q?dZKT/p0qISLp/3LCQiNu2cF/USTev/Uy1pRJi4Z1iRq2Ea/JfC5LrqyxREMQ?=
 =?us-ascii?Q?5raQZsLLK+P67kKMsd+bNXSl0sDhNM/uTe2qN0taOocX2C/3dX7EHfB9d12V?=
 =?us-ascii?Q?4Qv9MHJZ2YiuMhptNxL1eNMnbiPDT5gRJPTNqFV9JnY4Ft6pmjA8wg1dzSP5?=
 =?us-ascii?Q?yr+LE2sLDvMpo/7rjgXBK8OWY47oIKqQm2lTDuNLnwKoplte4YCN6m6otsY8?=
 =?us-ascii?Q?tDrE0JxSfVl/F444JSlF8KqGLJpwepiFGRzYQAZ38w+KntR7ej0u/5mmpf2k?=
 =?us-ascii?Q?hIUIpZhjBatK87qYDWGcpib6QHXm7q47zvWOiHOCzINmGm4vYi8rzJqVR8/4?=
 =?us-ascii?Q?tu0edaURd1pVmClW4qBHD/UYCrCgEE09/PfLH3I2TM8F/v9wwf49+olgp7vI?=
 =?us-ascii?Q?OZHmwwXCIvowezQyHKoxXXxb5sWNJ/I=3D?=
X-Exchange-RoutingPolicyChecked: XFhdZU9JAyuq+fZayrJABkIsSzSQosK8ARJFmzKWNK4b6+3V+juiVSSZn5vl68s7Rezv4SJbaZBmza/dPHNbDIEKaiaLmloFyQxidmSvt/4ne/fysbJWsLvBCg9a3IpzD5uQGBLkHJ/TCCuCunTm4Qs0lIz3zw8M4kcFhx4ysrqdON51sO8QIS8JI6XAV+Ehq6BhWn4Ay9p6QWSPGUDxNAhtFGTA/ES2wUtBEIMbI8ViGvdB1niMpuk6swDUAonRXLSt5DX8pmHq4tas1YsB64h5l/YF49kvytFkDiz0gb/nzz9EzlvU8hRveIv9x1QaJa9JxNCbP4p7HIwy8gdwYA==
X-OriginatorOrg: toradex.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5891cc2-a7e0-4fc4-917c-08df5063e0bb
X-MS-Exchange-CrossTenant-AuthSource: ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:03:21.3298
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d9995866-0d9b-4251-8315-093f062abab4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pJ0jUK/3ymNPJSEeqWviKSfjrNlR7xe1+Hnd2t7z5XP9CtXYYbyjpaf4ABVslCt1q1ZqlrtQ4xbPbIIJLNN7xvUkyRXNiVzVlcZX0DFYHMk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB0003
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: -nwPnMQpmij8t3cCLGvRf5FqQ6hcakETr7mJ1hy2dxQ_1796209402
X-Mimecast-Originator: toradex.com
Content-Type: text/plain; charset=WINDOWS-1252
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 12:05:27PM -0600, Frank Li wrote:
> On Fri, Nov 27, 2026 at 02:34:52PM -0300, Leonardo Costa wrote:
> > From: Leonardo Costa <leonardo.costa@toradex.com>
> >
> > The Lotus Carrier board routes its 5V, 3.3V and 1.8V internal voltages
> > through resistor dividers to ADC_[123]. Add the voltage dividers so tha=
t
> > the internal voltages can be monitored.
> >
> > Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
> > ---
> >  .../boot/dts/freescale/imx95-aquila-lotus.dts      | 24 ++++++++++++++=
++++++++
> >  1 file changed, 24 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/freescale/imx95-aquila-lotus.dts b/arc=
h/arm64/boot/dts/freescale/imx95-aquila-lotus.dts
> > index 4ae600636106b..7c20df249eb20 100644
> > --- a/arch/arm64/boot/dts/freescale/imx95-aquila-lotus.dts
> > +++ b/arch/arm64/boot/dts/freescale/imx95-aquila-lotus.dts
> > @@ -34,6 +34,30 @@ dp_1_connector_in: endpoint {
> >  =09=09};
> >  =09};
> >
> > +=09lotus-1v8-voltage {
>=20
> I grep voltage-divider in kernel tree, mix use *-voltage and voltage-divi=
ver*
>=20
> But I think voltage-diviver* is little bit better.
>=20
> can you rename node name to voltage-diviver-1v8?

The name here is also the one that the user see, when reading it from
the IIO subsystem. I think having a name that is generic, but matches
what this is really measuring is better.

This is a measure of the lotus board 1v8 rail.

IMO the current name is generic enough, and help the users more than
your proposal.

Francesco


