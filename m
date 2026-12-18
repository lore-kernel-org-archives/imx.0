Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580601;
	b=BdeCoMM7V39a2O7zzCrmW1mffxjEDT1i7ULvSvIi5lqJxQgzzv/Hcasl5A0DatWcDhNt
	 7UldB0gelxNmT5hRs4offO9dL2IeLAT4vazQdQb/NiTw5h/pv5YwF+WLsGbVtMoNf7hIm
	 uE9LTYIjI5dtxEMiquHjNbaW15dCJv0lBAMMPObsgeBoMhlWsYRYsBvOfIo3hb6LpBLqJ
	 mVBMARht4cqpb1QB2rfPyns05YNCz0m3yAS+OUl42NsP4nYHcS54b+d84ssVS/xahpAKi
	 vhVZv6LEQd7/pVULwCgEVluD/T3VDZUvmuTRHyL+sEVJnSkO/dSN1rf9i+wfyTETxkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580601;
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
	bh=pBLLbgJWSrvjPiyJz6gKKKIDyvHSvUuyeTK5NaQiIG8=;
	b=sK3o2tt0asce7OVOCNiTAiSzNxMwbIc50J8c74k86rQLHZ2VMlfBVLnvCUK72xUfroM2
	 h//Dy+pGynSxj9jPq5bN4KN4k9h67MEUWQTQWYZ5hrGT0YX/tlQjOrWtY4jACwIwuVYj7
	 x/YSK60gP//TgUwBkySKw9KYFm+D4sad0T8OakelrlnXHolxh6SysV9GujiwPEhHFYDMm
	 hrgJSIeY2iNviktoPljaxkJa7IoPxr0hUfaxOQOu/xn6AdVcrFBZU7oB78gBe++3Tz65H
	 bPa0pg6/wGgX1XipE6Kf657ku6WEVkqeG/fxYwN35c+PTAAmndW3m0oJucSimKX9rNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ss626XTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.35
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013035.outbound.protection.outlook.com [52.101.83.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A0A606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A0A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ss626XTj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ubVMTsa1hFP0yy0DXHQPOeXjgUfIXWLc3qE9IJsSOXMyz2vu3eJolwVMmfv9fGvCLS08QQ5wnxL+7PqdjovvT7jDuN1mcr8WgEMgUTUCcmN7bdVYzDp1/vcfm0OBhU/2cD2CuxZ0MdAAPgCyMjpoBekT9SqnOI4ChyzXChrvRAh4Q5H0bTHd7PHZnHeiVOpIrqOpsDX/12eYxAPc8ICD4igPLHPe2fePxqgJkjKQKJ4GhH/0H5iIb307vndtpCRypVqcpybv4td0g0KNXZ2RffD8Ec//MMVePyMkjyOYDqf1fSd0bXLZYBYxOSSn6eOuVGCZ7fo4nRnlBGf73bV1Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pBLLbgJWSrvjPiyJz6gKKKIDyvHSvUuyeTK5NaQiIG8=;
 b=pN8hfrPwkvDv9Op1CBKgIx/6pSc3arjCLv5jhnrliySuWzLaXYdMimeqPNfdJBdXfsWtEpmSFp67JV3Sgb7p5EzpppsgcMV6VAb9ld/8mCwrF5yj42ZH7HxmM6Viy8jSSHX85JJ9SQ+46lXYU6NR7cgTBu1Gi+WyQMf0GJbPNGNGiKQLJGGZyfYVu8gvOQB/w00lW434hrhgqh7siHrtMqV9hcQhwYX0Db7PoONN3DoFVTmTiwnqEdFrj17w90i8VZwIyQUaFzGhFu/npFrq5fCjiXqlYEGL+d51jSGVba0cd2Ykr0/CF9jV5ZWCTJjedObs/2py2ZGGZBiqUJkphg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pBLLbgJWSrvjPiyJz6gKKKIDyvHSvUuyeTK5NaQiIG8=;
 b=ss626XTj7r5x9jj3RhGiq1COqbaP/qErctbO8cuJtSevXDg7arNoweW1T6f4/hYaYKsIyZx3J7/IczE/UIBI45eGp9yuwEWGEVz5667Y1NqhfiDwlU89uA3iW06gpAkmANtl7ODhHlkzkG8WvQpv+wE2KQ6pnrAD5tiNYTLIzx67tVzEDSjiUsIfZjngWUtyEZpHOYTW5EqNq/sgWgc8/UA13oaB26ktHIXpVgyPJW1Cqjca0pSn38HpD2d4fZOt9Uks8FJmJut8W9mA6MhqZtU3k+T2S5YFPg7GFizIN4PsPEt69JIFfwZqwM6Jw0kb2j1R1sMGeExrVZJ1aU0bng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by GV2PR04MB766566.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:56:38 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 07:56:37 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Fri, 18 Dec 2026 15:59:03 +0800
Subject: [PATCH 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E
 connector
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-imx8-m2-v1-1-f7607dc37f5c@nxp.com>
References: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
In-Reply-To: <20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797580770; l=3381;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=zDY+j1o0e5j0iHGYQfQN2hK93NdPw5bt98tgtjoEnKA=;
 b=Sfl4dbfMs8znWFin6JB5pgJxJoQO9d0WSPI5kXof+1ZP3CPa5nDLiKFpIyM3tUsOmAKWTWhl3
 qlO3p1EdvCIDP1gJumQXComeud0gGLISAlXkTt2A7HbdufOJV5yIhgi
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2P153CA0039.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::8)
 To VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|GV2PR04MB766566:EE_
X-MS-PublicTrafficType: Email
client-request-id: fb505cb6-a729-4f39-a2f1-4321acc51a85
request-id: 09aaccc7-ba5f-488f-327b-08df5cdc718b
X-MS-Office365-Filtering-Correlation-Id: 09aaccc7-ba5f-488f-327b-08df5cdc718b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021135927099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	A0j0l2xmLvJrULLypWRS5j5n4DqnntmQrgGkLos3UG0uXzXfCgMO/vT80GLKqQmzCeF8ZprM5PkKh2A7NFqxqEY1PS9yg34GO88Jq9rvAR0F07Yuf8GdodLpHi69xXRolk3NFo0I500SAyi5vJCIJt3J+BdaJ/fFHxfZvWBVXgTXAyeNd85KR8wj5bbFDkoiugWOYSxERXwA/8ETv4QtBJSHqeZTZn8y1Ui+OWqUQvnzDNm/RH0yNWxyo3ALVp+uPdEk5iiAt4M1HZQgBCrlALaHl2P5c2OKAXv98NcABaJW/ZKk4MA+yazxsn6DNgPN80myFy6uY4EVgS0bSQfemGnV92CRsUpkZmryKD6sIPm2bgIdri3ZiezkdOKjkHwG5ACos/rPwZ1PbOpcqRc5c+j6eNoA+qPJGtMy+G3kOliUV3//Z5bDvgi5YuKkZF1kSV5j0GB0T1QbksmpCzxw5/0r327Wn/47Nw91Ud2TOlijLMrseZ+MgOqOj/A0vyyO1xceQI4mV9k/ts6rAQxE98QpUbE21PRvKweijPlLrZWZYwPrEsT/zec/h/tajBB2rYdLJqWyjFOIu0fkmxIw+Cg+h5UQRd4nuW4RjoXHkKYnKbIRaku01wD4gR0+nvPgEpsXOERjGz28Tn3qWEBghMq7mz6+K/SRDBcrTlcqogA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MFhKbGRPVEYveXlhU0dLbmhyZTdGWi9iQnpSWFlUTVlsa2VaNVVwRzRGdlF1?=
 =?utf-8?B?VlBaVnFCQ2pJMFFZTVFKRW5HR2dmWkUxUk1jQ1B6dzlGTlo0SnU4UGJoM09L?=
 =?utf-8?B?ZmdLazNGMXpJVEpicVcvMVZWaWpwQWdQOTdYbWZtSHByU2R3ZWFIeE5mVHhU?=
 =?utf-8?B?U0lnZU9TZU9sVmdIWFkxL25zSTd3Z2NGMXhyM29aS01pRmtYR1ltZTZyNFhP?=
 =?utf-8?B?c0xydWFxd1Q3amkwdWw3QjhlbUkrZEludG1nZjY5c2VaaS9HTDBsUlZUd2N1?=
 =?utf-8?B?d3Q4ak9jRk14amc1bUQ1S0ZyQy9rVHR2aG55UXVUa3RVT2s2eVhGK3J1UUJ4?=
 =?utf-8?B?OFBkK3dWTlNGUW9ydmdFM3hDUnJ3MVV3VU0rNys4N0VXYmJ2ME1zL0ZIeUQr?=
 =?utf-8?B?cGhUbStwWE50SEhodWQrNks0empaODZsOU40L1dKalRnN1B6ZEpiQlpXb0Vj?=
 =?utf-8?B?L0c2cWJCYmhDdEs1RjBBWndWY0RYM0N1Q2JSZjE0VUFXeWU5VlNhdHA1Y0lZ?=
 =?utf-8?B?Y0xERnorRFFaNnQ5WEpwV0V3SG1OYk9CV1ROUHM1TExsUGs2L3YxOUVlUENC?=
 =?utf-8?B?NjdXL1grK0FQV2U2clVuTkJFd2kxS0kwSHFQanRYdE9ISlhJSVJGcGxsMHY2?=
 =?utf-8?B?a3Z1dmZHcmZRQWNaY1c3emI5RDFwVWhNTmhxTTdNZno3UE82eW03UGpBQXJL?=
 =?utf-8?B?c0k2U1VMTUdxejNrcVM3bHcwNTdsWUp4MzArM0VPUUFzWXRVYWhMT3lYUTZH?=
 =?utf-8?B?Vm1KUFRBWW1TNWdwbURUN0phcTMycUZoNzFZMkZzVXZXdjg0cjVtWXZ5dlJV?=
 =?utf-8?B?cWs0aHc0cy9aUXljV0UwTEZua0s4SmNWMTNlT01qZUVtY3dnQkV6eTZtM1Ez?=
 =?utf-8?B?Mkpsd2RiSWliN0NDUnVZaGRvOVVJenZxQ214b094N1p2TUNpdEtRdDVXVFZl?=
 =?utf-8?B?cGJXNWZqVlR5ckNlR0RyTnhVQk5KK1c3NG82UW10L2ZERklZMUZzSW43bzFH?=
 =?utf-8?B?cXBVZTB4NVdURU5OSnRvYTVxeWF0OWhPeXF6MmtIT2V4RzNFV0gzaktKSzhF?=
 =?utf-8?B?U3NIL2d2SFpLWGxQOHJXZ2ZpSGxNYXkvZUU0eGRZWUVUZHUrTmVMUng4bDF6?=
 =?utf-8?B?Vlk5WFNIUlAya1AzZDJzMlBieElHU2lQZzJ1eEs5V01wN1NaQmJZZ2VYN2NO?=
 =?utf-8?B?Nm9BK0tWTVFiZUhwSFlObDFDV3crUHkyd3JpaWphZ3dzdWIzNXA2OXJpZkFp?=
 =?utf-8?B?T21BQndBL0IyemlCYzFPb3BXamw0ZUdiRmhhWUlxb1JHWUVuaTNiOTJKeTU3?=
 =?utf-8?B?eTk3SlhrcVVKdXpJQ3ZXMjhLYkovUGtnS0RYeE9EYjJQL1U1ME40ZjdKUmVO?=
 =?utf-8?B?MW8yUjdiYzE2S2ZMVklDbEgrQUNYcW5tU3hKQmJvdDR5amI1NmVBSWFNcy9s?=
 =?utf-8?B?WWJkQXhwL0Rzd3N0S1JRS2ZNUjNTVmo5eVp6TkhFcEJBYU41cDczcS9OaXVn?=
 =?utf-8?B?TExKUVl6MG01VDRIbWRNNTRMaG04MlU2WXdNUnZtbjFtY05nbkxYdlRWWmtI?=
 =?utf-8?B?aHVEbWNOaDJ4bEhEMVp1UnRBNWRsMHNjQTV0QzZWZU5yQ014c3FuNCtZNWtk?=
 =?utf-8?B?ZEVkN3d6SkR6TGVRYzJXZFFrd1dZSm9sZ0IrTWZycnNwa3FIY0xCd3N2dUJ4?=
 =?utf-8?B?OG5JVFAvODlyWHNNU0VHSUNUZnpRWEtvT0cwN1pzbDgzVzc0bWVaZWFIeS9l?=
 =?utf-8?B?TFg5WkxyaWdmSVl1bWttbWwvUC9xc2hCQi85c0pWTjZMblZCK3dJbjBLRFJz?=
 =?utf-8?B?SWdhZmN1ZFMrSGZhTkc5MXhISWNlNlRQQUxlTHV5OVc0K1FsNnh6MnVlTEts?=
 =?utf-8?B?SlRpeEdEVEgzYnNLSElsUnRmTXZvZFJxeUtSUHlwbnp2N1YrK3dDTDB5bndJ?=
 =?utf-8?B?UTZ5bUlNaFppYUp4TkZyU2ZoSnZKRXpLZTBmWEJidlZWeFFKRXlmbmVneGhW?=
 =?utf-8?B?WWE5b0Y0R0ZnSTM4QmdhWitIOHBRdG56L3g2d2VocGNYV201bXRQT2tGbU1K?=
 =?utf-8?B?dTkxODNxOGt2Q2hXK2lhaG40aEdab0pVN1dGblJTeUpIMUdoS0pNMFJLVE5K?=
 =?utf-8?B?TTl0WHNoR3h6bVdJU2V0RHdGUVRVSmg0TjFwTURnMHdPVEcrUlhqWHRZb3k5?=
 =?utf-8?B?aGZ0a0Q4THphOWJCcFlCNXJOQkh2RzFrSnRZRi9wcXY0L3RYdW1NNDJhZG5x?=
 =?utf-8?B?Mnc5NzZISTVOd3VYUk9UNGlCejZXSlB0czk3K3RSc1F3K2pIeEl2TVpOTFRS?=
 =?utf-8?B?ZkNyb3FTeXZGVzVneUFxNStOUzdySlBsMk5nNFZDR3FEbWdTTkM5dmN2Zkli?=
 =?utf-8?Q?lfeTUxkKFRQdUtEX2SwN6RJy069MS0DWJRPAC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09aaccc7-ba5f-488f-327b-08df5cdc718b
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:56:37.8902
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gWcWAGiibrjhWKPp07TbusaVy7/+Lc7pUmMPeEeaH9uMfpPf4uueyI/b614zklP6IUkMDt5j9CnRNGat/YgosVYx04latewfm2zW6+8+/ybESHD9bbF4ZeCRZ78kLss4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB766566

From: Sherry Sun <sherry.sun@nxp.com>

The i.MX8DXL-EVK has the PCIe M.2 Mechanical Key E connector to connect
wireless connectivity cards over PCIe and UART interfaces. Hence,
describe the connector node and link it with the PCIe b Root Port and
LPUART1 nodes through graph port/endpoint.

The M.2 Key E connector is powered by a 3.3V fixed regulator
(reg_audio_3v3), add a reg_3v3 label to avoid confusion.

The Bootloader like U-Boot doesn't enable PCIe for the i.MX8DXL-EVK, so
this change won't have any side effects.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx8dxl-evk.dts | 59 +++++++++++++++++++--------
 1 file changed, 42 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
index 71eff3efa6d3..d2dd83cd6000 100644
--- a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
@@ -42,6 +42,37 @@ memory@80000000 {
 		reg = <0x00000000 0x80000000 0 0x40000000>;
 	};
 
+	m2-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&reg_3v3>;
+		w-disable1-gpios = <&pca6416_1 13 GPIO_ACTIVE_LOW>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <0>;
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcieb_port0_ep>;
+				};
+			};
+
+			port@3 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <3>;
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&lpuart1_ep>;
+				};
+			};
+		};
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -182,15 +213,6 @@ mii_select: regulator-4 {
 		regulator-always-on;
 	};
 
