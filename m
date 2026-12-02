Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796249735;
	b=DElqPg3jd9fbVNT+r9dzeX6pYCK91Ry6aevqI66q6kZ7/xgjeVMwk32abONb5S43ohr7
	 RGH9nOXCvZdVfzJKqslp0Xj/pBnrolBMlYgp4KyY8KqjESo7JVqKOEjIyR+od1hfohOP7
	 wKJZo9xGjhDFevl8KGg3NqW+snWV7czi4R8NN8eODcYCD6j3bvW2Yqb3TEHg91clmTsDo
	 dCrTgYoFpY9/Flwo94fXmJOOXrpFzpzu0gKGMULlX0Gm4JHFpTnqQYWSaHOZi0LuEHw3I
	 MQZjIq9lHUSR3God0XUHMpekrCVZQNLSAE3lfjwY8fgxCHMuY2dU8zBbRzbtVzD8dYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249735;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=n3fHte2F0lfwGtF1wVRnOhRLb8Q2sfhdBSUHzN+eWBo=;
	b=KhLYP0ONSZa6+qHK85qFh+eAuitRDei8/zXef+IwvOrZkt3TWYiwgAq31/hExtyLeRNK
	 neHtLIqGelocc56vxJO9e/SPHpHdvKv/hrDd4cmdjxMUtevqC+O75P3A6mjBDKUf3TsnU
	 OTSXa927j/6nPcJJ46lUBoRcEBGyN5LQ5fuPjAnrJC+XKHWmgK81sPSvE9EKM5amRV0eR
	 d/FgaOV0P5PqaToG9TIxq+XLoX0bTK1qkWocbp3vWshCPORFPfBaV0C4Ksf75F32nWSAt
	 fjxfMttzS9pi+Y/UbqlKTt2roWmxhSgum1+ThozvaY7a43TbNymDSm2LwRD/cT2WT7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="YSNHpVY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.22
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013022.outbound.protection.outlook.com [52.101.83.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25F1606A32F
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 22:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YSNHpVY/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JS6c/V75U5TJ9iu9MxNrS4GJmWUhGi2XESWsa4E+z6ieQMgynk7Gw1iyDBUDCotap2Hb9TgFouvcwN5immCfyuOS14m4XeONdkgJjuoYqFLF5XbKE8Z0gOJSUi+kIprQnQ/fYGMHzYj/pHTeRmT0eL5aCDNgWA9EHi3A8Np4lpUlKYzleXaDytwg+JYV7YdcNUg7LSm3o28jeiO7NnUEU94WH1RMNDfyyFEXQqaxScFV45gGXzeN9tq3xgAFmm6vl15FcxAr3Wq+zC8XZEiLFWHtC2SQj5gUUGfq5CDUfRr6yBSeR3g/HLqKs8D9qvmOFjbZov7mQAwJDzKPF+7BPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n3fHte2F0lfwGtF1wVRnOhRLb8Q2sfhdBSUHzN+eWBo=;
 b=e+gXpWSc4aKsy/kcrGDKLICnkhcHL+tJiG5YgPReV4e/42/QBrskd9QnhTGskfAaTnNppFIROhi6mp4L5Fjeb3i/vhP0Je32fOYwaEKTLt0g19HfIsYuv/r3ShzMoMm7eWHBvAL/PajeP5bMI4ZjNDpUMu+6NeaFBJz0WfXykXNYK8Up65EyVKgpF5mzdi/9839fhbHJeBHDDwVMj040oS8R8OF25kdP4AjFhybeVKssmjh5VBhceK2MRT6FiMBX2f/RtCfbt1N8DuaSW/Cd+EdwaY21CeECe+tEsVPnDnI1Ckfb2/aIEhkb4iccn8mGijQp6sC9dunb+ERw0uYzsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n3fHte2F0lfwGtF1wVRnOhRLb8Q2sfhdBSUHzN+eWBo=;
 b=YSNHpVY/gaTXz8Sc8SmK7OXIuYWcbhGao7neXPGcoLPfNpxwBC4kHQtL6f653lKtJoK9s38I14WIwLT3MhAHS0SJewxpIOfp7w0GA5Zattix3FA6TsjG/es2/d0itNI0B2yl+bHVuzYmPQ8CepdTqNgl2omonO4gkp677/HOIDpMXIPMAvwKcMIkAA3SotooS1tmLKFLzmxagjUZK4Pu4KWHnET6VRMgp1bn/+6Gm4HTAXA06bxgSHwxkpWHY3nKpTFoR5AaOR6SKK5GL+ftyNCK7qiMugDZMYPBM9XJX0frqQRONYQsf/vmKfy86n2taOEv7Dx+huW8G7bFRuzOhA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB12236.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 22:15:30 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:15:30 +0000
From: Frank.Li@oss.nxp.com
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	Marco Felsch <m.felsch@pengutronix.de>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Joy Zou <joy.zou@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Valla <francesco@valla.it>,
	Steven Yang <steven.yang@nxp.com>,
	Lei Xu <lei.xu@nxp.com>,
	Fabian Pflug <f.pflug@pengutronix.de>,
	Peng Fan <peng.fan@linux.dev>
Cc: Frank Li <Frank.Li@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 0/9] arm64: dts: imx: Correct PCA945x PMIC interrupt type
Date: Wed,  2 Dec 2026 17:15:24 -0500
Message-ID: <179624971603.83101.7798928908241328834.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128-pca945-int-v1-0-f3fe2beb2b51@nxp.com>
References: <20261128-pca945-int-v1-0-f3fe2beb2b51@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPBP307CA0021.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB12236:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4e81be5b-410f-4739-a0b3-4b047fd35c31
request-id: 5cf889d8-d45b-4b53-01f2-08df50c1c67f
X-MS-Office365-Filtering-Correlation-Id: 5cf889d8-d45b-4b53-01f2-08df50c1c67f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|921020|261028144727099003|261022105027099003|260925021911599003|260925022911599003|10067099003|11063799006|260925021311599003|56012099006|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	GaKD0XWbz5PDcfCo0qSHsodLgX5cs8wD0IBKqXO2eLWtiHWoHmJy4MizYnE7qlbZvvqrwnAzgJ54YcuiJlfTgfd0a1ufqNf3dijvk9jPTrD6dDiADvSI2cQOcbYw4SIj5xadiprjPXxFgikKnf6xwu8VOTXtj4OJuFp/V/ljkmKVAOoUmn5dL8lt5Y54Nyj3MTQ11X/OABij3AJYvSJIHS+efUzGG51Kgl+vBbPDrgZ5kwOpvfxo/Ikdq3ofBZG8r8oIKTVg8SPF4IG6nmXyK7jMEm35UisLI2Leyo0VyKwSbx1V4Wb//e83K1Yq/Jjh1R9q6syjz6nTt2uCYZ2a+2phhp+HRzd7W2S5kctOqlkdLNF/weGMVa7zUKjGLJxczHZ+/bO3Tr+69o4kbEDa3D1x2LnTf+kNciee/Ens7OE+rcu2phngESwDcw2dWeNCvNL7sXoPasPg7lUout16e7VevH6jgQbczI89CgPkFiaehyhvIHmtir41lrjTzZv2DsUPzKVgomHVN6fmaZLg4OmMSrZILFm2RTXh4P2SHgAyQrpGfF1SbTG64b1sUpp8GyYVw2mRH9A6V3CPgfx1fdAbVyUEyR9if1QMSvEpTl/PkrZN8vhEwksKJ43x7jJ5xfXiFQwwutCD8ewLqwXjWSu4+s+Xp1M4xxQHmLs7VGJJy6ZLByf1yAdGtUkeSfsFI7n0H65J6k+1XzyjXpdrwg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(921020)(261028144727099003)(261022105027099003)(260925021911599003)(260925022911599003)(10067099003)(11063799006)(260925021311599003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a1ErbXVIT0FLdS9KTnZqdmtDNG5xOXp4TlFlQkdINHpYeUZJNGZ1WFE4ZHNY?=
 =?utf-8?B?YWpVaDRYeG00RWFvV0tKY0ZXQ091V0NRNC9uaFU2OXBpdmdZMlUrdXJPekZH?=
 =?utf-8?B?VDcwQlJ4a21aVU5mcjRKejdhcVp0cklESm52Nk5Xc3pGckVaa1YwZlp2VXNO?=
 =?utf-8?B?dWkrYjdYd2hKdUdmTExpS2xIeWlYTHhHa2NZcXA1Qmt5QW9LdS9raWRMdTYw?=
 =?utf-8?B?U2lONGlQWXBGZWppV01vOXVmeTNMVWpsT21ZclVRQ1I0MUorU0JMNzMzL2Rw?=
 =?utf-8?B?VTQ0MEFvb2s2YWErRmxBN1VSOTBsUEJRbFBwVHlTNjNNSnlpeTBJOVMyVEhK?=
 =?utf-8?B?VmswSkJNYU1Oa1JXVkZJNTY1c0psYys5U0hBQzhieDZJSm5zYmVxSEp3c1la?=
 =?utf-8?B?MEM2RmUyRXBTVmVPcjA3OFBZK2ZzTUhsb3ZwNTV2WFFXaGtWK0N5clROY002?=
 =?utf-8?B?YmwyNk9SMlRoeUNnMXFOSjFFZTFNNFkzNGhzK2pKYUFwbFF3Z1dmTS80UkF6?=
 =?utf-8?B?YzJ4bnRKNUZka21Lb0J2NkxYKzNCWWRMVEpSdXZZNERoTjNLVUEwRENTWkJQ?=
 =?utf-8?B?eHdPQW0yTURGNnJud2R4OFNIK3JZVzRjejExMHhQdXdUWTRGSS84MHlTWmRD?=
 =?utf-8?B?TUJUa25EMis4OUR3Z0ZISE11RWd2bjJlcHhTQ3BralFJbFlGY3VqSE4vMlNO?=
 =?utf-8?B?cXRUVXNqR2NyNmlsbHhPdnFoaThKay9NcjZ5N1hFTGVXWVZvSkkwWVlueTlq?=
 =?utf-8?B?YitIV3ZOajVUYnNXc3ZkSUZVbXd1TStqMUJVRjJTcElRbjhqR0VweXFpVjls?=
 =?utf-8?B?L1RzRk94a0JmbEMyY0pQWkJxcHpHK21sVVFQM0M3dVFiaFVyRVgzT3FuckZu?=
 =?utf-8?B?SytzZnIyelJJNU9IMHMrU0pFMk9zZ2dXcEdhaDBFOGMwRHdrYjBBZ3c4VmJl?=
 =?utf-8?B?QzhDdTZTWUl3VjBKQ1NiaUxNR3hlWXh5R05PUllJWXRNeWNVNkxXeVBKUnMy?=
 =?utf-8?B?UUc5MUxKLzdac0dxU2JLV0JqNnJvQVBrR0V4OTM5TFNVeEJOWW1CRm9WM01l?=
 =?utf-8?B?MzdvUjEyZThDdGJiS0hIQnBFWWI0U3NhWU1iVm1OaUxNZXVnWkQ5U2tseVJl?=
 =?utf-8?B?M1JpK2krMkg3T2lLRGF2L256cUFLdDZ2Z0VPNjR3emlxR0JtL2M4WVBuT2dS?=
 =?utf-8?B?ZEd1bXhtbERDd3RCNi9jVHM3blFGM3RneG5aTVcxMlBnazNEVEgrVEFKODRz?=
 =?utf-8?B?V2k0UnFacW9GTk51R0RldGl6Q3pEblNUL1pjUWdkTEV2bkdIVG5paXd5VElF?=
 =?utf-8?B?SDVDeEp5a3BnY1NzWWNMTmRkY3Zrd05YR2ZMaSsxU0pVVjVuUUlEN0k2QmFT?=
 =?utf-8?B?bUlpOEtoTEYzUlNWQ2hsam1GVEFKL3cvWGQ3NW5WZFlKYk1jMEJhSy9PU2NQ?=
 =?utf-8?B?VHVtYXA5bTAzOXZFMGMvWk1xakxpSFdBOExDTU9FRmRLSERRK1crK3ZRL3Y5?=
 =?utf-8?B?cUM2MFNVZnJMdzRwZmcxZmZzUmI5VDdNcU1wMithUk5HV2NrbDl5emtPdG9n?=
 =?utf-8?B?Q0VhWFZsd1NNOU1ZL20va1QvLytiWjdabFVCTTU1dlpWNG1CaDhxKyt1R0JL?=
 =?utf-8?B?aE1Sem5URTNQZXdvcjdXV0MyTmt6Umc0UFpUSVRleGR5Y3Zydlg4NWY5SS9y?=
 =?utf-8?B?enUzZFFjbEZYRUVxS2F1eVh1ayt1azFkVzFyL2JPbXo0K2ovdjcwWEx4YXRt?=
 =?utf-8?B?MWp0ZDJGRmNQRDhPRkM5c2JBZUlzS1FxMElSNmltSjI5U1RhcXlTeVJtWUZj?=
 =?utf-8?B?U1M1VVdWRlkyTUpNOGVpOUoxOHFOZVFmTDFRblNPZzNTTVEwcW1BU0x1Q1ZH?=
 =?utf-8?B?eE9MYW84QXRlZGY3QkRFWmVFZzk4aGh6TXA4b2RIa0s1alpyVTlEZXpvNlNz?=
 =?utf-8?B?cGE2VXdrTnR6YitJSHRjMWZVMkNaNnZ1QkdEMkJYSjF6TndCN0RXd0x4dytE?=
 =?utf-8?B?bURvWGQzNkNEbk9WUnRibDRNRk54Uzd5bjJ2SVJIL0dCTFA0V1M4SytOc1pD?=
 =?utf-8?B?MTUrQWRxWExRYXlxd2V5QklQZEJqRzVqU2xwWU5tTnZ0bVRSOWY3b2JUVE9S?=
 =?utf-8?B?K1ZqUVdobWU0SUFaeEszNWR2OW54b0pxSm1YVERBeGdnRklRZjQ1M1lxVkJp?=
 =?utf-8?B?MTd2NjdXdEhISjJCQ1dmMkVrb0tKNkNJQ2dCM2FRNEZhRStlSGtlMXRGYlBN?=
 =?utf-8?B?T3hZQTl4dFlXRSsxWVo0b2lTbkNTTVkxYlpTSS9yVGdwaStjV0RZQnVPUklh?=
 =?utf-8?B?RldyaFZZamhta3h1QmgwamVhVDdSeW1SWllXUlBBTkdsZXROb082NVM2SVox?=
 =?utf-8?Q?5rYXn+48w5rWbm8S27KL85dpqPYi3gwuvClln?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cf889d8-d45b-4b53-01f2-08df50c1c67f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:15:29.9886
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lIFmUOGg+RJmQ8hfchGvIc3XA9ZskG/27CEbaxY60VfFPXxUKxAdN2amPlr8pmAvVbsfEQ3OYi5rJrJi2rvTevdF7tm51mpoq1e6dYu0tWY3uINFeh2ByIYg76yujmMd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12236

