Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248015;
	b=IPs2bv6LvTliWYqRb8o/0Qb9IIB4QV/qV+AxIMbC8C9eIa3dbeJfPmZkvLJfPuIvp2TV
	 gVmCwzZwr7sz6ktaNNM0zg6mFxsbEAtsFBPjtHcizb+NgoCII3EMI1YA/4Cq0N9j8u3XD
	 LQROrTiLIZwEy26IjofZmyFZo4FtzjTESfvJXjGQ1dEs4q0zcwJT4WBwjz9Mhceg3UpXi
	 Z5kgHla14zGrebBxrCGbJDfP0v14K5ULDyPFdFYuhEOWlsragQ6C+RYb3ru+i/N1XZWF+
	 9TYhbKgLuH6CjZKXD241eqAOPgJhZqXkqqCemgTHL0b6OpqXcFoOKJx7Qw0l8J6AHcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248015;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=3LG83YU5vJOkep/LIvCJ+3F2V4XqmvtyM+g7m+mBtC8=;
	b=xKQVzzInYNokdT2fXn/2I6LsQeBPutwUebNor6KWpAO2AYKMZKFpkzWdY8/naAX98DYp
	 ZbOviFMyNqp1DtvV/fQIBur93IyMhwmVZTixapj5B+9KQklgZtBAG9Mh7kn/dlMfO13BQ
	 ezul3SSwWtQRfOZHsOcXoAl1MvJ1mAxBWUg/jea0a7S/YV3K3DVVOmh3dGFJuF4P2tmS6
	 psjIkT3I+wDSuu6kmvFmeLoPYjmmelMGCVu+koPmT00pizhnap7HmvguGOJKs3nAkb7Pl
	 uKNaA86bEV2sab/Ng2bfvR4J295HyymoPnYvPDQjyUvk3kWu3QJcHanSolWndSWopGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FMqS6Dtt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.0
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011000.outbound.protection.outlook.com [40.107.130.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F24606A322
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 21:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FMqS6Dtt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wZRCUZa90bRECyAf2ob8w1dZuJLWcQ4Zyj+RZ6r+rTeijJPfohcy0+aHl3er+dRtLF88RcJ1nikfy151l41ZedwU7FikLdd282E6H7iKpS0BE1pPMtwef0JyFWe91qibWvOrb60AgpriHPQe1wT05iVL7waiBYIumMfS0wadGHjshygqHyqisjgYo57UaFl262oQ4OvkXTA+qvPdO3y7Soby7pqNlCFRPvymZcKVl931AmnrWvSEIqWrYy5lrSywD2G8ozaVDCRQewsmlIvAzWaE+6Nh3IXFL0uIC2hQ0fU8qtU4TUesIw2Rb6Q8EcaJ0fcr5//o1OP6qIXkEAwqLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3LG83YU5vJOkep/LIvCJ+3F2V4XqmvtyM+g7m+mBtC8=;
 b=Bw+E0VCuH6Hvkc5sqw5vlcLNGu3AVvaV53sxTdv6pYnGeHx5BV82y5+HkFlFC6YzyAswivRM/qZCl8c+rDY0kAS2HUYyGW3EVBWJOb3qe1vIm2r+tBry6YOIRpSQV4ddbjSe1EL4Oe526C6fJrmxTFibogNgS41KLLZtsRMRdtp63MND79Nv+cRm3X7+KmC+nvG3pU9lAzCbAPVrzV58QSQEp5LP3h/OoCUapcf++qvRfORHjklqD/uo0JPDwcvsWh+XvBtvhjEDj90x+pg8/vMknceodXmYkSrca4GdYRm3UuyTeJqjVveiMae5NvTJc9p3lye9gcn9Q/u9K6n6Cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3LG83YU5vJOkep/LIvCJ+3F2V4XqmvtyM+g7m+mBtC8=;
 b=FMqS6DttVK5eZP8X37yjS40HAsepXsYRQmoB2SsrlriWqNs1QaN/9Q+lxarFJu36mg8zlmI7aRyi2PLZHXUBS/o06vE0MxCAYDr+w2JLZJlvThiJImwsVoVoe13SYOX/x6pOcmM2hEvcmOVmteQkm55hskkJ5Km0vywqmAvhw6mLTJIzy7mT/ztLfHGyiLioPb4qRVgXlSnrsJazOs4dHjqRKlIx+2vohY1+g2p4kfKgS5gsTp1Kr77pl9HiGkJtiAGzuTNSGj8O/TcgnTgZ6BHpzH3Xb+F1KLBVOKltno3sS4rHli3aYWrKrpsJ4Ft0qH890q7zq/VIr4ubEI3Opg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA6PR04MB720532.eurprd04.prod.outlook.com (2603:10a6:250:53::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:46:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:46:50 +0000
Date: Wed, 2 Dec 2026 16:46:38 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Shawn Guo <shawnguo@kernel.org>, Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Stefan Eichenberger <eichest@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH v5 06/13] ARM: dts: imx6ul: Extend VAR-SOM-6UL and add
 DART-6UL files
Message-ID: <axCRvhxV8Vsm2DRN@lizhi-Precision-Tower-5810>
References: <cover.1791487179.git.stefano.r@variscite.com>
 <e11cdc950e41b502e5449830d5f6a82568fc043a.1791487179.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e11cdc950e41b502e5449830d5f6a82568fc043a.1791487179.git.stefano.r@variscite.com>
X-ClientProxiedBy: PH7P220CA0098.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32d::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA6PR04MB720532:EE_
X-MS-Office365-Filtering-Correlation-Id: 65dc003f-9ad1-40b8-96b8-08df50bdc553
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|7416014|376014|366016|1800799024|23010399003|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|13003099007|260925022911599003|260925021911599003|10067099003|56012099006|260925021311599003|261022075727099003|261028144727099003|261102123227099003|11063799006|261022105027099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
 J+NNdvYH4dwoCxY2C3feqNoBlJsVqqrucqeLl3nZcIfIed7CuBQbWVLwlOb/sLCzEH1QDBmqijjAYHrcLzM2USO0ET4VPeAzzavLPBLL2hXjMT2apZu6HBECUOZPtpBha7FG8/ONXEOn+lRkQ24FqqQPDtI5N3mJZaxbxnd33GZeKxogatR94FBqw7yjALNyUZU317sYzeFts6OSATyflIsGayMiFOD2+IwRw9R55udeN5OSCkSeR8C1uSlpVakTfqxn9kJUiWrAlEaQ9AWAxfPjqTMn/0ZCi9LDuLfQxsJzMSBIQGcyC41Wyirn1/mJf0MC5SWSzPelt28rYaYxo3JmuRTOiDFvA2AJBWcgw03jKByBCb47RYl2gu1k+gJZuswkZQ1UvKmuVZFr9NHNVpSCUJJwV83fBLSwUcHujrLMsZhVKcAKkUT1kS/2XNMJ/cM4+56V+nvACPt5nlHTgDteKAXrJkJtnSCwC2gEvbtl9V6e+d5Rsj0UtWN8PERDZghHS3Yi/brji79jcYfDVPPEESmv1bv5fP4s1vrwaA5UVwfAHIZ9HKdJAcBX83G9NaR2W5rG9crq9a7KI+QfKMA1k6EFQhOT13qhm7NpJWI=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(1800799024)(23010399003)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(13003099007)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(260925021311599003)(261022075727099003)(261028144727099003)(261102123227099003)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?QRgr4UJisU2hLuaYVw6ATFCjGt9iQBCdIv8YPsB8HmqYnoJsWDj+GDopZu18?=
 =?us-ascii?Q?5nlXg/eOgZ7V4QXz7rWeKscgVR8smk5crxRQyOabHGJTiiVRE7IgYRozbn49?=
 =?us-ascii?Q?wcpc11vLGi1KrJGNnvvqlEdxKKz+ND5oB6NhV+Q3doH+IvIFY/eL+193X16m?=
 =?us-ascii?Q?f9cQKaYxdB6CsJITGL+8+/HpwDKz1+dqxu+eC0fzCVxu+WenEAer+gMeBXGl?=
 =?us-ascii?Q?PqlGK/Fkapj9j9lqO8BYKcDkf+pQ/eSO9N/2xKcT9i/ZWaM1mA+uRG26aZcr?=
 =?us-ascii?Q?gOGd25EBzfCfudLTYUNqlhGaygCfVU/xEwhJ6E4n0aWNmg7AgH7XUnNnE/nD?=
 =?us-ascii?Q?6SQH7s9julaJFg1rdqskD393Bhzp2YkfYvLTCIVQVq3mvOHTyxW/56dr1XXx?=
 =?us-ascii?Q?ey1R0JAGKpFGrx2/SkedWozxNzaOLYpjVG9vnDttWL160NSRqhrjTFqhLMxQ?=
 =?us-ascii?Q?MdqudZQCkVs3Lj6lnZ6D9gK+ZsL96noZWOXMxPfawVZfOLw+rj8auY3xSuHc?=
 =?us-ascii?Q?FzWTrdxYXuzTp+SOOS1RVnUcodECjC0oVvCFZOAr1Q+GgP1DySaGcb+flqKq?=
 =?us-ascii?Q?xdcbPCFQqwmmIs00ew83B691aAkEH5Eiq63GJOsHfr8Ydeu1FQ9SH0gbVSvN?=
 =?us-ascii?Q?KuwTPB/LrPlOEQT6g0bx1ShkAmSVVHGeWsxLfgCegCOYzUWc0JN8Jhrg13pv?=
 =?us-ascii?Q?9LuiEvzhO3h8Aaq0fYm9Fvc77qXzIXwIMvJtLA76BoS/G+ARzWOPU3oppQfl?=
 =?us-ascii?Q?NluZ2H5ZPI4gyu6mxtv77J/OYZurzPET4rCBitU47GOc7jRiBfh6uAa1vwou?=
 =?us-ascii?Q?pa0M81KFUvP5s6R0KQVwZ2Dq/lYB1f2V+pulza50YLTCzFvoIPiPV9ect8uc?=
 =?us-ascii?Q?oKBMOZdkQmM4+gi2L7xq0cOP8fLyIdEkgJp9+ZWKgRvcxOH37cG3hDuoYcs3?=
 =?us-ascii?Q?Q4/mfVwyHhLKgsu8b14l6zkZe1xC61Y/sjdBHKImtSoaExmBg6i2gLBDm8KU?=
 =?us-ascii?Q?bcKbJ4vszGYSCzydBGcUQenXTvJSAuPYZNY/eC9bCGDgQlPAoiaN4EcXhKcF?=
 =?us-ascii?Q?kcdjfjEFCGAFgQ6AOEvu5QE2lCv8EFj+Bb6YM3YYdMmOA+2RvUfe6aXDQ7ZK?=
 =?us-ascii?Q?8nzZFxWxSgP5joCBiwsXpXoKhZ6/rxcnzYy5AAh878PFzOs0DpJIMV1hqSlb?=
 =?us-ascii?Q?q+6+mhcneyOjsMQqJob90AS7/AH/RXe65WvWkcumg4HfwK9jOXxXiARQxxzE?=
 =?us-ascii?Q?3HIjmEGY1YYTNYWWZrx0nwplyk4Z8+yX9BB6Ha18Cju/kfCbioJJdfovOKGk?=
 =?us-ascii?Q?wnqZSTn1XPsHcSe6Ct8tSx4Da8W8Fdf/bTDaaf/tVIUGDy40cQ/mBO940Cvc?=
 =?us-ascii?Q?MbgjAd9jKiZTS9tIGDfnPzNgCws4CgbNcu9nW+zzczCOxOxFqUw0XF48mi76?=
 =?us-ascii?Q?YExVOqcHwv32Owp9IpeZujdMwkGe+/7qOYkKDqb5WIMHvG3R5MicyeCV36Cd?=
 =?us-ascii?Q?96YnASYnHtWD77vzoar6wn4HpkoD1ouvWIaOU8H1x+8qB0PvKGcUf7rvyfOH?=
 =?us-ascii?Q?Mi05k9X4PBeFp9xvNABSzH/tQcNuRpjxFSMZGjKIXIiIksaehLraE3u8x2Fs?=
 =?us-ascii?Q?66KRabaLeMvvxgcUxcMOn1bovh8Cm5w2g2IJRUNY321V4p+U1DWxSDCVWDlY?=
 =?us-ascii?Q?JrU38HY52dnW09EMASnO5emTV5NrVSQKZGkNPEXJehPysxniLPJrw21Fx4nZ?=
 =?us-ascii?Q?NI553Cq4pKdL7oMUTakxCyAqZSY9PNVEyEwbL3fZAMcWzt0D1rzc?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65dc003f-9ad1-40b8-96b8-08df50bdc553
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:46:50.0765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dqMju4e5iogXtmMm4grPjQjvaOvpCB2uJmksQw8J5/FfiehIRFKMX+FdWOW5OvS0W+JJgk6IuFx6E1JbsVyu9xRA+o96XzQQECEEUDG7eimH8q5m1DYWs6iPFhauPdqz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB720532

On Thu, Oct 08, 2026 at 09:37:46PM +0200, Stefano Radaelli wrote:
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> Add the DART-6UL module description and wrappers for i.MX6UL,
> i.MX6ULL and i.MX6ULZ, plus an i.MX6ULZ wrapper for VAR-SOM-6UL.
>
> Extend the existing VAR-SOM-6UL files with CPU supplies, a 3.3 V
> ADC reference and I2C2 pin configuration with GPIO bus recovery.
> Enable I2C2 for the module codecs described in the following patch.
>
> Use iomuxc_snvs for the i.MX6ULL module's tamper pads. Describe the
> IW61x power-enable and reset pins on GPIO5_IO02 and GPIO5_IO06
> separately from the Broadcom Wi-Fi and Bluetooth pin groups.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
> ---
> v4->v5:
>  - Clarify the title and description: extend the existing VAR-SOM-6UL
>    support and add DART-6UL module files.
>  - Extend imx6ul-var-som-common.dtsi and the existing SoC wrappers
>    instead of replacing them. Keep the eMMC and I2C1 descriptions here
>    until the patches that move them and update their consumers.
>  - Retain the Broadcom pin groups and add a separate IW61x group with
>    GPIO5_IO02 and GPIO5_IO06 matching the power-sequence pins.
>  - Configure i.MX6ULL SNVS pads under iomuxc_snvs.
>
> v2->v3:
>  - Constrain the fixed touch and ADC reference regulators to 3.3 V on
>    both modules so the ADC can report a valid scale.
>
>  .../dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi  | 207 ++++++++++++++++++
>  .../arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi |  44 ++++
>  .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  38 ++++
>  arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi |  13 ++

Sorry, I missed net part already picked. I just find these patch serial is
too big.

Can you put a dtsi user dts here? or at next patch. It is hard to follow
if skip to too patch to understand how use these dtsi.

You can split ul, ull, and ulz.

Frank

>  .../boot/dts/nxp/imx/imx6ull-var-dart.dtsi    |  44 ++++
>  .../arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi |  15 +-
>  .../boot/dts/nxp/imx/imx6ulz-var-dart.dtsi    |  51 +++++
>  .../arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi |  51 +++++
>  8 files changed, 462 insertions(+), 1 deletion(-)
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
>
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
> new file mode 100644
> index 000000000000..f7190f6d50b5
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
> @@ -0,0 +1,207 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +/ {
> +	memory@80000000 {
> +		device_type = "memory";
> +		reg = <0x80000000 0x20000000>;
> +	};
> +
> +	/* ref_clk for micrel ethernet phy */
> +	rmii_ref_clk: clock-rmii-ref {
> +		compatible = "fixed-clock";
> +		#clock-cells = <0>;
> +		clock-frequency = <25000000>;
> +		clock-output-names = "rmii-ref";
> +	};
> +
> +	reg_3p3v: regulator-3p3v {
> +		compatible = "regulator-fixed";
> +		regulator-name = "3P3V";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-always-on;
> +	};
> +
> +	reg_gpio_dvfs: regulator-gpio-dvfs {
> +		compatible = "regulator-gpio";
> +		regulator-name = "gpio_dvfs";
> +		regulator-min-microvolt = <1300000>;
> +		regulator-max-microvolt = <1400000>;
> +		regulator-type = "voltage";
> +		gpios = <&gpio4 13 GPIO_ACTIVE_HIGH>;
> +		states = <1300000 0x1
> +			  1400000 0x0>;
> +	};
> +
> +	touch_3v3_regulator: regulator-touch-3v3 {
> +		compatible = "regulator-fixed";
> +		regulator-name = "touch_3v3_supply";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-always-on;
> +	};
> +};
> +
> +&clks {
> +	assigned-clocks = <&clks IMX6UL_CLK_PLL4_AUDIO_DIV>;
> +	assigned-clock-rates = <786432000>;
> +};
> +
> +&cpu0 {
> +	arm-supply = <&reg_arm>;
> +	soc-supply = <&reg_soc>;
> +};
> +
> +&fec1 {
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&pinctrl_enet1>, <&pinctrl_enet1_gpio>, <&pinctrl_enet1_mdio>;
> +	phy-mode = "rmii";
> +	phy-handle = <&ethphy0>;
> +	status = "okay";
> +
> +	mdio {
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		ethphy0: ethernet-phy@1 {
> +			compatible = "ethernet-phy-ieee802.3-c22";
> +			reg = <1>;
> +			clocks = <&rmii_ref_clk>;
> +			clock-names = "rmii-ref";
> +			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
> +			reset-assert-us = <10000>;
> +			reset-deassert-us = <100000>;
> +			micrel,rmii-reference-clock-select-25-mhz = <1>;
> +			micrel,led-mode = <1>;
> +		};
> +	};
> +};
> +
> +&i2c2 {
> +	clock-frequency = <100000>;
> +	pinctrl-names = "default", "gpio";
> +	pinctrl-0 = <&pinctrl_i2c2>;
> +	pinctrl-1 = <&pinctrl_i2c2_gpio>;
> +	scl-gpios = <&gpio1 30 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
> +	sda-gpios = <&gpio1 31 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
> +	status = "okay";
> +};
> +
> +&pxp {
> +	status = "okay";
> +};
> +
> +&snvs_poweroff {
> +	status = "okay";
> +};
> +
> +&snvs_pwrkey {
> +	status = "okay";
> +};
> +
> +&tsc {
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&pinctrl_tsc>;
> +	xnur-gpios = <&gpio1 3 GPIO_ACTIVE_LOW>;
> +	measure-delay-time = <0xffff>;
> +	pre-charge-time = <0xfff>;
> +	status = "okay";
> +};
> +
> +/* Bluetooth UART */
> +&uart2 {
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&pinctrl_uart2>;
> +	uart-has-rtscts;
> +	status = "okay";
> +};
> +
> +&iomuxc {
> +	pinctrl_enet1: enet1-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_ENET1_RX_EN__ENET1_RX_EN	0x1b0b0
> +			MX6UL_PAD_ENET1_RX_ER__ENET1_RX_ER	0x1b0b0
> +			MX6UL_PAD_ENET1_RX_DATA0__ENET1_RDATA00	0x1b0b0
> +			MX6UL_PAD_ENET1_RX_DATA1__ENET1_RDATA01	0x1b0b0
> +			MX6UL_PAD_ENET1_TX_EN__ENET1_TX_EN	0x1b0b0
> +			MX6UL_PAD_ENET1_TX_DATA0__ENET1_TDATA00	0x1b0b0
> +			MX6UL_PAD_ENET1_TX_DATA1__ENET1_TDATA01	0x1b0b0
> +			MX6UL_PAD_ENET1_TX_CLK__ENET1_REF_CLK1	0x4001b031
> +		>;
> +	};
> +
> +	pinctrl_enet1_mdio: enet1-mdio-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_GPIO1_IO06__ENET1_MDIO	0x1b0b0
> +			MX6UL_PAD_GPIO1_IO07__ENET1_MDC		0x1b0b0
> +		>;
> +	};
> +
> +	pinctrl_i2c2: i2c2-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_UART5_TX_DATA__I2C2_SCL	0x4001b8b0
> +			MX6UL_PAD_UART5_RX_DATA__I2C2_SDA	0x4001b8b0
> +		>;
> +	};
> +
> +	pinctrl_i2c2_gpio: i2c2-gpio-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_UART5_TX_DATA__GPIO1_IO30	0x1b0b0
> +			MX6UL_PAD_UART5_RX_DATA__GPIO1_IO31	0x1b0b0
> +		>;
> +	};
> +
> +	pinctrl_tsc: tsc-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_GPIO1_IO01__GPIO1_IO01	0xb0
> +			MX6UL_PAD_GPIO1_IO02__GPIO1_IO02	0xb0
> +			MX6UL_PAD_GPIO1_IO03__GPIO1_IO03	0xb0
> +			MX6UL_PAD_GPIO1_IO04__GPIO1_IO04	0xb0
> +		>;
> +	};
> +
> +	pinctrl_uart2: uart2-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_UART2_TX_DATA__UART2_DCE_TX	0x1b0b1
> +			MX6UL_PAD_UART2_RX_DATA__UART2_DCE_RX	0x1b0b1
> +			MX6UL_PAD_UART2_CTS_B__UART2_DCE_CTS	0x1b0b1
> +			MX6UL_PAD_UART2_RTS_B__UART2_DCE_RTS	0x1b0b1
> +		>;
> +	};
> +
> +	pinctrl_usdhc1: usdhc1-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_SD1_CMD__USDHC1_CMD		0x17059
> +			MX6UL_PAD_SD1_CLK__USDHC1_CLK		0x17059
> +			MX6UL_PAD_SD1_DATA0__USDHC1_DATA0	0x17059
> +			MX6UL_PAD_SD1_DATA1__USDHC1_DATA1	0x17059
> +			MX6UL_PAD_SD1_DATA2__USDHC1_DATA2	0x17059
> +			MX6UL_PAD_SD1_DATA3__USDHC1_DATA3	0x17059
> +		>;
> +	};
> +
> +	pinctrl_usdhc1_100mhz: usdhc1-100mhz-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_SD1_CMD__USDHC1_CMD		0x170b9
> +			MX6UL_PAD_SD1_CLK__USDHC1_CLK		0x100b9
> +			MX6UL_PAD_SD1_DATA0__USDHC1_DATA0	0x170b9
> +			MX6UL_PAD_SD1_DATA1__USDHC1_DATA1	0x170b9
> +			MX6UL_PAD_SD1_DATA2__USDHC1_DATA2	0x170b9
> +			MX6UL_PAD_SD1_DATA3__USDHC1_DATA3	0x170b9
> +		>;
> +	};
> +
> +	pinctrl_usdhc1_200mhz: usdhc1-200mhz-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_SD1_CMD__USDHC1_CMD		0x170f9
> +			MX6UL_PAD_SD1_CLK__USDHC1_CLK		0x100f9
> +			MX6UL_PAD_SD1_DATA0__USDHC1_DATA0	0x170f9
> +			MX6UL_PAD_SD1_DATA1__USDHC1_DATA1	0x170f9
> +			MX6UL_PAD_SD1_DATA2__USDHC1_DATA2	0x170f9
> +			MX6UL_PAD_SD1_DATA3__USDHC1_DATA3	0x170f9
> +		>;
> +	};
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
> new file mode 100644
> index 000000000000..eaac0455357d
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
> @@ -0,0 +1,44 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Common dtsi for Variscite DART-6UL
> + *
> + * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
> + *
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
> + *
> + */
> +
> +#include "imx6ul-imx6ull-var-dart.dtsi"
> +
> +&adc1 {
> +	vref-supply = <&touch_3v3_regulator>;
> +	status = "okay";
> +};
> +
> +&iomuxc {
> +	pinctrl_brcm_bt: brcm-bt-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
> +		>;
> +	};
> +
> +	pinctrl_brcm_wifi: brcm-wifi-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
> +			MX6UL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
> +		>;
> +	};
> +
> +	pinctrl_enet1_gpio: enet1-gpio-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
> +		>;
> +	};
> +
> +	pinctrl_wifi: wifi-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
> +			MX6UL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
> +		>;
> +	};
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> index 5600eeaa5854..9aab7c402f2c 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> @@ -5,6 +5,7 @@
>   *
>   * Copyright 2019 Variscite Ltd.
>   * Copyright 2025 Bootlin
> + * Copyright (C) 2026 Variscite Ltd.
>   */
>
>  #include <dt-bindings/clock/imx6ul-clock.h>
> @@ -37,6 +38,14 @@ reg_gpio_dvfs: reg-gpio-dvfs {
>  		states = <1300000 0x1
>  			  1400000 0x0>;
>  	};
> +
> +	touch_3v3_regulator: regulator-touch-3v3 {
> +		compatible = "regulator-fixed";
> +		regulator-name = "touch_3v3_supply";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-always-on;
> +	};
>  };
>
>  &clks {
> @@ -44,6 +53,21 @@ &clks {
>  	assigned-clock-rates = <786432000>;
>  };
>
> +&cpu0 {
> +	arm-supply = <&reg_arm>;
> +	soc-supply = <&reg_soc>;
> +};
> +
> +&i2c2 {
> +	clock-frequency = <100000>;
> +	pinctrl-names = "default", "gpio";
> +	pinctrl-0 = <&pinctrl_i2c2>;
> +	pinctrl-1 = <&pinctrl_i2c2_gpio>;
> +	scl-gpios = <&gpio4 20 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
> +	sda-gpios = <&gpio4 19 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
> +	status = "okay";
> +};
> +
>  &iomuxc {
>  	pinctrl_i2c1: i2c1grp {
>  		fsl,pins = <
> @@ -52,6 +76,20 @@ MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
>  		>;
>  	};
>
> +	pinctrl_i2c2: i2c2-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_CSI_HSYNC__I2C2_SCL		0x4001b8b0
> +			MX6UL_PAD_CSI_VSYNC__I2C2_SDA		0x4001b8b0
> +		>;
> +	};
> +
> +	pinctrl_i2c2_gpio: i2c2-gpio-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_CSI_HSYNC__GPIO4_IO20		0x1b0b0
> +			MX6UL_PAD_CSI_VSYNC__GPIO4_IO19		0x1b0b0
> +		>;
> +	};
> +
>  	pinctrl_tsc: tscgrp {
>  		fsl,pins = <
>  			MX6UL_PAD_GPIO1_IO01__GPIO1_IO01	0xb0
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
> index feea24c0e068..2936081749fb 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
> @@ -4,6 +4,7 @@
>   *
>   * Copyright 2019 Variscite Ltd.
>   * Copyright 2025 Bootlin
> + * Copyright (C) 2026 Variscite Ltd.
>   */
>
>  /dts-v1/;
> @@ -16,6 +17,11 @@ / {
>  	compatible = "variscite,var-som-imx6ul", "fsl,imx6ul";
>  };
>
> +&adc1 {
> +	vref-supply = <&touch_3v3_regulator>;
> +	status = "okay";
> +};
> +
>  &iomuxc {
>  	pinctrl_brcm_bt: brcm-bt-grp {
>  		fsl,pins = <
> @@ -35,4 +41,11 @@ pinctrl_enet1_gpio: enet1-gpiogrp {
>  			MX6UL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0 /* fec1 reset */
>  		>;
>  	};
> +
> +	pinctrl_wifi: wifi-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
> +			MX6UL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
> +		>;
> +	};
>  };
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
> new file mode 100644
> index 000000000000..4f8d570f5fe0
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
> @@ -0,0 +1,44 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Common dtsi for Variscite DART-6ULL
> + *
> + * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
> + *
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
> + *
> + */
> +
> +#include "imx6ul-imx6ull-var-dart.dtsi"
> +
> +&adc1 {
> +	vref-supply = <&touch_3v3_regulator>;
> +	status = "okay";
> +};
> +
> +&iomuxc_snvs {
> +	pinctrl_brcm_bt: brcm-bt-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
> +		>;
> +	};
> +
> +	pinctrl_brcm_wifi: brcm-wifi-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
> +			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
> +		>;
> +	};
> +
> +	pinctrl_enet1_gpio: enet1-gpio-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
> +		>;
> +	};
> +
> +	pinctrl_wifi: wifi-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
> +			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
> +		>;
> +	};
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
> index f120b1dca75c..ac41ffd353f6 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
> @@ -4,6 +4,7 @@
>   *
>   * Copyright 2019-2024 Variscite Ltd.
>   * Copyright 2026 Dimonoff
> + * Copyright (C) 2026 Variscite Ltd.
>   */
>
>  #include "imx6ull.dtsi"
> @@ -14,7 +15,12 @@ / {
>  	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
>  };
>
> -&iomuxc {
> +&adc1 {
> +	vref-supply = <&touch_3v3_regulator>;
> +	status = "okay";
> +};
> +
> +&iomuxc_snvs {
>  	pinctrl_brcm_bt: brcm-bt-grp {
>  		fsl,pins = <
>  			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
> @@ -33,4 +39,11 @@ pinctrl_enet1_gpio: enet1-gpiogrp {
>  			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0 /* fec1 reset */
>  		>;
>  	};
> +
> +	pinctrl_wifi: wifi-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
> +			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
> +		>;
> +	};
>  };
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
> new file mode 100644
> index 000000000000..b6a3518a3769
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
> @@ -0,0 +1,51 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Common dtsi for Variscite DART-6ULZ
> + *
> + * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
> + *
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
> + *
> + */
> +
> +#include "imx6ul-imx6ull-var-dart.dtsi"
> +
> +&fec1 {
> +	status = "disabled";
> +};
> +
> +&pxp {
> +	status = "disabled";
> +};
> +
> +&tsc {
> +	status = "disabled";
> +};
> +
> +&iomuxc_snvs {
> +	pinctrl_brcm_bt: brcm-bt-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
> +		>;
> +	};
> +
> +	pinctrl_brcm_wifi: brcm-wifi-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
> +			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
> +		>;
> +	};
> +
> +	pinctrl_enet1_gpio: enet1-gpio-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
> +		>;
> +	};
> +
> +	pinctrl_wifi: wifi-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
> +			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
> +		>;
> +	};
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
> new file mode 100644
> index 000000000000..01087cfd504a
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
> @@ -0,0 +1,51 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Common dtsi for Variscite VAR-SOM-6ULZ
> + *
> + * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/var-som-6ul/
> + *
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
> + *
> + */
> +
> +#include "imx6ul-var-som-common.dtsi"
> +
> +&fec1 {
> +	status = "disabled";
> +};
> +
> +&pxp {
> +	status = "disabled";
> +};
> +
> +&tsc {
> +	status = "disabled";
> +};
> +
> +&iomuxc_snvs {
> +	pinctrl_brcm_bt: brcm-bt-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
> +		>;
> +	};
> +
> +	pinctrl_brcm_wifi: brcm-wifi-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
> +			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
> +		>;
> +	};
> +
> +	pinctrl_enet1_gpio: enet1-gpio-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
> +		>;
> +	};
> +
> +	pinctrl_wifi: wifi-grp {
> +		fsl,pins = <
> +			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
> +			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
> +		>;
> +	};
> +};
> --
> 2.47.3
>
