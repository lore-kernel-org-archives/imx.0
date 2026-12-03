Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796268343;
	b=frQCggL4ELjYva4knE1ROMiTb4REeC2rJw9JBcpoxtwArmp2jVF9+hM8qzU4z6VkLoOo
	 b1EtwD4XlgUEcJ5KGgQpMaUpvDIUjVpPRLQGNxA8FSMnwkQg7Fdk8HNmRxV6uvSpXm7wp
	 qxZqcq3eJwqhw/tk9aTzeChGyaKil/GAGdbZ3fHPCcXr57Mqz5TmQI2894oi8ayMTDTja
	 PYdhlvWJDvv0SWdrKNIZC/N2my1B6yw8QLIVQqGSxjqV+AWkYq0b+tt+FvnRWiM55zzAk
	 E2q2u0KI4jnUqB+kCdqE/UKeMtVSzfKQ6kEyXmQYietf2Hp6Dd/TUmGcsPB/E3OdfIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268343;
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
	bh=/uqhK0qrFyJu4P0G3c7WnJrBu+7attJuwbAR2l5wHvQ=;
	b=UsnfsBONt1zPOuvtoNJ0GY4X8S7fLxMwAVeAOTSGiy+vSgoeep4Qrr5hevki8Gn0bE26
	 VIya146tLsSylnqanD8SOzRBYK020njJ/zOpqMqxtG7+ae+otdJ74QcgqKY91gbpvm2l2
	 hfjWSHWQJJuU9e145QGyk53JXxfj6ksR6VvnAbtshaBVdHdjgGfKBIB3+4Kf0CM+2FGU3
	 uyrCjb5Ll7yebOWnLG+cY/zriK9jxLE6ihwIjRVuusRMeuk4KuPiRrwB8VUhb/hK80rYk
	 Y28NRwdsZHxxQ2h7wo6D09cnmrfze8yTco0pB0nw+t0RapkaED2pbzIjxZxWELZyicg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TNBWfvsA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.37
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013037.outbound.protection.outlook.com [52.101.83.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04D0606A339
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 03:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04D0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TNBWfvsA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gnpsau+8zR5I1yJK9iJtrGjlKDPsu7LpbZwJXRPxG0tKaDAYnC38WhQn/7aKanC/sx+mCcRZvy+zVm8tatYOWwzzfqGEzBR5WZaaO3QCOYmtxq5rxcMBlaBa6w+GYuqpfuVFz+KPvyZ9OBy2deIGXZJ4+/9CyvD0rWkut2KufGliiu8AkaHcXpSw5Iz7jRGYepCsKXy7qMHbE0BpHAP1QlIuUyl85umwPPHkvsiYa0JkDYRZEU7cT8qpHP4TTLpwhKKKVAixcgd+fD3d0rrDj+xMEnKebXFMqdR+ryDg5n4tvMKzEaELdfSjk/Cz8wwjKZdGE+mXAdg3HT+nLR75oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/uqhK0qrFyJu4P0G3c7WnJrBu+7attJuwbAR2l5wHvQ=;
 b=mogfqPAfk3ZsWO7kAKFIcQdNpA2sM5ZXb13rZ56DHMOSq0mWRVMXUEH6XadTSj8f0yPntSVs9e/LZoDbvf+5fxdI1dLTY4f1eJvxYfwkx7iIEJLSJDCFvIoiOiDWDNxLM+4VPMMC5RNMRUBkXjHS+wlSVvXxmYY53DlZqfeba123MSCRZvNIeQ3Y/hLud8QqeCe8CCkgzkwHouBYDmWtI9g3Y0TvNL5RLLYk8j4ele/UjQjUsJygzrzFEuCCzKAKPfrdEwXk1Un4J7IgDXjkJS5HvVMcP8jY6cYtK64HXtnp0XZTb4jWGDOcMmGJkuCntQgwBPvQskcW66b65e2MGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/uqhK0qrFyJu4P0G3c7WnJrBu+7attJuwbAR2l5wHvQ=;
 b=TNBWfvsAdobMS67gfnLTc0pyu9MkjsJfk53TYsqNr/JUj2dnnuD4VRgiZYgHZ7t+Jhjqa2td0M/P9XFFKvLuf5Neo8IPoJv/WzLfhN9vBrgIOjEHxgrHITXVLj1BtNZDxWMr/QlGgjSEQbb9ICDyDH24UotKchBLJM2dVUrv7s8qODZU6/XZ0WgxpPtmXxjGSa9egrdHM/iwJ6K1dM9uHT9hW9GkeY8GAcqnrMha638nRxHc100nrlzFFT72G7deuMsGoieIjyS6u4xbDpw7EBLM2BmSMrkoiVaL8k9PHDyivo4sL40lYzzVzh7ioEmFguSmQ9HdJTGWVSJCqFKHQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by MA9PR04MB215426.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 03:25:39 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:25:39 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Thu, 03 Dec 2026 11:29:55 +0800
Subject: [PATCH v6 2/5] media: imx8-isi: Exclude RAW10/12/14 output formats
 on i.MX95
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-isi_imx952_v6-v6-2-ec7be34825aa@oss.nxp.com>
References: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
In-Reply-To: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268633; l=8207;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=T5eQnYS8EJ/xfrbZr0dK8wFyvJ4tEGgFJIsuyvzWfPY=;
 b=bC85UpudbwqXVQ3gneE00lNwF/GKMHhOqfXrOJaidt/iJKm9fwNdP0IwqRiNTPepll1r1/INc
 LQ6ejZroMdkAsl67ApgL7b3o4De6RbUVSsvNl1RBEVPp0larXelhAcM
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SG2PR06CA0243.apcprd06.prod.outlook.com
 (2603:1096:4:c8::19) To DB8PR04MB6667.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|MA9PR04MB215426:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5c5d988d-174d-47fa-a87a-fdcdadc92b43
request-id: eb4d387c-44eb-4e33-e318-08df50ed1a6f
X-MS-Office365-Filtering-Correlation-Id: eb4d387c-44eb-4e33-e318-08df50ed1a6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|7416014|376014|921020|10067099003|56012099006|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	hhtvxauFdJgch3xbcWCxCUwNxpK1StaRoB//ua5+vXJddoHQs8Ql/uIPv7tOUjy1FWQJHlfr170frmTlJbBaLGva4uX629Bj7jyrIEPpiSusAfdF2CxtxhPJNtKjrvpCTtefRSJUPFIBcQPGSLRfxkqzNsHKIPHgXNavspiquU4ZWMokoE7pL3wLOMczMVBJNcUoiRSEMlCJK0OgDQM2aXFg4iyXGwwobCualM4dhA+efGHYmpttQuDUcbrfWKaKorkrLRnJbBHdsLHN5X4RyUaqfhz2hFIHPKQXUm9IS+Z25EwIA27gvGkYEaYMRL8HE/ovlEGvRhGKeWK72h3C1L7jC/nH3h86kk9/jF6bAnYHSBnePAJn2kE7FNg1h7rpPYDeOhCAuPJ8X+NB3Kg7D1x16XZag6cY3LlFqFw/8CEPbCEhfFljl1pXSe6WStih59vNjil3CSbXFE71F6Kq9cK3cX2w8GrG8aFFMRBHQsLeU39pazd3iY1Yl+veNFiCZUG8JKQecPe6T1idTeBuCxdK+tVFXK/nt/OBNdVu5MijcfiR2Hxwu+yXcZGaqjtwSWWnj7TJVbl7y87EP4OBzjhG4ma8RPGRKmqvWCoWITOLuGasmZhlT3j85HFhLp9E2jyb2Hvr6BBZQgtPNXMkIjSSlsPeVXoPtWsfSjEPZdzYpBna+mDOwyaY8ifXD8iyLMjpFezKPFLIsRpwW70FUA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(7416014)(376014)(921020)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dEpHK1ZNKzNJL1diMGtxd1ZwWDdYVE0yQ2hGODVCdkx1MVNQb2RGenNYT3Rx?=
 =?utf-8?B?QUxiNVdpNDQ5anVLdUlOVkJFNEovTWdFWVRwTHpXb3lRZlBneTVCbVdncGR4?=
 =?utf-8?B?R1dOeVAvRTBUZnlJTDJXSGl6Q01WMjZVdldIVUxoSVRncGJ6bFZEQ0MzODlu?=
 =?utf-8?B?cFlTY1NmNFBPSHpyTFpKbk9SOTFrRlJHY29jbTZGelJBTEJTL2hFV3FkdkVS?=
 =?utf-8?B?MFhNeWUwQW9VVEtPSEhTQVd1TzEyM1JFRVZFQklOdE9jeHc2NzZydG12YlBt?=
 =?utf-8?B?b1FXYnlNVFdybnJnWDJOKzMyMDNrNmdUQVFiV3hVOTludnpuUFMzWEtJRUtG?=
 =?utf-8?B?M2NjTnY4c0YxOUhxUmNjYzZyajNvdy9nbkh1bkQ0VXUyMVJmVGlickpDbW9o?=
 =?utf-8?B?MjZPRnJ5TGZZTnNDM1lCU25OOExKcGViNm54S1ZIY2dNeHBieEpvL0lBZ1lm?=
 =?utf-8?B?NEZXcTQxNDlJYVNkcVdvR3pFMzYyL0UzOTNpdFpqcWdCSGxZMWFyaVZ6YWk3?=
 =?utf-8?B?aTIzckRuN3FRb1ppMWNMYUVJTkpXUGlrV3NHOFRUcHAwM1VXRlJyTVpyWVFK?=
 =?utf-8?B?b3F3NTRhRlZmNUNYRFVkd0VZblFOaS9EeTZGZmdCcEpWVS9YUHZ6c1Q3aWFH?=
 =?utf-8?B?eDF0N3g5UDMwVDUzUDJGb05pdnpSdlFCNzRPTnlVMGhremUrODVVYzQxK0FM?=
 =?utf-8?B?ZW5YdldoNzFQNjV6UHB2NTRXdUJZNW1hWFZSRGo2S1BDREF0d0g4RFZ4Unkv?=
 =?utf-8?B?V2tJQkpuRkpmdHJLKzE3aHJwY0tLdUlwcHJXR1NaM1V3Q203WTZodXFWcVdF?=
 =?utf-8?B?OEpHLzdaSkxmTFY2SWRMdjZWa2pDcy9sWXhiNUxLOHQ0Y3ZxaHc2SEFHTFc0?=
 =?utf-8?B?YjZsU0lYSThSMUFEeTMxZXB3cGZKdERORWRNZFVQUFA3bXVvclZyUG5LT1c0?=
 =?utf-8?B?WUdnbW9aUXJuR0tPMFJCME54MndWT1dWT1dQWUE1RXZvL1FibGhVOGVCL3JJ?=
 =?utf-8?B?Nk1YZXd4YjAreituK1NJdkNSRGxZL2kzWUNXUi95aFZyYzNrdSsyVDZiZlJQ?=
 =?utf-8?B?RVF6V3lZYW5KbkkwOXlKL2RqZ0txVWtaYTB4UzhKWk5UeFBJZFg1bnlHN0VB?=
 =?utf-8?B?R0wvR3A2ZjVZN3Z0eEpGcytqOGpseGdNUm01aU14Q29uSnI5Y2hTNXZ2eW1G?=
 =?utf-8?B?aldEQnQxRTBia3NLa0swRldUZVNhbXBQdGlMWVZ1dWo5b2grY29TQmx0VXZs?=
 =?utf-8?B?c0wrdWZlY1l0OXp5ajBPWlc1K21PRmo1SERWV3FDSGpMdit6VW8ycTVsSElw?=
 =?utf-8?B?a21KcXJwYXR2aUhCc3pCMi9PQXp5Q0F2T0NQamc3T3oyWWY3MlB1TVREaXdW?=
 =?utf-8?B?ZEFoS0dwZVRoNFBXb3QzYklXMUZleHNXRTUwL3FRZVFobEs4bTNCV0sxWjhr?=
 =?utf-8?B?V2RYNjNlSWtwRGVMd0pUemtEK2ZzYnF2S3JSK0Z0S0RDWGlmYk12UXJZMitx?=
 =?utf-8?B?MGZ1VFd0TFZuLzd0TW1SWFo4bis1aVYrLzNyMDVqcXVNYWlLSmtjV1RvemNU?=
 =?utf-8?B?aktKWGZidHRBYVhJZUNyNkN2b1o0SkVrRHlnSDErYmNuYmdiRVNTOERnbU81?=
 =?utf-8?B?Qk1RZysvUGRqMmVMTTcyaTBiZUFWMG80bkdoK0tNLzhvOWpGRWZrUmtvVWZZ?=
 =?utf-8?B?ZDVFOGFBQk5RODZBSGJoQmhDeU9OMlJEWStFQmNra1dDZitKYUJZYXVueE9o?=
 =?utf-8?B?d08wd1hzMXFnL3FucWZjd09vUHdROHhqaElTVUVvOGZheDR3Qk5rUXBwZW1q?=
 =?utf-8?B?bXdUTFZ1bFZLQmFKSTRYbFdoZ0Q4cEJwWWxOWXNIR0x4YTk3bERDMUl5SUpt?=
 =?utf-8?B?cHJhSFVXWUtkR1I0TEdYNjc4MFhhOEwyeUVHTGtCMGlia2w4TEVmMExadmpz?=
 =?utf-8?B?bzVSRWJFNHJJaklVQ3RNalU5R0tJZXJtNDBnNDZKVHVUb0RwNjNTMU5NNGs0?=
 =?utf-8?B?T2hKSzZpOW5ZS0srcmFDMjBpVXpnYlpZRXFhWW5oQmtxQXZFQTd2OHhZS21W?=
 =?utf-8?B?WGRveDJ4aS85RmhuOUJjSkd4N3ZvVG03dUNqTmUrNGRTSGRXUVE2ZGNvRDRN?=
 =?utf-8?B?U0NkTTl5RjQzelEzVXArcGZXVGdQN1hOeXFiUG1QODdTL0tFc294aE1LOXR1?=
 =?utf-8?B?MWF5VlZMODVFWjAxTWVuSzhidDNHRVNtaWNJTkxBQ1dibkV5M21FZ0ExUzhC?=
 =?utf-8?B?N3EwWFRud3FMUFZualNTK1dKOXYydXFJcStUd3RYTkxoMXlwZFR3S2tRcWhH?=
 =?utf-8?B?S0FIQnZXT2g5VUpFcUdubkZVV2hGRzlZSGtRdHZjT3ZONUJQZTNNMVg5Q3VI?=
 =?utf-8?Q?Tb7jCwQ/nWSYJEMweAM6JS75IYg2OIGfv6oRz?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb4d387c-44eb-4e33-e318-08df50ed1a6f
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:25:39.1781
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tfwa6WXwhkBnQM98StGd+/iAKp9rbyZw6o9iqDjX18oJEGAUsnmoBaKpe9WIegf3HSi36LtXgR2a+3bReZadcTlQhPuZv/bbX/gXMK4TgrB0OkqBhH6UnqWKS8eD333+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB215426

On i.MX95, the Pixel Link provides MSB-aligned RAW data to the ISI.

The ISI can left-align RAW samples further when using RAW10/12/14
output modes, but it has no capability to shift samples right.

As a result, neither the RAW10/12/14 output modes nor the RAW16
passthrough can produce the LSB-aligned RAW10/12/14 formats required
by the V4L2 API.

Exclude RAW10/12/14 formats from format enumeration on i.MX95.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v6:
- Pass struct mxc_isi_pipe to format lookup helpers instead of pdata (Laurent).
- Remove the NULL special case for M2M format enumeration and use the
  actual pipe context (Laurent).
- Rename the format filtering helper to use positive logic (Laurent).
- Clarify in the commit message that i.MX95 cannot produce V4L2 RAW
  10/12/14 formats because the hardware cannot shift MSB-aligned RAW
  data to LSB alignment (Laurent).

Changes in v4:
- New patch
---
 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  6 ++--
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c |  3 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    | 10 +++---
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 41 ++++++++++++++++++----
 4 files changed, 46 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
index a30633a7e2e9..c5cceff67dd6 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.h
@@ -320,9 +320,11 @@ mxc_isi_bus_format_by_code(u32 code, unsigned int pad);
 const struct mxc_isi_bus_format_info *
 mxc_isi_bus_format_by_index(unsigned int index, unsigned int pad);
 const struct mxc_isi_format_info *
-mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type);
+mxc_isi_format_by_fourcc(const struct mxc_isi_pipe *pipe, u32 fourcc,
+			 enum mxc_isi_video_type type);
 const struct mxc_isi_format_info *
-mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type);
+mxc_isi_format_enum(const struct mxc_isi_pipe *pipe,
+		    const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type);
 const struct mxc_isi_format_info *
 mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix,
 		   enum mxc_isi_video_type type);
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 1178947bb548..3e0c0b97b6a8 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -487,12 +487,13 @@ static int mxc_isi_m2m_querycap(struct file *file, void *fh,
 static int mxc_isi_m2m_enum_fmt_vid(struct file *file, void *fh,
 				    struct v4l2_fmtdesc *f)
 {
+	struct mxc_isi_m2m *m2m = video_drvdata(file);
 	const enum mxc_isi_video_type type =
 		f->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE ?
 		MXC_ISI_VIDEO_M2M_OUT : MXC_ISI_VIDEO_M2M_CAP;
 	const struct mxc_isi_format_info *info;
 
-	info = mxc_isi_format_enum(f, type);
+	info = mxc_isi_format_enum(m2m->pipe, f, type);
 	if (!info)
 		return -EINVAL;
 
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
index 5f66b7c9cd1c..bd46997f889d 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
@@ -424,11 +424,11 @@
 #define CHNL_IN_BUF_XTND_ADDR					0x00b8
 
 /*
- * The ISI shifts the 10-bit and 12-bit RAW formats left by 6 and 4 bits when
- * using CHNL_IMG_CTRL_FORMAT_RAW10 or CHNL_IMG_CTRL_FORMAT_RAW12 respectively,
- * to align the bits to the left and pad with zeros in the LSBs. The
- * corresponding V4L2 formats are however right-aligned, so
- * CHNL_IMG_CTRL_FORMAT_RAW16 must be used to avoid the left shift.
+ * The ISI shifts the 10/12/14-bit RAW formats left to MSB-align the output.
+ * On platforms where the Pixel Link provides LSB-aligned data, the RAW16
+ * passthrough must be used instead to preserve LSB alignment. On platforms
+ * where the Pixel Link provides MSB-aligned data (i.MX95), these formats
+ * cannot produce correct V4L2-compatible output and must be excluded.
  */
 static inline bool isi_out_raw_shifted(u32 format)
 {
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index ca8fe8782af8..a919fac58a3d 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -458,14 +458,35 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 	}
 };
 
+/*
+ * On i.MX95, the Pixel Link provides MSB-aligned RAW data, so neither the
+ * RAW16 passthrough nor the native RAW10/12/14 output formats can produce
+ * correct V4L2-compatible LSB-aligned output. Exclude these formats.
+ */
+static bool
+mxc_isi_format_supported(const struct mxc_isi_pipe *pipe,
+			 const struct mxc_isi_format_info *fmt)
+{
+	if (pipe->isi->pdata->model == MXC_ISI_IMX95 &&
+	    isi_out_raw_shifted(fmt->isi_out_format))
+		return false;
+
+	return true;
+}
+
 const struct mxc_isi_format_info *
-mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type)
+mxc_isi_format_by_fourcc(const struct mxc_isi_pipe *pipe, u32 fourcc,
+			 enum mxc_isi_video_type type)
 {
 	unsigned int i;
 
 	for (i = 0; i < ARRAY_SIZE(mxc_isi_formats); i++) {
 		const struct mxc_isi_format_info *fmt = &mxc_isi_formats[i];
 
+		/* Skip formats unsupported by the platform. */
+		if (!mxc_isi_format_supported(pipe, fmt))
+			continue;
+
 		if (fmt->fourcc == fourcc && fmt->type & type)
 			return fmt;
 	}
@@ -474,7 +495,8 @@ mxc_isi_format_by_fourcc(u32 fourcc, enum mxc_isi_video_type type)
 }
 
 const struct mxc_isi_format_info *
-mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
+mxc_isi_format_enum(const struct mxc_isi_pipe *pipe,
+		    const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
 {
 	unsigned int index = f->index;
 	unsigned int i;
@@ -482,6 +504,10 @@ mxc_isi_format_enum(const struct v4l2_fmtdesc *f, enum mxc_isi_video_type type)
 	for (i = 0; i < ARRAY_SIZE(mxc_isi_formats); i++) {
 		const struct mxc_isi_format_info *fmt = &mxc_isi_formats[i];
 
+		/* Skip formats unsupported by the platform. */
+		if (!mxc_isi_format_supported(pipe, fmt))
+			continue;
+
 		if (f->mbus_code && fmt->mbus_code != f->mbus_code)
 			continue;
 
@@ -509,7 +535,7 @@ mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix
 		  ? MXC_ISI_MAX_WIDTH_UNCHAINED
 		  : MXC_ISI_MAX_WIDTH_CHAINED;
 
-	fmt = mxc_isi_format_by_fourcc(pix->pixelformat, type);
+	fmt = mxc_isi_format_by_fourcc(pipe, pix->pixelformat, type);
 	if (!fmt)
 		fmt = &mxc_isi_formats[0];
 
@@ -803,7 +829,8 @@ static int mxc_isi_video_validate_format(struct mxc_isi_video *video)
 
 	state = v4l2_subdev_lock_and_get_active_state(sd);
 
-	info = mxc_isi_format_by_fourcc(video->pix.pixelformat,
+	info = mxc_isi_format_by_fourcc(video->pipe,
+					video->pix.pixelformat,
 					MXC_ISI_VIDEO_CAP);
 	format = v4l2_subdev_state_get_format(state, MXC_ISI_PIPE_PAD_SOURCE);
 
@@ -1222,9 +1249,10 @@ static int mxc_isi_video_querycap(struct file *file, void *priv,
 static int mxc_isi_video_enum_fmt(struct file *file, void *priv,
 				  struct v4l2_fmtdesc *f)
 {
+	struct mxc_isi_video *video = video_drvdata(file);
 	const struct mxc_isi_format_info *fmt;
 
-	fmt = mxc_isi_format_enum(f, MXC_ISI_VIDEO_CAP);
+	fmt = mxc_isi_format_enum(video->pipe, f, MXC_ISI_VIDEO_CAP);
 	if (!fmt)
 		return -EINVAL;
 
@@ -1281,7 +1309,8 @@ static int mxc_isi_video_enum_framesizes(struct file *file, void *priv,
 	if (fsize->index)
 		return -EINVAL;
 
-	info = mxc_isi_format_by_fourcc(fsize->pixel_format, MXC_ISI_VIDEO_CAP);
+	info = mxc_isi_format_by_fourcc(video->pipe, fsize->pixel_format,
+					MXC_ISI_VIDEO_CAP);
 	if (!info)
 		return -EINVAL;
 

-- 
2.34.1