From: Frank Li <Frank.Li@nxp.com>


On Sat, 28 Nov 2026 15:23:45 +0800, Peng Fan wrote:
> The IRQ_B pin of the PCA9450/PCA9451A/PCA9452 PMICs is an active-low
> open-drain output. The interrupt must therefore be described as level-low
> rather than edge-triggered.
> 
> The pca9450 regulator driver was fixed to request IRQF_TRIGGER_LOW in
> commit 5d0efaf47ee9 ("regulator: pca9450: Correct interrupt type"), which
> is already upstream in v7.0-rc4. Device trees that still describe the
> interrupt as edge-triggered no longer match the requested type, and the
> GPIO/pca953x irqchip rejects the mapping:
> 
> [...]

Applied, thanks!

[1/9] arm64: dts: imx8mp-debix-model-a: Correct PMIC interrupt type
      commit: e56596481917088126428e0843c81170e8953ebf
[2/9] arm64: dts: imx8mp-skov: Correct PMIC interrupt type
      commit: cc5ba83f5c81c86b7290449a7f4d231939de4565
[3/9] arm64: dts: imx8mp-tx8p-ml81: Correct PMIC interrupt type
      commit: 2d7e794fb384b73e521ab2859b284015ddd9bdd6
[4/9] arm64: dts: imx91-11x11-evk: Correct PMIC interrupt type
      commit: 00e36319dfa07c589d6ed6452bbde5a4eab40e25
[5/9] arm64: dts: imx91-11x11-frdm: Correct PMIC interrupt type
      commit: 754449f86082bf310e768c1a697ae713e6a32aa8
[6/9] arm64: dts: imx93-9x9-qsb: Correct PMIC interrupt type
      commit: 0145fd2c15714d6b1e2d75efcee69465e67e6473
[7/9] arm64: dts: imx93-11x11-evk: Correct PMIC interrupt type
      commit: c6f06f2fbd912b5826b795b4208946249c47524f
[8/9] arm64: dts: imx93-11x11-frdm: Correct PMIC interrupt type
      commit: 20fc8910590e7310a5338ca2aefff3002399d752
[9/9] arm64: dts: imx93-14x14-evk: Correct PMIC interrupt type
      commit: f6962059b46e1d39e868407306a18b44170c2267

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
