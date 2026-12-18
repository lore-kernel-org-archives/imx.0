Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797558958;
	b=c/suIADAVDGHYPmfSj2EWux8UtKsJE2aBfntvbsM+6r1A2alwbgO3fJVafRlXrRREpl2
	 OCxUfpXn4HALFaZT3+m7ErBOPoIwAoTXxtPGIWaN1h1PW/X7A6Txla/zX4LiArcl13yyU
	 tiitCusM8hOcqiNoAjzb4iyOMTd92qUgYt3Q4v8lZJcPpM6BCcwNz95OfYPkX/iDiEeDp
	 oVE8dykdRxXTVshdXKZW6sBLZqZ6NR5PmaoMsOZijOFDmGICbU7jNmKlC+0YmcKMvrcTO
	 3HWtthaorlSMRmO3dmEd2IDBHu8hS7hpLR2vKafdO6Eo940PVs6aYFvd0p1reQc2R8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558958;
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
	bh=uVgCD/g+vxKKIKywtDNm/X1sosQg2B5HwQgIkq+yIYI=;
	b=T/F0Rz8Ny3uXyqYGdtxpcSeCvOofnygaJrBgrcyL4Li3Mad679SzoqeJKX+BGcsPYbAp
	 MzjEPdSPPv98DB1djYUcv4hnJOiadwuvVk0z533q8bjzKFVy8T7Y6Z6S9WAx4NE3/r6V9
	 J2KXU8Skn5+rrPy6M37FNqiAkxKKr1Rf37ZMHpsBbktYhjDPq/rGpTUKQpIdeeZgCxQ1u
	 1BKtNNsKvmyFDSQXrr7xxaKNLcOyZ9u/GXbAwlMLlTTfcUWg6Y/NK47F9sKBmwn+gMrJO
	 CKVKotN8i6eT77FM1Mi8cz8urGK4A/VgCw+HX1lfftBabkABfOTug8iVY6IKRnxguCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LNOBzFoU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.61
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013061.outbound.protection.outlook.com [52.101.72.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73747606A6A8
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 01:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73747606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LNOBzFoU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Voxb/osTTOAsiboMn8TnJe/dOEGsTdq9YcIOsDISqJI6XAcnZ9mnx8r6U2J8itGNHkcXZVXFjrBgotEt9bOdyWAHp+Y6qSdT8s+36YtlDPTtL+NVGs33fAC5DfeJeXE4JzmCnI8ZPJmG5UfdpB6CdK0LAnnUUkdS7xD7oYKQLj3tIHyNtxgG8/N2ckDfmPERi0vO0WPjbC0AveMAZcMF8v2Z0vtqBhw6vVs88B5rrYJN23j5kdXAXniNUlP7GIXRh6HMRy5A77kbQT6cNhjS6zoNCg2l+Svyd3OB71KhwMAkbZSmvXy1UWWsBOKlCk4OB3OhLTM9Zwv0Qzkn4UyK7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uVgCD/g+vxKKIKywtDNm/X1sosQg2B5HwQgIkq+yIYI=;
 b=Wj5RZjaDSraXB6HUuwhkFoW1rQpEBq/v3rfv/IKD0MObKEzaxDx1jVco9Io5WPrFd08I8BevTNsQscB/RtuZApmWDyFoNcOuw95MIMc+7a2M17SL9VI7OYfvkmU4kqSIC8E+lH7GekoWxIt1+zspuLYtpogq5RipPTYpAPrcNbJSjZHp4tBFVJflaI0oNTqrQEK9fievE3Mh0SFcLPA7kX3mOOCmIDYfGGeQCODhOTAC5B9rCpg1zGyGob9OBB2WZQd0Rmm9Jvptq4SEzhNe7zckC88vI6zvm+99qd21dZ49c8HMhs/nc5vN3HC4DvdwK9FfY3I2iWXapAyYAjRFOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uVgCD/g+vxKKIKywtDNm/X1sosQg2B5HwQgIkq+yIYI=;
 b=LNOBzFoUZN1V4f6WzAk9PvBnE4+73CueMZvi6dIkFwfXsAVsoc2uUKkhKYFlWO8zvS4krKyX3xR/K0ifZl1Cyed3JKu7omUYzCgpU5GSlx2/a+qGHXqWZxPGz5w77jOMzRVqGNC8mV9hVGNClGgq36DsVcrepwkWzvfCS0wQThmziLGIXf9/qwSDAxIGBQZoscz8kq7O31ac179wzYEXre2tIaHvTIRYSDAYTFhnhdlhuWOoRnLnhbemw3SlAN1kqYdiEQrzAu7Ro/HMCNiFPebA/QQ56MXlbMWDpqu9/5a++ONmt2t6VMFi3yvg+gsyPjwQvXgTBH1mXgmmbsNsPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by AM9PR04MB8825.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 01:55:54 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 01:55:54 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Fri, 18 Dec 2026 10:00:50 +0800
Subject: [PATCH v7 4/6] media: dt-bindings: nxp,imx8-isi: Add i.MX952 ISI
 compatible string
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-isi_imx952_v6-v7-4-f745c3c4864d@oss.nxp.com>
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
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797559248; l=1620;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=hM7YNo+QahG2i8+Ibiv45XBkWtXGy+XAQaAAxvA2TIE=;
 b=/4vR0l45OvGoyZF22WdjyByfykpdEOwRj1dkiNg0Zvq4REvxGJLV5d/uuEAChDdeIbIN8HFeR
 DfwvbOsEPwFAEdgSHYNsQ8yMwqDxB8MA/b/0jKYl+kmvzUDqEIUPyyb
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SIAPR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:289::21) To DB8PR04MB6667.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|AM9PR04MB8825:EE_
X-MS-PublicTrafficType: Email
client-request-id: 46e5d2f5-d551-42cb-81a0-ac0768ea3959
request-id: 5b78f4a0-7dec-4042-fac5-08df5caa0cf4
X-MS-Office365-Filtering-Correlation-Id: 5b78f4a0-7dec-4042-fac5-08df5caa0cf4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|19092799006|1800799024|56012099006|11063799006|261009223027099003|921020|22082099003|18002099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Z43z1H/pgpMEyaZ7h0KVJhTvgMKnbk3QtKiMybUJlnS2GMJFeQdFiTd4MJFS5vbSh4Q7R0WlUmSolOS4p2cM5TUIfe1wtb/sTsKjqFSP84Mko64qZDbInEE3M8L3nUmu8Loj5eCGyFthBPVluFCfAhZeAahPLwYgSmyt/jJ08BXMplcib8VNzsuN/KAotK9QL3fatFl49at0CG2UaDb8JpHe8yz6fMTL0wShJ8TYDmX4C/vILJ8sr5lJ8MEH2vNjXj53KwGI+EGFcgimKY+R1VnDsAeJ0Gtf5cKn/eKl40rt/VGUqVn4iqxo+kmlLNGzU1mC3U6hvwttJueXcRardcp3KpCbaCssvd0G2YpMGo0GDCzdR14W5JrRU9lYzXT52UgyljscJXDxR/3uw5BW96qb+y/t6e83NfxvbrtznxjNoToFtU6388gOo14tpIpGR2WhO4Ii2H7F4plWVmsyZYMh/PN1nIZtzpuyCFFMsAXHnSZojWfcI5rjYHqMQ2rOP4WR45wog+urTKYZaZmy4xnzjChk/A3QU0jXBdv7J7SS49BDKSxTmwuHVUnFfvM4kXsWsodaPYV9ww0JK+VPZ0CsEGURVLQ+UK7KS6h7lxWArjXE9zR9rsbpJ5rGmaf5z1vyKGEujexjE9Bc8Ru/kHa9OqRjJAyrqNwd4eMMNZJ3o0Hg9pMauDBMftb0szNKMdbd3Ho6p63HpzFoh6fD5Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(19092799006)(1800799024)(56012099006)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OUYvaUkrNllPNWEyZTJDZlFpTjZ1UGVSMXFxbWhoYjJsU3lENlZQT1BsRUo4?=
 =?utf-8?B?SDZ6M3VVb2JVeTNoRDBSbkp0VFdKTVN1N2I2YStHOGFtd1M2bndBWlVqb2ZP?=
 =?utf-8?B?SFgzRHFkQVY3aG9nWE9QYUZxeXp3c25BdSticmNUQitKdFNiK0s1RTZvSFl0?=
 =?utf-8?B?amdJVzgzVXY0OEhRTDd0am12cHVmVXhqWlVrOGxhaHdDYjgveVgzTnIrdExx?=
 =?utf-8?B?UzZHLzNqQTZXODRiVkh4ejlvK0pxb05EVEY1NVFwTDJSb29GTHdpS09xSWh6?=
 =?utf-8?B?MDJiRkxQTitFWHhFeEtCK0ZkZzRaUk1tQWxDYzZCM1RGTWllWnduNzVpNGNa?=
 =?utf-8?B?M1ZMVmluUWMrUGtEVU5RM3dMZ1B1ZVBCcGNFRHZWaGdlVEQ2RGFLWXN0ejMz?=
 =?utf-8?B?a3p6ckhtZDUvYW5VejZldnQ5RkZwODYzTk8zMHBNeHA0UkxUclFaaXdtZDdv?=
 =?utf-8?B?V1RhS3U1V3g0cThKSUk3amgxeXF3ZmdWVUlkUFBkSHNoYlBIQy9LaE01eWdH?=
 =?utf-8?B?SXlGa3hNb0NpM1ZYdDJHblNFdVhteTBJYWxIUkRVV2ZncEtDdHV3WWhIZit0?=
 =?utf-8?B?VzFOUHFzbTVPYTJGY1N0d2diVWRlZU5UMEtRUTNzazlSWks5MU93VDJiTnlU?=
 =?utf-8?B?MytFaVk4dzRNUzQydnlEbEtMTm1BWDZjR0x1VERYR0hGRTdaSmZ5bHJzRHBx?=
 =?utf-8?B?eVg3SGV0a0pua0ZDakxCcUFVOGY0M093ZTM0QUxPN3h6dVBZTVZIVmlEbXBo?=
 =?utf-8?B?K2VqeXE2dmI2clprRHhHYzYwWnNxejhYc0M2Rk1MWWFNL2VhS0ZqOWF1OUYw?=
 =?utf-8?B?VXJJWE9yRHRCQXJzaG5aYmxDSko3VUxnZXJZUEk2UzF5b2prYk9EZmNteC9R?=
 =?utf-8?B?U29uckNQWlVzR2JaOXN0ODJpZVlOT29ObXhKYXVVL0x1cVE5OGZsaFkyb1BQ?=
 =?utf-8?B?UmlkS2VVT3R6WngvVVRHQ1VNZmFNL0laTTNOb2M3bmEzUU9YdldlZGF0OENs?=
 =?utf-8?B?V05sNUtYN1U5NGFKVHNrMCtKZlRXdXFPUjdrRGp5YnNOTVlHT1pPV1I2WVh3?=
 =?utf-8?B?VUU0Rm1rdm9EYVVDMkluaFNFZFhMekowWXNJTkEzVm9mWWlSZWtKb011VjZw?=
 =?utf-8?B?UHRxRUdCUXRLSnQ4TGpEZFRCc25XbDZ4ejNNbDYzT2pDSHNSUFM5UWhsU2RC?=
 =?utf-8?B?eW9MMThVYmRPTXBKZDFLanliVnRTTm1FeVVEOWQ1b1B3RE1zOVZub2F4OWVT?=
 =?utf-8?B?bUpyY2VsWmRJOGYwSUROZXJnSWwwQk4zV1Q2R29LSG5zSnNEdEtQcVFmQnlz?=
 =?utf-8?B?WXhBY251cTFJVVMyenRNY01XQkpEaERRc1YyUUFHZmoyTmZ2RFJVQXVQanov?=
 =?utf-8?B?c0VTN1QwL3I3M29qdVZDdWZnS1EyWXR6bGhFNDJDMjd6VFIxSzNCK1pJU2hl?=
 =?utf-8?B?Ni9QYldUbEZjM20xSXRoTjNYdHFsdjdtVU5mV2gvLytLS1F1dWhxSVJyLzBu?=
 =?utf-8?B?eW5FR0dsZXdUaitGT1ZYeUJjQTJuL3JyM0lPSVJyMnN6S09SN2s2K1pKYjUv?=
 =?utf-8?B?YkFlNHVCbjF0VWw3Yi8vRnBPckJQSzI5VEJYVXlNR3puN20zeVFjeXFiRExs?=
 =?utf-8?B?WGtMUm9UL2RFNGxhazNzWkU1ZGpLY2FlNTRCdm93M1JUYUxOZXo1Qm5CaWJX?=
 =?utf-8?B?dWY4K3lSU21mYXNNelo4b0U2Ulc1N1lIeVlNOHdlTDZJUTF5eW5pV0RBdXdx?=
 =?utf-8?B?bzJsSTNoclNvUC80ZjFHTFRSWjh4YS9CN0NUS0hoSkQ2RUJWRFlYeStFYW1F?=
 =?utf-8?B?Q0tWYUs0NlVsY29HRGRtRS93emhmZFZtY3J1MkNsdXJPRjhPdkI5QzlMSmJu?=
 =?utf-8?B?N3pwK0dYbjNtVHJ1QVJSdCtnczhrWmhmUjBsQzd6bG4vVExKTTdyZTdVdE4r?=
 =?utf-8?B?Wmp4R3I4Vk4vQzRBTUV3c01vQzc2NWx5aVJtaEt6UDlzU2pJemwxQTU1STRM?=
 =?utf-8?B?ek94OStGSXcrTEw3Vkh6V2ZGbDM0VHhnSCtIUlNoMzlVamlITmk2OHpCUC9U?=
 =?utf-8?B?bU8rUTJ4UXB5MW9HbmFIa1hoMVBGNlY0T1hCTVUxNW0vM2FlVnI0ajNLeUFv?=
 =?utf-8?B?KzFpN1JYbVpWOUMxZUhDYUNkcjZqR2t5T3FCS292RGNNM0hyWlJGY0ZpUkRm?=
 =?utf-8?B?SzQzNmEwVkFLMDNhRXVxcHIwMjFKYU9NL0xnVjdGOWU5eERvL3NUb0w3UVQx?=
 =?utf-8?B?dkQrVzhwemFDRG5nNnNST0Q4YXhGelJ6WXZVRmlhaS9sU0ErUTlBdTMvbkxo?=
 =?utf-8?B?Yk9KQWpCMDBNMkRtejFub3I5RUVMeldCaTNqaUdubzBwWEkwT1pTZnNnaGsx?=
 =?utf-8?Q?2r4zLbe6txEJgXALAKT2/0UXrT3DkhaxsjPvq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b78f4a0-7dec-4042-fac5-08df5caa0cf4
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:55:54.4571
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ih1TBqMXZCNqSbVstRxwNWkroVmVWrvTL5/+wwaOFZSMtknq4VP5p2KsTeIfXgEBYZBSZNUnaFh6DdAkaGgvD0/k5B/vI1YE65XuaEqqtZ1vm8ReXcJjxvCLYanGga6d
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8825

