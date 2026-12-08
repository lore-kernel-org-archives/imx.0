Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746975;
	b=yliGOHXNDOHQpNYVHu+DXcOiBL1ro+z8EJlxDa9QRfvmlqFjaG5WmD2+NzJAV8psoxTR
	 wlFwikW3av7fa8FMDX77rX2Z6b32RWCy4/nSVypsmWWvDRsiLDonu/2uxzTQQGR4zCyyR
	 Am7c4FkviXvtYb7Waua6iJJITGFuZgIarq4NtpM6RW8vkJnrKJoPICafyVS0BL0VPaWH5
	 e0MU0NkEcZs2ZSiq7mwfP7YRqjVEd+QqZztpjXXLHPsNNNz2GfZHIbyVZ5oRCP2xFTXrE
	 m9NpnKxrH/kgctOFkHUujNzJrQfpHeQ7I8ZVWwgNyqVSITGaBf6L0fb2ZxxOaRf5JOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746975;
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
	bh=Q90KxPqFXVigSBzx9+Vb9rfwQ6sBKVPlTGwbLU4Vq04=;
	b=bv2WYQG0+1F6b5Zrj0cPZ/4EAtQlM4h7gpi3y9imOdNjRCMt/W4XYIyy0ePoQ7QWCWCg
	 Xr69ydofFc4pSk2Bl3eGQOrawpkvIS8H8qe77/1NyiwjYyisY45y9bcuMUQi5I5gu8CIF
	 sCzwLzgICwmGG341W1erCYWzcmHB0eXkcjmZDvOjfWxxtJzPa2CoaJSdWHHNb46xufp/t
	 7oHZ+wn162puk5LdhCM3fSv/qXfBQoMrJpKBNOEx4eIjxpJ4U2MsLv3N4ds5W8SFRO/7R
	 AcV4JSs9dUvJQlVDAFlGP0xCtXwBc3p2PmNKEd768HYzKIPEQ5fKJ0Vvpt8SLhM/1hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g1EotxmK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.13
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013013.outbound.protection.outlook.com [40.107.159.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D0A606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 16:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g1EotxmK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BSd/dXuIilV03IotSOHfb1qlis2lH7tyLHDN+7GbfrXRn8+8+/LqCMu83txWL3uZCM7vKUqbOa0Uk6eI6tVwuhcpjICRpWcm9x7OUrH77n+Cjf8Uur5kPQ9m3WkCnKV6OEILjmaxZy2dPS0o7iJR4ch/CUPCrFDYp5inYJHR4iSqGGcX9/OMU9ZXTJKjuq+ylLI+cWf0s+hRrGDjYLD5rh4gug5lkLEs/q2+YXFxpkBrky1mwTyKJqNte8WKP25L6PbxtfyDBqjq+UGmnAeeJNG4tLEevfKwwSakR/CKWU8gqLYoLeBMMOc6n+O2iNnUaB36N3MbTsl1tFbS74wMJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q90KxPqFXVigSBzx9+Vb9rfwQ6sBKVPlTGwbLU4Vq04=;
 b=VT0MDIcCq41yzJ7BZ96LfIE3R2p1iGkczTczxgexbhLUfE6MIUhTY81+LcC/zvuv2Dy62J7qk69gGNRRDp/+ZxK0PxloYcFyXOStwn1c+HKn+IelWuq+WCzL3GAc8hHcjp/0vKTCqQlsslWV71RWdEJIUlxT7ZoqyrIW/oxIoULitsRw9TiUG5ngBNv0I82ewFdNOVTh7Um54o/8zE6OUUUoMqFsPhbfYCWsKsmR3CVWqkoFrd4+s7oFSUnx5y70DqKxJSIuSmiP/YZESVmrwag28V03u1v732YgLhHiJlOXlBzyvuGDSzACizIg8VsstBJMWt6mtHKeADgniD71cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q90KxPqFXVigSBzx9+Vb9rfwQ6sBKVPlTGwbLU4Vq04=;
 b=g1EotxmKWXSDLBFW3vmm3+yEL/SyAe/ZD5vc7JStNnMNaKdkLskUZXr8fSS+qXvSGcuh9kkmkdlzkp6n5e/MN9jJXV6imYK+oM3hZHKU/jMaZZL1/yDibajnogKi30r/eqlELH2UiOR4J0RtWafHVAaQDzEgvkOakz36V0Qkfn7fUraIlsalabexP+qMWIIHvwZ7HQgFMYW9mpeB20aiy6tSTQt1o4EEJiMKWqnnIpvzPuzCIGORDXRMFB2rbbuHwT8rsPLLXMm0EZL52/us1OzwChJs/Bb7Mi3grgbZq10iDgcg3WUhalV3Dgrx0UTkZG5HoganIWk+nfjH1VDqLQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB9138.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 16:22:44 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:22:43 +0000
Date: Tue, 8 Dec 2026 10:22:33 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Nas Chung <nas.chung@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-media@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	lafley.kim@chipsnmedia.com
Subject: Re: [PATCH v9 04/11] media: chips-media: wave6: Add Wave6 decoder
 firmware interface
Message-ID: <axguyZd7ciwNR6QX@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <a194a42985639eef254459cab29b12d0d74a5b3b.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a194a42985639eef254459cab29b12d0d74a5b3b.1796632836.git.nas.chung@chipsnmedia.com>
X-ClientProxiedBy: CPBP307CA0013.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB9138:EE_
X-MS-PublicTrafficType: Email
client-request-id: aa1c638d-d227-49b3-9089-93603d05fb31
request-id: 8540a059-dbeb-4ea3-c5ef-08df55477c82
X-MS-Office365-Filtering-Correlation-Id: 8540a059-dbeb-4ea3-c5ef-08df55477c82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|7416014|1800799024|376014|11063799006|4143699003|261009223027099003|3023799007|18002099003|22082099003|261022075727099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	U9eB6g+ygiVZ3cGrxKZsiY+GHDP5UmOvQE5k1CarxcO31kb7tzz5YaBxWFYynsXaNnUq7Y7ra5F2Dtx1pRXLLfVcSpK/brWS0bEt/6AOr9WGy2jEu5fZdJWyhnpJABFtOIChsALQ6lbLi5YJeqwNtBRKwq/zAz33V/NSHp9o183YK0b5Mz5W4vizDmAvnwXPLyxriqfzKlSjGckwVwJSb5VgzudpSebgnWE+V8J8roXeGdDMzeNnsWWmXFAO+nSf7KPxfNbWJwSSGWtRSt6CCzrUtxtYME5Mwq+ZwyhQ0LXuvxi5DxgUsTCL73/Uz3UAxv3L37JoDPbMNekifhSdTksMawTmsLcizB/ekV/ZfLrUXUKNnLPm+7qEuRjMWrWUiKXag/gfG5dcTQOdrYv5/33wma5qSC6Qg84O1tho8lu7A0s1W2eW5se6SKoTIp7f9bU7Hpk4ozF+YcHeX3UiSxJPa+SxBlWYPymjMeBaq13C0eiBJZ/K8HRcIBUJl1pegIEUEnUOs1TaEYfQTeCU7BsIOhLxOz7ZAZ6yo2RaIPIfg9vUlroVGGaFxb7/kKrT/RR/dEaWzWfXrKe7NilgDSVl2WfQqmvEDga/D71FY0jkE/8Tv6HVhE6N/mt/QPq8cWMYSoiY/96UaHrC6lUGyg62pkEhcDAJjd05FPjvR+k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(7416014)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022075727099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bhAnrENADlEQaOlZ5bFpCGCrdzJN0zgc6bgNybl4uEB3eaIOm2cnhIcBDINf?=
 =?us-ascii?Q?W5uR4L08lcbthCk5IL4fxHfLbKACFigr+/hCNswflI7fH0rLI0WrGYIp93M7?=
 =?us-ascii?Q?WGtNSJuranmalrV8zsZb9vV5akb7fAOYDz2eUvabwR31XgX7yAyEzpyq37bk?=
 =?us-ascii?Q?kT4j3c7bCXhHF44aMEEHilYyXO17ubccQ7hake7yxyRbaj7Fb7FjtYN5sm+a?=
 =?us-ascii?Q?Kjlf6lE3xvT9ztTVozi+ZeZLs5W/tV3BPi+dVEfbkp6hQNQwo644B0ciCVje?=
 =?us-ascii?Q?FoUSF/tjkODUMr9fY/4Nbi17H7Dgo0VJYe/HCyDm3Kh3/S3XDE1fUMx9W6+n?=
 =?us-ascii?Q?B1iWnRrO7p9wLHheAN8TRWa0HBHqKFd4z7pxGNkXMh+ION5N6lP40aadZja6?=
 =?us-ascii?Q?dflpqg3Nvrm1uQJ+HK6DpRUfMYmxx8mTtQHQujCbzTNFwukivuMEm/T5Hwmy?=
 =?us-ascii?Q?OLA4IiwuGfciBsEiEKslgOj/Q8/uaDenn7s7TXxpdpkrl/oi0lM8otI0eH6j?=
 =?us-ascii?Q?c+yoP9HRleStorKhvBt4lDQCwKs1jaExrrO8oJdTNkToh0WNV/djIeARazdH?=
 =?us-ascii?Q?0MN9+6fK+cB48J/trq8stCgVr/Wmi7qxAh6KyZy1CtyTCJ8hKZUOAshukCFD?=
 =?us-ascii?Q?UN8YZ0cX/cv2p4nch8JMJf2Xq5ZsJJTI8XdWyvEUloCQNlU+X4WmgQSopkLu?=
 =?us-ascii?Q?HUKjBcNhecdh1lXHRr6EYIfrLne5hDwBzlxWwY0IqMqp+ZmMuE3VIsqqSDL4?=
 =?us-ascii?Q?/lmiBZTFWn3+69qcJSEBa19ZiPd9FQjTrDwDktLfv9V46cVyXu6fjJVtY0rC?=
 =?us-ascii?Q?w4Hb26VRZWu++aktGyvBrdMdOe+OmSyerwwQc8LWF9BMaI6qksv7B6cUiZ0p?=
 =?us-ascii?Q?k+mkBtMu6VBkjA/V11iHIOT8sFcUB5NW+iUPHPJQ2XnDlPcl+psqU4VuFXbw?=
 =?us-ascii?Q?EboCowc4LsoWAGko+699uSHLwINsI48FPEy21E01JLPNKTe4blgd+UlarECj?=
 =?us-ascii?Q?svvAeh6dxCEAYk6o8BGjWZzK6ANrs08A31Xluiae41LaxIevBwJK+Pfv40cF?=
 =?us-ascii?Q?47PAWqWhki+HA7ed5nluc5mA0PwgyHcGFTTWhRVuV6BjYHtN4k6uXcUx225B?=
 =?us-ascii?Q?6DUr66vkmMgMPl5BXqjijUJ6BYT98aXXM9kMaQa0FYHLevrUhmr+3WLjHyQT?=
 =?us-ascii?Q?fq0KDCIGnePmub3FNgmDGwNMT05tCRBPbrlkI8jpeeu7gZAsP3e06Ed+EM7J?=
 =?us-ascii?Q?AsjnpeT8eECIL48zhXSiYlH+juywGL6pBLRdHNNkwWaVcusHppnnG5ZyZ5UB?=
 =?us-ascii?Q?ndTRCdrX4O9yvJPctcEm+cNoysiLlAti8fp+B7GJ6MOyf0Z9KG0XiHa457Wy?=
 =?us-ascii?Q?0o7PzVQh14B+73wJbsRNCJw0+Er4FBqA5ghEPXDG0i6gRs8188ZdFTf/YmtX?=
 =?us-ascii?Q?8OwLQM4x5Tj9R3j1KaC6cIDbIVcl118XNncNVrS7Qgq3szgldB78P6KAY+Oj?=
 =?us-ascii?Q?cCj1bmYmnRxgbsanlyiwwyzra818IPd8XdY9bkKGfCEM4vr4c5z4/69teyDC?=
 =?us-ascii?Q?B4phVBYjEjBk1vh11PiEuQgrKJMpT1z7hlrnu5MJ7jsncqxEsUNhmJI1i2Oi?=
 =?us-ascii?Q?qoMBgxL5FcEd+y9CfHkN1uDGC8DOlRw1jkjdOcj1P9iDzuy1yUP+S6qn9X43?=
 =?us-ascii?Q?Ljlpoxf4Z+1ZffcrgYsvBeCv8NQOkTYC2CjsF5c6vRnrPyu8s+y5ZbYUPQXA?=
 =?us-ascii?Q?kAW9frleKYhEDS9qgr3idZNwACaPbOSblBOLHCi3Pxk8mmzq8FM2?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8540a059-dbeb-4ea3-c5ef-08df55477c82
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:22:43.1987
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y9WGZ4l95S+X2swweihJ59jq0KIWbSKAhlfNEg8SiUZON55KHAzCADvSmXc2Q5CXx2EDF0z/fa2jhpDy+7xOy6VyccVS1TEyZjYUtClnneKtvT1v/QaR3M8oDl5qWzyy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9138

On Tue, Dec 08, 2026 at 09:43:16AM +0900, Nas Chung wrote:
...
> +
> +/* WAVE6 WARNING ON DECODER (WARN_INFO) */
> +#define HEVC_SPSWARN_MAX_SUB_LAYERS_MINUS1			0x00000001
> +#define HEVC_SPSWARN_GENERAL_RESERVED_ZERO_44BITS		0x00000002
> +#define HEVC_SPSWARN_RESERVED_ZERO_2BITS			0x00000004
> +#define HEVC_SPSWARN_SUB_LAYER_RESERVED_ZERO_44BITS		0x00000008
> +#define HEVC_SPSWARN_GENERAL_LEVEL_IDC				0x00000010
> +#define HEVC_SPSWARN_SPS_MAX_DEC_PIC_BUFFERING_VALUE_OVER	0x00000020
> +#define HEVC_SPSWARN_RBSP_TRAILING_BITS				0x00000040
> +#define HEVC_SPSWARN_ST_RPS_UE_ERROR				0x00000080
> +#define HEVC_SPSWARN_EXTENSION_FLAG				0x01000000
> +#define HEVC_SPSWARN_REPLACED_WITH_PREV_SPS			0x02000000
> +#define HEVC_PPSWARN_RBSP_TRAILING_BITS				0x00000100
> +#define HEVC_PPSWARN_REPLACED_WITH_PREV_PPS			0x00000200
> +#define HEVC_SHWARN_FIRST_SLICE_SEGMENT_IN_PIC_FLAG		0x00001000
> +#define HEVC_SHWARN_NO_OUTPUT_OF_PRIOR_PICS_FLAG		0x00002000
> +#define HEVC_SHWARN_PIC_OUTPUT_FLAG				0x00004000
> +#define HEVC_SHWARN_DUPLICATED_SLICE_SEGMENT			0x00008000
> +#define HEVC_ETCWARN_INIT_SEQ_VCL_NOT_FOUND			0x00010000
> +#define HEVC_ETCWARN_MISSING_REFERENCE_PICTURE			0x00020000
> +#define HEVC_ETCWARN_WRONG_TEMPORAL_ID				0x00040000
> +#define HEVC_ETCWARN_ERROR_PICTURE_IS_REFERENCED		0x00080000
> +#define HEVC_SPECWARN_OVER_PROFILE				0x00100000
> +#define HEVC_SPECWARN_OVER_LEVEL				0x00200000
> +#define HEVC_PRESWARN_PARSING_ERR				0x04000000
> +#define HEVC_PRESWARN_MVD_OUT_OF_RANGE				0x08000000
> +#define HEVC_PRESWARN_CU_QP_DELTA_VAL_OUT_OF_RANGE		0x09000000

Use BIT()?

Check others.

Frank
