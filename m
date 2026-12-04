Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357910;
	b=wcYTbPNnWCpttsuVlL8wVWyifOrvngM5nIYKj2M0ZEV9jZUZLnJ112F4DdtMKb8YUjAq
	 PY2GWunZiQsh1bdiCUWItuEZM9uxjDLhgNrzACVdvwygtS7om2sUu033FRclgBqNaZcMB
	 7uAsfteSG32Vg6rPNXRNLDA2QEYcU0E2VF5RQ9vKzy5EEiudSuVYLE7z3+LmdMe4WZ475
	 BEQvSFtmwMYW9S3CwNi1oVA9UjCamhWnTcLwaQ5aWVMBoMgC+2zH+50wQHDDpK0a51lWQ
	 xY7jn1rLUXihaw/K+c7aiNxwVkbSNATdn2uXoms1IB5Q/GyrVrD7yswb66sZ5tKtAXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357910;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=xJhoWDh6rh+Hpqj0f/Js+WbHMmtxklPOR3VRQBqBXmc=;
	b=UvVyzBp00ckTDh5b05nrFrgUYCvP82cJzQ6zT/TB6wszAqqQA2TQetu4fpliH9lg9AGT
	 40JsUzl5QEjfFRAwPMdo8fLya0vcuvkAhFb58mxQmMxLf7N/Yuwk1oAKkNHRzZq1XtgFZ
	 5T8ERkLD1N9PfY7bMzDWoBltuGVUb++GLBTuRr0jyspYIaY53EzTuDfHEE+jLzoZk1gz2
	 xMmPHYUnzT2LFmdlPiCfszWqIPiRLTe1vaHCc9H8gU5Wpbf0jfGPxYrdsPSZlu7Cwgsv7
	 JoxZIwDj+ygBERTgMnAorIguLfBFueoCeGveJsYXM7Xo6IUZDtzP6Ro2jEODX5AlOLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DZ20qffD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010015.outbound.protection.outlook.com [52.101.46.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB2460A2624;
	Fri,  4 Dec 2026 04:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB2460A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DZ20qffD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r/txbLwp56hR7Sdg5CPONp2/wkHMOY3rXaDTjvMn6idHz5r1UbvQksibfXh8xTKgHtxRWAFuNfX3QkfLFffn1KkbOU5VNvNw8YKta+NxvjLlu4LL0dRamtruFt8KIYygbDYbQZOgDo6J5DQjPbyBRKwnRGlyVVJuZm2wKbtu1JnViKUCltlidvOmbuG36lCCHiMgWgBJWmiZgIGEkRSLv2lxE5nDBcFFSlLnaK+wDEqqUH0adfpxM0foaIL/JF90sJQwAiHp17k0hEThmaDO8fRoJKPmmD+xtvl8jgBxKgZPnlSupcjmSp1BvL77C9Svr3iS9kOKWFh9Zh3X4O8R/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xJhoWDh6rh+Hpqj0f/Js+WbHMmtxklPOR3VRQBqBXmc=;
 b=xXOj9mxhkLBHeUvsnzzz/iL9EGCHCh4NUymx0A5NHbGonuKXNxeCSWb6JD5UAadzpReIIifOzwSSSZnUtbbwA+p3o1jGtSFfOrSVZACPkloKduIfy8mYvjy51m6vjkrVg5lEPur45VSMQjCQ5eluotzt2m32wCH4s6u+xUq7OZOGcMaurZf4KyjFocxX8NqAc04rsmrrNw9zFqL8GX51boqx/nbf5h2yfNFnrvAHF6l8BoHYRhtfdwE33ORFMfHNynyDVA9iMe2t0LQxhNS4U9aS2sTXWRRLdjHKOqsF5zLk5ETDX9L7SxdVg3aESAw3QWQr6vRf6/usMt4xHmIxyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xJhoWDh6rh+Hpqj0f/Js+WbHMmtxklPOR3VRQBqBXmc=;
 b=DZ20qffDuCQyCAe78wp3HYtMSkQ80gvHsGnQ9xeM6eVAD3Wo0NP1NpgPLuIb/rp1dgMxGe3aBui3PCGuHq5uKPlmBtdRemzobY5wEGL5481BdKErzJnCJELnfnTwgsah8EsKh1JUlOlKrKYtDyM57nNbAdDppLCem5BkXcYN/U7cPFXIuqSMzajCXmZoPDBlT9YAYpVsGVyxbbR69Hxnrgw2L3RzTDxzCv3T0EWBJxulqGXKwz4RIWAFjGV+qI2YkCnJHOIs4+e6WJZPHe8zcxOn7B1Zoh2aViDTWKpA+ykwJ/FnEWOdRFBIxP8Gg/8hYBgOMZyId/7uq5padzi4Qg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:22 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:22 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:54 -0500
Subject: [PATCH v2 6/9] sparc64: mm: fix thp_pte_count accounting around
 pmdp_invalidate()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-6-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, sparclinux@vger.kernel.org
X-Mailer: b4 0.16.0
X-ClientProxiedBy: CH0PR13CA0044.namprd13.prod.outlook.com
 (2603:10b6:610:b2::19) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Mailing-List: sparclinux@vger.kernel.org
List-Id: <sparclinux.vger.kernel.org>
List-Post: <mailto:sparclinux@vger.kernel.org>
List-Help: <mailto:sparclinux+help@vger.kernel.org>
List-Subscribe: <mailto:sparclinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:sparclinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:sparclinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: f528a246-7e77-4014-10b2-08df51bda224
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|10063799003|18002099003|921020|261026140227099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	R/xLtzV7cTC2IF2jcUYE4myNP1J1JX7GxI+AqT4Q1I5v0KZ8penIR8oMsEUkg0UIurh3Spk0shPtAug8D+c+vl4Pd6eOUgDcN+fs50LEzmmhNsJWpiThhmdi17gxgvzNdhNrhp4fI/T8x9ZQzujA6UmYhrp0vqu7xoLPWX0fkv5V9GkkTHdALIJy8TYy9Uz841CEyBn+JvsKZnq0NTnaJ0Ixd1M0Oky56un68fbH1GwAD3YrGoJHC1erT9Dq9S6Mi7j+xP9g5o2IQpwB9QUuXbdiUnTODGvEk43ycduFnPfpUH8wiHGSyCPGJObhHXpM0qG4wKxgXRvGrvtgmk2aCGGRj7SC22mPFrrFsYFBjjzsfj01SYqxCrA+kfXdeutpR6rGhQr2TJTgnYPAFIFRKZJV3f42A/RYiJsr4HrcgpglnHzYtPxfLg+OVa2ZYLo47shW2mRsp9E+0vERSaqQllMlAwJw0k5WGcjMtFLi7httu7R8GHZgnIzsNDW8I2Xk6U74Gq3NIhNcdIEnhJpsAop5KQ1OlIzdtRr2AznE66yeFnX615VthMZOPX3s6i2+Z7Dw4ZHP8k3hlmAWE6pFyZATp+D2Hd59urP4XN72TeNjs0IDHFMu1WJaolGU6uE2Srxf7F+9qhRIE1LmzWTQ2P1j8IrmqC5cM8XhcfFf3Al5s806HQQ0JcGPTMirvnSxDwQxVLWz4sHiW2jsfS0rBQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(10063799003)(18002099003)(921020)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SkVIOE5HRkFFa1NhN3JRQTMyZnVmK3JRWk1ha29MZmZwMnRPd0hMcWh3T2lx?=
 =?utf-8?B?WlRTZ0NQWlRnVUxrbG1xTkpJK1NsaUgyTWdOejQxcVFPbHNFWHN1NjhNTjM1?=
 =?utf-8?B?SzBWN3NBNnBYRW85K3E1c2dWZnZzaVVvQzFVWFMzMHVWZThTampCbGd0eVNC?=
 =?utf-8?B?UGRtc1IyM0o2Wi9sYWw4WHY2Vm5QYUFsdE9VTnhHVndKUkxZQmQxVHZTdi9j?=
 =?utf-8?B?ZXppM09vL3JLQ1NFK2FZcm4yUjRUbUxDcDByOXp6czlBeEhFNCsvaEpXOW1W?=
 =?utf-8?B?NXdaaUE1UEIreHkvSUZUMGp5bDdBazJ0Mlp4SVJkdFpoSVpCaUNnKzRNaGtm?=
 =?utf-8?B?TnhYdmIyN011aTZGWmFpRnRqM3JsbmplRnBrV2RuaFVYN0lseXozd2tDeUxF?=
 =?utf-8?B?QnVuTk1GRm5zbGN2SWpYWUx0T0Vta0NVVUg2Z25FSHNIN1YvandKb1Rub0dp?=
 =?utf-8?B?QlpOdDRYSVUvWHJneFpybGJ6akUwNTQ1TGdRRnNhSEV0eE0vUDNHMGtSeURC?=
 =?utf-8?B?byt0OVl0eEZOTlhYM3B5RURRU2U3UjczeEN2RnBoMlRrMWlyZlhwQ3piMnFD?=
 =?utf-8?B?cXYwMlNoL3c1NE4zK3doZEJIVUNqQXFhZE93NndYa21QSUtZdG9YMXlkMHBj?=
 =?utf-8?B?NGpBVkJIL0pleWdDNkxHY2JGRE9oZHNXdGwzNEZ1RzJOUXN1RFordUxTMjhz?=
 =?utf-8?B?a1JLcnpjcmdVYkRKem9uOERlSjFRdklPdjFBbHd6RlZuSFpydUtvbEZWeXlM?=
 =?utf-8?B?TDZoVWVDN1RIblh3K01tUjduenBzVk8wbXdOSXBBREpQOEhZclRQR1BySWl2?=
 =?utf-8?B?MUZQbUdZUVVEQXF4Sm5pd05LaG14MVN5UGd1UFFYYzY4RVZqZW9mOGhMVzhO?=
 =?utf-8?B?MjRrVEVxaEdqeVRBMkUyaXdZeTlGUTgwMGVKNEpiZnI4K25FS09VTDdYRENt?=
 =?utf-8?B?a0k2MTB6SThuV3VPUkFwbE5JcFYyRDJiR2lyRi8rYXE3SnRUcTNITk8yT2FC?=
 =?utf-8?B?bGovYWRHeU5RclpHNkF5QWU1TkVndGJTbGs1aDRkUXYrNncxa0NFTngzSG9P?=
 =?utf-8?B?SHBTTEMyMlZGOUs1UkN0R2UrWVFqWXpoU2J3VjNTakR4a1V3ZXBmWFBKVGFp?=
 =?utf-8?B?UlpJSjhOTjExUkQyVzRydE5XODBlUzE0WWJBUHR3dnJsbVU3WFNVNEVSQkJR?=
 =?utf-8?B?SllsRklCeWVPeDliRkxqbHRMYndZdHZzS1VDdjBXMGVEWnl6NFRCajBnbmtT?=
 =?utf-8?B?Z09sMWhTcDRzS05aOFp2RVY1QU5YcEROVHJBa0wvbGRndHM4L01sbVFtUWl0?=
 =?utf-8?B?RmJuRVh3UEhYZWlpTllyeEdnNFhJL2h3aVJDRUtrNEk0OWp1Qm1tdm01ZUZz?=
 =?utf-8?B?OUJhemxLVUNUcm5zN0c2WEdPVVFCZEZHR0xLaTdlSnBJRC9mT0kzOG1vY1pl?=
 =?utf-8?B?c3psVFY5WVNvTWhuSFJJOUhQUjFCS2JRUlJEN1RLb1YyME5zVFZHU1hZazd3?=
 =?utf-8?B?bzZoU3NuUzh2Qld6WE00OVVlQWxsdm90QXpDWldsMUwzQTlPbVNibHN0cEMw?=
 =?utf-8?B?eUVsaW5EbFVua3k5WDYydTd4ZUp5THIrTmc4ajI1eUk3QVFNVkl4WWZ0ak9F?=
 =?utf-8?B?ZGZEVllNTTk5S0R0WWI5bHM1WktDdi9aTE9uSnUzQzJqQnZMVnA0RDBZU082?=
 =?utf-8?B?ZVY2YkhxQ3JvNGc5RUEvV1BJWTZ3ZTluMnZVOUdwUTBuZE0zNlljMng4WnB3?=
 =?utf-8?B?eXh6UTZZMEQzTjNFQzYyV0tNV1YxbEUwOU1RVnNaeFRuQUJ1MGlHRWpLYXQ4?=
 =?utf-8?B?aGEzOG8vNUk0VE15ajNOWXk2dGlTbW85S3NDbDZ0WlZsSXk5dWVUcmdEWDMx?=
 =?utf-8?B?bWwzVm50cnE3Z21vb1Q1OEN6VGduRW9xNS81Q01mWkV1bEIvVGtHcDVvdGcv?=
 =?utf-8?B?SnZPNE1aOFMrMU9ObmF4SVh4djdCK3ZleTcrcWxRRkhucUFWNE1HWHpFTXcz?=
 =?utf-8?B?b25teEoxQWNkZ3hsTlIzNzdNSzNxZFFEcGQ3OWVnYjdYSU42VU1UaHdpYWtw?=
 =?utf-8?B?MExCS0JSOUVDVnhVUnZLSmVYeWh0SXh0UDRhUkpxa2VudTZ6SDQ2S3NQRnZW?=
 =?utf-8?B?NDRTTlZmQVFTTVB2WER0dk9MRHZZWktuWE9Qay93TytzOXNaVnN2eWJ0UXF0?=
 =?utf-8?B?SCtyUU02aUtTL0hrTGdCOWZOdUl6MW04Wm00MU9OdEV6SEpVVEErRTYyZ1M2?=
 =?utf-8?B?a2ZmbDNXMlVGcGVzTzludC9TMXJjRGI1QktUeEJNY0tIZ0k5d3ozcTdhTTEy?=
 =?utf-8?Q?F5CxG688L9f1iywOWB?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f528a246-7e77-4014-10b2-08df51bda224
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:22.2913
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1WX5kqzYWfzkTNvqRf/Bkp/5zcx/k2cNal4tcdAowOAKid2m+lXqKSKEaQK75JKZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D

thp_pte_count is maintained in __set_pmd_acct() whenever _PAGE_PMD_HUGE
flips. pmdp_invalidate() only clears _PAGE_VALID, so it does not flip
that bit. But it decrements thp_pte_count on its own, because THP
split replaces the invalidated PMD with a page table via pmd_populate(),
which does not change thp_pte_count.

This only accounts for the PMD split case, where a PMD is invalidated and
then replaced by a page table, but other cases exist:

1. Several callers invalidate a huge PMD and then install a valid one again
   with set_pmd_at(): MADV_FREE, page_mkclean_one(), and change_huge_pmd().
   The valid PMD is not counted, as _PAGE_PMD_HUGE did not flip, so each
   such call loses one count.

2. When an invalidated PMD is cleared, _PAGE_PMD_HUGE flips and the count
   is decreased again.

Eventually, thp_pte_count can wrap around and cause wrong TSB sizing.

Fix it by moving the decrement from pmdp_invalidate() to pmd_set(), which
backs pmd_populate(): THP split replaces the invalidated huge PMD with a
page table through it, so pmd_set() decrements the count when the entry
it overwrites is a huge PMD. Other pmd_populate() callers overwrite a none
PMD.

THP split also calls pmd_populate() on a local pmd_t to fill in the PTEs
before installing the page table. Initialize it to none, so pmd_set() does
not read an uninitialized value.

Fixes: 1e953d846ac0 ("sparc64 mm: Fix more TSB sizing issues")
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: "David S. Miller" <davem@davemloft.net>
To: Andreas Larsson <andreas@gaisler.com>
Cc: sparclinux@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 arch/sparc/include/asm/pgtable_64.h |  7 +++++++
 arch/sparc/mm/tlb.c                 | 27 +++++++++++++++------------
 mm/huge_memory.c                    |  4 ++--
 3 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/arch/sparc/include/asm/pgtable_64.h b/arch/sparc/include/asm/pgtable_64.h
index 44d1333065a6a..141c204975219 100644
--- a/arch/sparc/include/asm/pgtable_64.h
+++ b/arch/sparc/include/asm/pgtable_64.h
@@ -803,19 +803,26 @@ static inline int pmd_present(pmd_t pmd)
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 void set_pmd_at(struct mm_struct *mm, unsigned long addr,
 		pmd_t *pmdp, pmd_t pmd);
+void pmd_set_acct(struct mm_struct *mm, pmd_t old);
 #else
 static inline void set_pmd_at(struct mm_struct *mm, unsigned long addr,
 			      pmd_t *pmdp, pmd_t pmd)
 {
 	*pmdp = pmd;
 }
+
+static inline void pmd_set_acct(struct mm_struct *mm, pmd_t old)
+{
+}
 #endif
 
 static inline void pmd_set(struct mm_struct *mm, pmd_t *pmdp, pte_t *ptep)
 {
 	unsigned long val = __pa((unsigned long) (ptep));
+	pmd_t old = *pmdp;
 
 	pmd_val(*pmdp) = val;
+	pmd_set_acct(mm, old);
 }
 
 #define pud_set(pudp, pmdp)	\
diff --git a/arch/sparc/mm/tlb.c b/arch/sparc/mm/tlb.c
index 6d9dd5eb13287..909db4f7b6389 100644
--- a/arch/sparc/mm/tlb.c
+++ b/arch/sparc/mm/tlb.c
@@ -228,6 +228,21 @@ static void __set_pmd_acct(struct mm_struct *mm, unsigned long addr,
 	}
 }
 
