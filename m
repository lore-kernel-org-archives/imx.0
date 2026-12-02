Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248690;
	b=qhz5Xn2s5RtPPOEaaq7PMhGRJi3LRtjp6Hg2t+gdcN7xrqZzVhWPGlGulsFesRFUdEc8
	 bZbBrCcs+lz2DYpe4GFMNq4PCXSBMz1MTVXyT5QUsNxrlxi8Hg5eO1jL0L7T3uujjYW9W
	 x015suL/9IJAvgkRCygsShtwlA2dk1Jc9aHQSvEmnkMgklepW0bf/WsKCbIzC743bLbZy
	 xnn3AarnJIOzY1h3sZVqes8Zk6wnhB3nq2ZJwc6bs13Z8usuHTrQNfrPCAic0zI/HsmoE
	 qwWngUnmqF54uMD+4p4atZXQ9fxcCcCmU3J5qWWOC7I1+O9MuKu/FckJGmdh4aWCJhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248690;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=wW7zEI2pJsK+356MHcJzpXEHmNX64rPO4dv9T8bWojE=;
	b=WD8EqfPqZeNiQB3iZwt13Gv0Tz7xm+EHV7+KXcugfWue45M06NnO6b2L8b3G8lVdHK5l
	 jvPO00bRHD1boB33FpyLVwDKm/6lFJoQhp7CCtS6O9uZgRmzdrYU/NzfOLUADVOCm6Gmd
	 F/5Mf++YtNO5tYsEv+lA4JYIjz7Wr53UQmBjSGJzuTF0iv4P7UYoX9TIoYJmz2ec98elu
	 +zekpp0XKr7MVidT91pSib0lV40065O/UqxsQa1kcAUpKSRNBZ+JCaEeovn28fexmpn7S
	 Z14Pjy0Q2mMonpe84ksfBxZln45Ze5m2c2RQqHx+g0cSfi/5paKWablsAXLHML2YnQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="LgpV/Ufl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.32
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011032.outbound.protection.outlook.com [52.101.70.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B03606A322
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 21:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LgpV/Ufl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W3Zt/3+AyNoqL5RStP2kx4F6arT1b7sl25tvLQw42NS5B5Ag+Covp6HPSdI8BefgX5ZHASwoFtL9UOcgBGci4mp3Xzqgm5UXcMMkVIdmvjtbNvUk1zXbvG+5wtYa01hZ1zysEYaNbbIFp4NnRIduqXe7OR5miCIdIfOoWqOlJmP1WQ800vo9y8Dr+e7AX7MFI0dNg0QVnxZtDxxy08X0i5SfFEg4yMqJR9aYjmGJ335Xsl8LmDsyEqIOXAlMpS1TRUsGLQHi9aS2HwGAO9LG105X1jKlw4szcEPJuyCgY+nmby+3Rsz16xJVmYYoT9GnpU7hfmJ/jdyQxl67Dwx7Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wW7zEI2pJsK+356MHcJzpXEHmNX64rPO4dv9T8bWojE=;
 b=SdO6npxZgltHVV1+2DLZ/qQEb5bOQjPDNYO5wy+TAs9tKbTPQUp7XvmykTJLZPxwVsv/VotimqQZppAz1gYAsEjBlQFv+ENRsJ2N9HCamjShNW2bD/SkfbuoPWFHPgEkEGftMJ7HF8vN9TY0hQ6AIcWm65fbL09RaMnuM130qksdWeIdc+SDD31+/F/f0gkNqWJWZyXMeLMvdXk/LfYIGMXC5OfXTsAAdHl6ivY0MfC+y5fjiGFfwrxVj+kwTO7NdGd3hkwe5wSRwl5hlgnZqsMaDPDpqrOpqeXmsZ0KHv9VBzXZLnNvcC9Ep5ixxvj7rMToi42dvXrM6rBm8s29/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wW7zEI2pJsK+356MHcJzpXEHmNX64rPO4dv9T8bWojE=;
 b=LgpV/UflhW1/4FI3srfvOQ87tAvZAnxyXZGUpQoFt3PghHtiyrxW50rqAls+D5AKssLgvBVXLGiDoBJsPSHjfvnt1eXGk4FA7caMvy2q+hw51jJnOwZthjS/BwN1ND+tR7vhndWM/cWykZbmyX7tNoKm23XEexxm81N8TECVH18Rjta65Cw4xJ/3btP9anhmX/2rTivhu0G0HW4NE0Z1FahCEMaCoYPavICkuPIJdVDL1AQkMBEQclRkms5KLZSf1le0Zn7B9mCYLXh4/E3efEDwBJk/EQaa/pjskmVEY7CLsVSJ9Fr2H/IrJR1uNxf1zIxys3go1ksiC6nZqj8VHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA9PR04MB102108.eurprd04.prod.outlook.com (2603:10a6:250:101::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 21:58:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:58:07 +0000
From: Frank.Li@oss.nxp.com
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
Date: Wed,  2 Dec 2026 16:58:00 -0500
Message-ID: <179624867673.68845.6885192849771952895.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129150750.2542578-1-dario.binacchi@amarulasolutions.com>
References: <20261129150750.2542578-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH8PR02CA0025.namprd02.prod.outlook.com
 (2603:10b6:510:2da::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA9PR04MB102108:EE_
X-MS-Office365-Filtering-Correlation-Id: 50774d78-c0e7-4a89-1032-08df50bf5940
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|56012099006|10067099003|261022075727099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	nqwsADOaCTId1COi0rbk8txt0vmtN3vyuZkN1iviVf//TzwS7YTkeOoTfhZg4BjnI01PQtM3D3YbcELZwnDczRi4S8NY7QQ+FglOxh/JuQM3UnFmrmESE0c3hzJ4eHtYqSRNEgDzLn6a0qyALt2mwujJAbkPNocgECCs3IS9T3QWaXFQGeJFFHKDRmT1i13vdkL/n88vj4McxpyB8UWdb+pOCA0UkcEQcKFN1Zk+9wGqaA3u5XEuaTdCywTEBiONSUmxn6yGr9rp/1COxVywwtJoGki7G6+QrTRvs1nEttmAiC6jBLi03xJnrpFhHBJqVMgnNuwjWjAvbFMlRwpHrci/IADZEscXhchYZ2Pnuag8ynAos49EII/eFizbjbtFjlSyAQFiXZ+7fr48ypNSStcpq3uUr/cm+TRwIxQWCwTr+WfedlwVXkSxS8Q70MDir+szZrkq76RRGoNzKHwh0hgjQ8LVuL4OpUbOJXbaq0dmuX5Dxec2ceEaM7hA0QBT9nv/hVefjMOe4xJXvlZ/cuVTo7Q9pnSlcJwIVr834x/UEUDapOWmAEX2ZdSzrHOeHnyAhIu3H8h4Htx7ANhx4RldoGoNddpPXMeFGuebFqRMimBWzgoWbcEkNsNsNIABdruuOzItMtC/N8y3abMbJrwzETQLlYWLo13Yrk/FK/s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(56012099006)(10067099003)(261022075727099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZzBNQ2g0V3ZjUmRxTG9RM0ZWUThmS1hkcDd3b1BtbXBmTVpwQWZZQnBDa1Fs?=
 =?utf-8?B?T0FhNUhTaGF5VnRJS1hDZW1xVmlLU0ZhMFFTZk1HZUxsc1hENkpLZnZWTnhJ?=
 =?utf-8?B?WityaGhjZVo0TDFSZmNRRXZ4VVhTeWl2dExYU2NNZW5LbmE5aVJpdURMeVVR?=
 =?utf-8?B?cnRhRjVDN0htVU5JenVDQnN3MkVIYlhuNWgrUXduWDI3Y20wV2k5Nzhnd0Z0?=
 =?utf-8?B?eVMrZWovOHB1QmphcjVtOC9KYklmR2FIOW9WaDhOSzdlaHdXaTNBVEk0S1Ix?=
 =?utf-8?B?TngxQkNmeDJxMHc4YTN1a3RYTVNVc2xPMVUvdlF5a0dHZGRyVityQlEwZGdy?=
 =?utf-8?B?dTZKMmg2UHAxcmJzSUJCYVo3TVBoNklLWWoxSTMybkJ5VHRhSWZwWG55ZEZJ?=
 =?utf-8?B?dFVFKzNYL2kwdWVyR0dDZmQ1anAyRWh2MFBaQ2RjVnNWYnFMUnJDVkxhUVk0?=
 =?utf-8?B?YUZmdVJVS0s4MWJDYWVGTUxjbVg4TzFDc0ppVVE5cmpUU25pQzdJRVpQeGFq?=
 =?utf-8?B?bHdpd2tFdStDMUl0Zk5GeG0yTGFsbXRjVDE0cHl1eHdBUWpYK1dDMlF3Q3pG?=
 =?utf-8?B?bUlhbVJyRTArbENZbzB5Nk5Mb2E0YkZkV3BKRjJieFJVV3BZcjRKeUJrOExr?=
 =?utf-8?B?OElDcXBuRFc4eHJhYTVpdlUxSzBYblRsaWE0RzZSSWF5ZjVPY0NBcWtrSkIz?=
 =?utf-8?B?MXhwZ084L0dCU1I5YlljWW8vVVVLNzE4eTd5dlQ4RldQOGlYZEtvaU4xRFcx?=
 =?utf-8?B?TG1oUzAzY2pDSU5reGc4Zm9hckpmQUNBcmdlVEJUZ0I4MjFrT1BsSkxSTktz?=
 =?utf-8?B?Y2s4NXBQZWxVMnRUdnF0TmpLRWRzU2g3K0hZSDhkQzlZMHJlQUJzRmtDdGdl?=
 =?utf-8?B?ZHFPd21yUUN1RC93VlNkMGlkU0s1dDB4VHAvbGxOQUE4T1V2aGlKY0RWY0lK?=
 =?utf-8?B?ak5kS0s1MFJIdGVjSndvUmtHNk9SM2lKSkZsejg3aTVSZFlRQ0RHRFNjUHZs?=
 =?utf-8?B?TTg1VUw3WmxkY2NGeE5CaklSQjlPUFFxV0RQMnh5bm1mK2Z2bkRhdzZpUHZB?=
 =?utf-8?B?WjRRZWdCZHNsMFUrQlBScmhCN3Jkd2ZxL3hGbXFtQmhwd0NIMzIrWXlwcnEr?=
 =?utf-8?B?MFIxdGV1Qms3N1YxZWtPbU5Kb3BGR2FzVUxwQVdldmpJZ0JKQ3RpaXZ5dEw2?=
 =?utf-8?B?Yy8vckZrNXFxa1NSVUkxbk9jdTJoT1M2enVtQXYvbDFpcGlCM2ZZd3Q3ODZ1?=
 =?utf-8?B?bER2SXZwRndxZUU5T1BMTlJhMExZbWRRWm1tNEoxVjRRbHBObEJCK1Btdmt3?=
 =?utf-8?B?dHNEUTRDWTltMmZ4eC9HUFMvSEFjZFpxdm9MdWhjYU9pdS9CZ2h5MXdOclJS?=
 =?utf-8?B?YUJTdU8renNKSHZpcERWd2hWTjB0ZkVkVFBPb0tVNVRDMWh2bVdDSXVpZTQr?=
 =?utf-8?B?Nllpc2lPdGxOaVhlVk5ZdlI2L2lTS3BzOUtGNFd3Z0dlVkViMy91VEhzZlVx?=
 =?utf-8?B?UUpzdVRUbElhSlBDa0x2RTlJTHZVUFhqSXVEVUVWWkNuQ2dRcFFZcFRkcXoz?=
 =?utf-8?B?K1BGQ1M4R1JTZGxSUWs4MXZUZDArVkJUQ0c5MDlMNE5DOTZBdXdSVVZEemc3?=
 =?utf-8?B?V0NxdU54TU4zSTNRV3NSTS83YVZyOVhoUzlxQlpmck03c2cwSUNadGdZbnZN?=
 =?utf-8?B?VWhPQ3hqNFdCalJVOUFGR3F0YzRtL0RldUc1WkRSZkd2WTlSM0kwbEJwTXdR?=
 =?utf-8?B?NHM2bHZ4Y2hPMHg0ckhCTUxEKytiNnNEbC90bzY2VUVqbjJ5eXl3UGdVMU5M?=
 =?utf-8?B?OGhpZHBWcmMxbVJhRjdDeFlWeEhGZ2ExZitTbDV6bjczc0ZuaVZUcjZwYWFq?=
 =?utf-8?B?MGlHNzZILzk3STc2SEpkU0VxL0VRMjFtc2hVSUNyUWU2NE95NDZIZVAwSHJR?=
 =?utf-8?B?WUZTdUxTR0NtL3ljZjJORmpsMTM3dVdNeDc2Y0I1WnVPSzRZOVU0bjVaclc1?=
 =?utf-8?B?S0g2TnFMNlZaSENBUHVER1NuTTFHS0puYXB5bGZXK2orVnBJQXhWSFhGbits?=
 =?utf-8?B?WFMrcnd1Yk02L1VERmhGZS9yMmdqb092QlN3UnY5RGJYeVFGdnBDVjRwdERG?=
 =?utf-8?B?OStXNHN2elRDNEwydHJQdDRTbjJXRGhtYUF1YlMzUFcvVEc4SnQ3RVFiTWha?=
 =?utf-8?B?dnV3cTgrVUppKzB5UWIvMWxXSFZHOSsrZGZCUno4QUE4dXVYWXh1WkZ3em5t?=
 =?utf-8?B?bGEyY0JxZmIyRkxLaGYwMWU2N0w2Tm9EQkJIMFF1MEtTR1k5c3JKT3QyYmQ3?=
 =?utf-8?B?cTV1L0xESk1Ed0dnVVBjc0xKRmxCYjN2cituMlZFV01LS281T0ZuSzlKZVhv?=
 =?utf-8?Q?02vBgy64q1sQWq99PhTqCb7Gvt5dJX9BVDzqS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50774d78-c0e7-4a89-1032-08df50bf5940
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:58:07.6929
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: woVOlDrTr81AlUvyaAXu5KLko0uxUHV4awwqAlaLUXgAgCRoBmaN0qxRH9duX1JEEd8C8eZ9vugAgDquEj4SErMQSCONGcliEaSCsknwDXYUuMfxrM+3Azk9D5MsH0qv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB102108

From: Frank Li <Frank.Li@nxp.com>


On Sun, 29 Nov 2026 16:07:36 +0100, Dario Binacchi wrote:
> Add boot phase properties to the resources needed during the boot
> process.
> 
> The i.Core MX8M Plus SoM and the C.TOUCH 2.0 carrier board need UART,
> watchdog, PMIC, GPIO and boot device access.
> 
> Tested on i.Core MX8M Plus FE C.TOUCH 2.0 with U-Boot v2027.01-rc3.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
      commit: be5acf8c8001779bc0ba0826849ba52cc25c9548

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