-	reg_pcieb: regulator-pcieb {
-		compatible = "regulator-fixed";
-		regulator-max-microvolt = <3300000>;
-		regulator-min-microvolt = <3300000>;
-		regulator-name = "reg_pcieb";
-		gpio = <&pca6416_1 13 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
-	};
-
 	reg_audio_5v: regulator-audio-pwr {
 		compatible = "regulator-fixed";
 		regulator-name = "audio-5v";
@@ -200,7 +222,7 @@ reg_audio_5v: regulator-audio-pwr {
 		regulator-boot-on;
 	};
 
-	reg_audio_3v3: regulator-audio-3v3 {
+	reg_3v3: reg_audio_3v3: regulator-audio-3v3 {
 		compatible = "regulator-fixed";
 		regulator-name = "audio-3v3";
 		regulator-min-microvolt = <3300000>;
@@ -623,8 +645,10 @@ &lpuart1 {
 	pinctrl-0 = <&pinctrl_lpuart1>;
 	status = "okay";
 
-	bluetooth {
-		compatible = "nxp,88w8987-bt";
+	port {
+		lpuart1_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 
@@ -677,9 +701,6 @@ &pcie0 {
 	pinctrl-names = "default";
 	/* This property is deprecated, use reset-gpios from the Root Port node. */
 	reset-gpio = <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
-	/* This property is deprecated, use power supply from the Root Port node. */
-	vpcie-supply = <&reg_pcieb>;
-	vpcie3v3aux-supply = <&reg_pcieb>;
 	status = "okay";
 };
 
@@ -693,8 +714,12 @@ &pcie0_ep {
 
 &pcieb_port0 {
 	reset-gpios = <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
-	vpcie3v3-supply = <&reg_pcieb>;
-	vpcie3v3aux-supply = <&reg_pcieb>;
+
+	port {
+		pcieb_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
 };
 
 &sai0 {

-- 
2.50.1