The i.MX952 ISI is a minor silicon revision of the i.MX95 ISI,
primarily addressing RAW data alignment. The core functionality
remains identical, so the i.MX952 ISI uses a fallback compatible
string to fsl,imx95-isi.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v3:
- Add Reviewed-by/Acked-by tag from Frank, Laurent and Dooley

Changes in v2:
- Use fallback compatible fsl,imx95-isi for imx952 (Frank, Conor Dooley)
---
 .../devicetree/bindings/media/nxp,imx8-isi.yaml        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/nxp,imx8-isi.yaml b/Documentation/devicetree/bindings/media/nxp,imx8-isi.yaml
index 279c9cd3034a..d0a99f00a45e 100644
--- a/Documentation/devicetree/bindings/media/nxp,imx8-isi.yaml
+++ b/Documentation/devicetree/bindings/media/nxp,imx8-isi.yaml
@@ -18,13 +18,17 @@ description: |
 
 properties:
   compatible:
-    enum:
-      - fsl,imx8mn-isi
-      - fsl,imx8mp-isi
-      - fsl,imx8ulp-isi
-      - fsl,imx91-isi
-      - fsl,imx93-isi
-      - fsl,imx95-isi
+    oneOf:
+      - enum:
+          - fsl,imx8mn-isi
+          - fsl,imx8mp-isi
+          - fsl,imx8ulp-isi
+          - fsl,imx91-isi
+          - fsl,imx93-isi
+          - fsl,imx95-isi
+      - items:
+          - const: fsl,imx952-isi
+          - const: fsl,imx95-isi
 
   reg:
     maxItems: 1

-- 
2.34.1

