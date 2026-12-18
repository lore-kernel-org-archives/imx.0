Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797558988;
	b=U4KRVBsSXu9YOpUMOqXLtST3eMXkgAoXkev7eKQIY6YEGgntKc41PraeQDHjhvDVo+dC
	 yN67DhZgRoVUSgKpQr6g7G+gztoO7qsak9Ls6WAhf4bKjAwpfSbLY64s0384sedynHr/p
	 MBby1QWa4IE1fFSj246UCKNSXbH8n8AzDbG1qbG202x7fGnGM6FbLZLBGUXKvNAUWtEaK
	 3kl8wPuTaVXKs6isyeZdxKIT+nc2beYN4J448Xsk9TPxFdovpNDYwz8KKVw6wryf3r5kl
	 a5a68zxZmop1pWRnR9hQaxtfI3GaE3SBHSBN1uB1N/WDSWy3ttspuwTC1LZSUdu9o6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558988;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=kQkeY2+XXkd47jQHXGLSeyedMom20Twph9ZDFWGo+js=;
	b=JBD/N8H35Rv7yjdyo0Gn+C2MebDiZJnAcMZi1Vc1Off6K0mZNhU+be/zaqR9xl7a4scZ
	 l5W8gvtCUkG1f+X3VvoZ/CixhSSdmXA+0XSWCbXvt+yFg/i2Kf1IE5ATANUysFEjwnlel
	 660VxTdJZ7WyDMLxGyCYL9bhJSfkbE7YnnPYdAIYj/HoJVj8akqSaXghQluFJ6yDxP0b8
	 NchnaBzTClMYCH908MZ6uTPX362sviSNyvru+d/yKSHrSf0AOB58tewqATj6a+JBYTtda
	 vL9bmvqTYn93NKlFpeLoY+UGhziA4kCy96H0pWhMuAqdQJNHZUL1q11c1tN8aZ/xM+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Xt3WRuxL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.60
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013060.outbound.protection.outlook.com [52.101.83.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226AA606A6A4
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 01:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226AA606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Xt3WRuxL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dPt3uyIAluLct0LRL6lVXYGwCr9HCcbvqynRj5ywP2j3xdxTNT0eL/oqEJVbGrMTNvQaEjEoSf5zNRWRKrAwfB2xr+g38b1eYrO0XLmVWoDtxZkbII4xSo8UE3tVsoK97O/nkD9uXbmxqaw4i1svWODfiLUk9rXNtP5TleABgJ71axvazBNdqXkwWerNJi48ay6WSC6In4Tfmv0kHbYCaTe64QX1Deaxa9xawIohX/LQISy2k1zTOmyKEGWoeDzRZoeq5ZtnZLX9HjIHfkXYv6viPvRwGnVQTzkdNhWPT0qZ64fBR3t65oKa5nQqVisQxssY+BhBgjshjeJqJYsZkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kQkeY2+XXkd47jQHXGLSeyedMom20Twph9ZDFWGo+js=;
 b=uAOuHmlIevpI7Cq679HhIAXBzN6hLtJzlycK/y6jRDC1C8yyrSLynOb7ybeihi/KZ2kd70AbR0SnJlDlMnZRmpYzzwXwDLmBI+QvPKF8WA3QRHTGkvduZXF07AHHORL2HJnKrYNrR4MwQcb7uZESHUZA53CXXoXr2wtyGFPXdNUGzyBHb8u803HAso4CV3wS3/1DT6uSHzUkGp1rA6qS7pGycfmlQQEKvxFUJnZagox595Ng9uuKpRXwxLTYIrRGReLRyCjx3s2WlIvrTJIpr5bmPVrE9DPDgaKz39+sQAxzuh7FcOSn87TpGoZ7PcQKCu5zvrrisDf/FvLCDoyPMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kQkeY2+XXkd47jQHXGLSeyedMom20Twph9ZDFWGo+js=;
 b=Xt3WRuxLbNbyZ8ysCNYo8y5C/c0BO+Aq3icTFdM6ufMWtqpqcgCdH1CVNvqYHxmr3p97AZ6rW4LihutZ8KdEOWDDENBp8A3m7aodQ/TfeRc+syepRaNOiOcjRYR6Lvyi95kagjAjFxyI/N+c5GwHSz8PdlEUGFOhOTihAaMeS4LmmfUhasy1GMEfc4WJkt4+Au8xRku3bXTRHid4wJmqaSCsoLymAuVsKeXDyqDdWaUPDvfvQQhcQLE4WI/PJ5ZnjqSGHDC9NF6eMdqDjN0gU6+JofmpHjTNIME7glLZ90nX8vnJ5BHioHf2pwaPACFtXViC+yxa/zSJeUWjEoVZCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by AS1PR04MB9239.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 01:56:05 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 01:56:05 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Fri, 18 Dec 2026 10:00:52 +0800
Subject: [PATCH v7 6/6] media: imx8-isi: Enable RAW10/12/14 output LSB
 alignment on i.MX952
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-isi_imx952_v6-v7-6-f745c3c4864d@oss.nxp.com>
References: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
In-Reply-To: <20261218-isi_imx952_v6-v7-0-f745c3c4864d@oss.nxp.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797559248; l=4092;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=EKSiTTYuAZYSYyzrmq3awTo64anI9PcUp4WnwWambO4=;
 b=Z0JRJQbdvdJzV5/Yo41/vN78VG0BLOWKprCIl51aYRoc+zPFYjkcqXYJwGqXf2JL0q4/d722w
 tnfqZlcWPwyAWgbvRBsAZEAh1ux9+/7qwQiZbLlTi6B2G7/13Bp1le7
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SI1PR02CA0054.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::13) To DB8PR04MB6667.eurprd04.prod.outlook.com
 (2603:10a6:10:10e::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|AS1PR04MB9239:EE_
X-MS-PublicTrafficType: Email
client-request-id: 74787f64-a8d7-49fe-a173-6368bc8e194a
request-id: 47794d65-ea00-40d6-26eb-08df5caa13c5
X-MS-Office365-Filtering-Correlation-Id: 47794d65-ea00-40d6-26eb-08df5caa13c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|7416014|18002099003|22082099003|921020|10067099003|261026121527099003|261026140227099003|261022105027099003|261022113327099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|56012099006|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	+mZdcDAOetPwfRr6WnBF0noQhAWtEPOSBZiQyHy3r+yg6m4VtSSkeEn07mU9bb9TrcMBUEPSl6qJA4LMxpXd1s3ObU6wFIjjiqRUVA+pVGa4DmtturareyzgMSECOLyqLzx05tUq94wFj6GL6INyr+bDBsyX96G4GBNSbaHxUraaNLSugsJIz8jwXpmJ2GRZ0zVBUO6lnRT3MRUGFfZzvt1xwBWCRzIe3Y5/4tHOYnOMtJ+N2/1Ul6IVDegiyG1Up9ebMKAruX41FTNNSx5yHkOv4B0boSe+tepViOl3NvBNRtnZ0IVzXht/vl2rUKULcUbNzii3ii18PhPKYDWz30ilnUSRAWF25B5esAj1pjhT4lQPC/Vv09cT6gzeRZWYNGJOBaLQ+ppI9eaYQ36xwhM/lnMVmjImvc2TPmOxd7M5gOq6dvtff6TxgrH1HbaZSRufp6+IQfkz6c8j5OwpX7SnyhXqOZ/LzDg9aUDGvr6Ec6QuoHSX4cY/IEXlmM6PJqaG/UJIsMYyEoUx9n4pUPffxLG50tthK78ghK54GTG13fj/UWgonJvT8WEmPgoi4KlTRB/+FINDsAVmXDASszbTKpuXqGHfll3XI64ee9qFQnQGg08fnqr1ckvalmnkKlsLF+sKYrMUNx/Z6yr0Mvhj8Z8ai2pICY5Y4eokNsmd/2vrSmREZfGiNK4wVq2E6FhnhjB6xFETVavOQD9lIQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(56012099006)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VGJaNmQxOUZjVXQwUHVkZ2JBSFZqU3h1RUNpcklXNW0xNS9ZUGFhYmJ2RkR2?=
 =?utf-8?B?dm5ZZmVtMEpuS2hpVUtrdjNyM2xscHJDS1cycWExSndmZkpKWWEvUmM0a01J?=
 =?utf-8?B?MVc2SVVoanhINXgydlZqVUdyL04zbmlvdkFxVW1WdVVuWnprR1FvdmFNbjBX?=
 =?utf-8?B?TDR2VDJLaGFXUXNoVFhjSk9qbC9PU2VLMFJDOVVuNlpxbFBFS01RVFNwcGFO?=
 =?utf-8?B?M05pYWo2MjcybE55cTRxY3Y5OWwzckxZS0VyVWlSNWpBc3MwVkhPRXVwNHcz?=
 =?utf-8?B?a0JqbjJINmlROVR2bXJBWlJYOEdJbjNDSUhBc2UzTHZFRWxBS090bkJ6U2tB?=
 =?utf-8?B?emMyYmU5UzY2ZWZKaW91UEpGZ3FRRjhkTlZOcGRneC9vOHUvUmRDMHZEMHBL?=
 =?utf-8?B?eGhEcGgySW5iN2ZpU0lrR05vVUNuWWh6aVBBdEZmRjA1MGdEazB3Z0VSVEdj?=
 =?utf-8?B?aDBFaFdMbDZ4Z3lqNWcxcDFLWFNHUms3Q1dVR3E0OVZMRWNJcVE3TVNTdFFh?=
 =?utf-8?B?ZHI4djd4ejBSU3o5VUo5TS9lOW1Fc2dzdktkd01kZkZ3TlEyTEZxc0MzOW9N?=
 =?utf-8?B?V0Z5RGlFUE9BQUZ1Z3V6MTAvTTFZdTIwMzJ4U1VGS3VwQlpNR0h1U2xZMXRP?=
 =?utf-8?B?bmlmamgzVEw2VGFveXI3d2YxaFg4OGh1RGoxUFc2VGZXZGI5cGVDNnlLOHhL?=
 =?utf-8?B?NTdqY0JsSFlXYjZwTXBHSk43aDFNMGpKbVlqaVRKaW1zNnRDSGVXd2VHVFRE?=
 =?utf-8?B?akttZzg5MUhuczlQb1BpTE9UbEtEdUxxQm1vR1hiMWk1S0RmeTYxUDQwbkZH?=
 =?utf-8?B?T3NneHhuR1lrL3FWMHZiaXZoVU5XVjFnZU16Zmh4Tmg0Z2ZRSUJ4RWRGaUNl?=
 =?utf-8?B?WHBNYlMvOGhUOXNkamkrTCtsVEcwaTVvQ2lSU3p6UmdNZFNHMXV4eWZ1WWRU?=
 =?utf-8?B?MUV2eStJdERDTm45WHMzd3p2Q2M2RXdXWnRHOGVWZG1jRVVtWnNKMTFRRElw?=
 =?utf-8?B?KzlwZEJka1N5emdsS1pLY3RxcFpvMjZsMWxJcFh0QVN0RTlWd3puVHZrTHFM?=
 =?utf-8?B?YXhqeVZuYzhwY1A0VFMyMTJSUWJRayt0dkZGWEUvRFRIWVRXMzN1OVI3WjJX?=
 =?utf-8?B?eWluOXhjdGFnV0ZQZGR1ZzRHcUZJalQ0bmpUMm4rNVYrc0pmbURKVjZodmty?=
 =?utf-8?B?Q25CcW13NWMyNnI4OFN0VUcrTmtFdnBTdVdLR2FtYzJYKzg1QW5ST2Y2MEQz?=
 =?utf-8?B?cWwvOGg0amNJTm10V09HVFRyOC85bUNjZDJVMGNqRFNqbEE4ZFR5S2x3ZWNy?=
 =?utf-8?B?bUNNeWtMQ1pTeUV2RWF6OHA5cGttQ09vMmtHUWZURVdiQXhRM21vVGx4S3pw?=
 =?utf-8?B?R3RpSmU4c3o1MDVZdW1DQWFmTTNwdEhIMnpsL0EybkpZWDJPWFRLaFRMZElH?=
 =?utf-8?B?Q0JCa1U0Y1ZRMjk2cFFTaS9NNWV3K25tRlI1azczYUdTSExjN3VCdUVBY3dr?=
 =?utf-8?B?QW8vUHZnbzFsN2hyOWw0YWxwRzk0MGJFSVlrN0NHQm1jR1RocUZ1cE1PQW1m?=
 =?utf-8?B?MU11blVkZ2tXQnFZR1VWLzJpN3RyNTlGTm9SVGRWbHFlVEdPL2FOVHB0THo3?=
 =?utf-8?B?R1A5WW1WR2dlY1NwTHhRb2RsVWxCUHlJcUFVMEVWNWk0Q243NjdEalkrLzI4?=
 =?utf-8?B?SGc0d0xRR3llVTdNaW9NM1IvU0tzV2NQUTUxamVCelorT2s2U2NTS0Z3ZnBt?=
 =?utf-8?B?eFN0Q2I2eDQvNVRQNHFUWHNNU2lyT3ZhL21telAyTVp0cFFaMGtGend6S0JC?=
 =?utf-8?B?eFo5QUxDR05MT0FMdmVmQi9aNFZSVkc0TTQxa1JRRm5DRC8xYXArYUcremlp?=
 =?utf-8?B?SGN6WUhJREw2czJvSGxyS2ZrYjBDZlJEYmR1VjYzY0Nya1R4aXVRZnVpUXlu?=
 =?utf-8?B?cmNrWXhwQ1l5aUE5bzJoV1dreDZrVkNkaW5LdjYvQ3phYy8rVFUvVVoya0Ez?=
 =?utf-8?B?cXZTTTB0OGttNFdnOEFjeGVjemN2SWJVUzlWZVFxQ2RxMGwzUFlhbm9UUlB0?=
 =?utf-8?B?Tyt1c3lKYkdFTFlSekhGQ1Mybm1uYzZWVjFOYVg3N0krUXlsVGdPb1A4dXZC?=
 =?utf-8?B?YlRKaHVYRERROCtNcFBjS2NCUDVMbTljZVl3cUZQMEl0WGFYT3R0dTlBbjRa?=
 =?utf-8?B?WlV6NUxVVHh0RmFiWjVPYm84MmFFRWMvTVZmSnRoZmJCclZHWXJreTljM2RF?=
 =?utf-8?B?TzArcDNUL2dublNzVVNWTDl1c1YzOGk1ZERzVW5sNk5ESFRrUGI2UWtvZXB1?=
 =?utf-8?B?TlBCSWw0bWtlT1UrWmNjdkUzcTlpbWRUTi9jYkxZQ0dSTW5kSGtNdVJKVVpy?=
 =?utf-8?Q?+fis2FaEqKZ+x22PZ31EXTmGjYPu9nKlz2GlQ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47794d65-ea00-40d6-26eb-08df5caa13c5
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:56:05.8258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OG/qJSpJO0+8fqWGrlSao9RSYvm1kM1yS3MgBEa3Bz2s+9cwbNV9ged5sxP/k7j05s1w3OxlC91sOCfHeo1Sjq0fXp9TjGm/IVaY2/xBqOHiVsBAl9xd01hlBDEhcDhK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9239

Before i.MX952, the ISI RAW10/12/14 output formats are always
MSB-aligned, which is not compatible with the V4L2 RAW format
definition that requires LSB alignment.

From i.MX952 onwards, the ISI introduces CHNL_CTRL_RAW_OUT_LSB_ALIGN
to select whether RAW10/12/14 outputs are MSB or LSB aligned. Enable
it so the driver produces correct V4L2-compatible LSB-aligned output.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v7:
- Restore this as a standalone RAW alignment patch.
- Use the renamed RAW output helper for RAW16 fallback (Laurent).

Changes in v4:
- Split RAW_IN_MSB_ALIGN into a separate preceding patch
- Split RAW format table and RAW14 changes into separate preceding patches
- Move isi_out_raw_shifted() to regs.h in the preceding workaround patch
- Rewrite commit message

Changes in v3:
- Use CHNL_IMG_CTRL_FORMAT_MASK instead of the removed per-platform format_mask (Laurent)
- Derive raw_out_lsb from the model field instead of dedicated platform data (Laurent)
- Clarify the CHNL_IMG_CTRL_FORMAT_RAW14 comment: the format is
  documented on i.MX{8ULP,91,93,95,952} but only used on i.MX952
- Update the mxc_isi_channel_set_output_format() comment wording
- Rewrite commit message
- Add Reviewed-by tag from Frank
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c  | 23 ++++++++++++++++++++--
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    |  1 +
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
index ddaf9b452663..eee59e36e6ca 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
@@ -303,6 +303,11 @@ static void mxc_isi_channel_set_panic_threshold(struct mxc_isi_pipe *pipe)
 	mxc_isi_write(pipe, CHNL_OUT_BUF_CTRL, val);
 }
 