+/*
+ * Called by pmd_set() and thus pmd_populate(). THP split uses pmd_populate()
+ * on an invalidated huge PMD and needs the accounting.
+ */
+void pmd_set_acct(struct mm_struct *mm, pmd_t old)
+{
+	if (mm == &init_mm || !(pmd_val(old) & _PAGE_PMD_HUGE))
+		return;
+
+	if (is_huge_zero_pmd(old))
+		mm->context.hugetlb_pte_count--;
+	else
+		mm->context.thp_pte_count--;
+}
+
 void set_pmd_at(struct mm_struct *mm, unsigned long addr,
 		pmd_t *pmdp, pmd_t pmd)
 {
@@ -250,9 +265,6 @@ static inline pmd_t pmdp_establish(struct vm_area_struct *vma,
 	return old;
 }
 
-/*
- * This routine is only called when splitting a THP
- */
 pmd_t pmdp_invalidate(struct vm_area_struct *vma, unsigned long address,
 		     pmd_t *pmdp)
 {
@@ -263,15 +275,6 @@ pmd_t pmdp_invalidate(struct vm_area_struct *vma, unsigned long address,
 	old = pmdp_establish(vma, address, pmdp, entry);
 	flush_tlb_range(vma, address, address + HPAGE_PMD_SIZE);
 
-	/*
-	 * set_pmd_at() will not be called in a way to decrement
-	 * thp_pte_count when splitting a THP, so do it now.
-	 * Sanity check pmd before doing the actual decrement.
-	 */
-	if ((pmd_val(entry) & _PAGE_PMD_HUGE) &&
-	    !is_huge_zero_pmd(entry))
-		(vma->vm_mm)->context.thp_pte_count--;
-
 	return old;
 }
 
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 91f3c7e7a044a..716bcf6873656 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3170,7 +3170,7 @@ static void __split_huge_zero_page_pmd(struct vm_area_struct *vma,
 {
 	struct mm_struct *mm = vma->vm_mm;
 	pgtable_t pgtable;
-	pmd_t _pmd, old_pmd;
+	pmd_t _pmd = __pmd(0), old_pmd;
 	unsigned long addr;
 	pte_t *pte;
 	int i;
@@ -3218,7 +3218,7 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
 	struct folio *folio;
 	struct page *page;
 	pgtable_t pgtable;
-	pmd_t old_pmd, _pmd;
+	pmd_t old_pmd, _pmd = __pmd(0);
 	bool soft_dirty, uffd_wp = false, young = false, write = false;
 	bool anon_exclusive = false, dirty = false;
 	unsigned long addr;

-- 
2.53.0