+static bool isi_raw_out_lsb(const struct mxc_isi_pipe *pipe)
+{
+	return pipe->isi->pdata->model == MXC_ISI_IMX952;
+}
+
 static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
 					enum mxc_isi_input_id input,
 					unsigned int vc,
@@ -362,8 +367,18 @@ static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
 	 * that unconditionally aligns data to the MSB. Configure the ISI to
 	 * select MSB-aligned data.
 	 */
-	if (pipe->isi->pdata->model == MXC_ISI_IMX95)
+	if (pipe->isi->pdata->model == MXC_ISI_IMX95 ||
+	    pipe->isi->pdata->model == MXC_ISI_IMX952) {
 		val |= CHNL_CTRL_RAW_IN_MSB_ALIGN;
+	}
+
+	/*
+	 * Starting with i.MX952, the ISI can output RAW10/12/14 formats with
+	 * selectable alignment. Use LSB alignment to produce RAW formats that
+	 * match the V4L2 representation.
+	 */
+	if (isi_raw_out_lsb(pipe))
+		val |= CHNL_CTRL_RAW_OUT_LSB_ALIGN;
 
 	mxc_isi_write(pipe, CHNL_CTRL, val);
 
@@ -424,7 +439,11 @@ void mxc_isi_channel_set_output_format(struct mxc_isi_pipe *pipe,
 	/* set outbuf format */
 	dev_dbg(pipe->isi->dev, "output format %p4cc", &format->pixelformat);
 
-	fmt = isi_out_raw_default_msb(info->isi_out_format)
+	/*
+	 * Use RAW16 on older platforms to preserve the V4L2 RAW data layout.
+	 * i.MX952 and later can use native RAW10/12/14 formats directly.
+	 */
+	fmt = !isi_raw_out_lsb(pipe) && isi_out_raw_default_msb(info->isi_out_format)
 	    ? CHNL_IMG_CTRL_FORMAT_RAW16
 	    : info->isi_out_format;
 
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
index d8684bfd9ce2..62fa9bce9e4d 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
@@ -20,6 +20,7 @@
 #define CHNL_CTRL_CHAIN_BUF_NO_CHAIN				0
 #define CHNL_CTRL_CHAIN_BUF_2_CHAIN				1
 #define CHNL_CTRL_SW_RST					BIT(24)
+#define CHNL_CTRL_RAW_OUT_LSB_ALIGN				BIT(23)	/* i.MX952 */
 #define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95,952} */
 /*
  * CHNL_CTRL_BLANK_PXL: i.MX8{QM,QXP} only

-- 
2.34.1

