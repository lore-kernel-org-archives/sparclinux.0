Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.76.100
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853172;
	b=N5H9Atg7qSpVQuDpY2pkXA2SSKUmQg/2BUFbu8eYSEutBaEuyhPraTz0U8G7DAEDJ7sV
	 uC/zmeIBwu/q0hTvPdv2ZRlBsfAjpSqwAWo5rnc44QHoAEAS4axRgUsd5ZkcDwED4v+6B
	 Gqgcc1QxKALxJP7vPjUBx3aK4k2TxdVxKqhSpOveKUXYvfgztH/cFFpF5v1bRbztsIhVj
	 5pCZWKoTgRELNWra2QFG4Jziv/rjfUFWn9cvPh1pBQK9/hxL8NWgHA5cftG123tXV+dNT
	 HcLCetnJHbcPmf1k0kFF1AdlPJ94ju44FJLya6uc9bF+cW/mYqzbQbmwgaB1I5uIzUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853172;
	h=DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:
	 Content-Language:From:Subject:To:Cc:Content-Type:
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
	bh=TtYrTfyLSlByUgNRmDp7xAoq3N/q4I7wgGsWh6fQ7xI=;
	b=vy/X+mrHdvM8IS9sx2vk+l/flpZzx+dPPubbBmjSwvGHlruEPUhpqWsdJ1+gyhMy9r17
	 uEFF5+QIfutdZ5oUfyqT1q4fGBZP/j8IoDMEsv5b/bT6+D+zt1IVofFxJuzhbB5SzEtIG
	 Ii33e80mWXVmlNiZ/qsPBzMjmeyAjoUC1yDmF2xfhVTT5cGAmu6Ss+OPQtN/sQvyd69fp
	 hu0V+zp2bSUr0kQGpzaBTpaF0d6zKFN6rrVqYC/vGO7zE4B757k1r1hDHdjf4ecwmqOLa
	 m7T0HefMVnPG2MoFHQrZVuvvQRMRfai6UxxpBUzXQjNBNSVFCbGuafkKDn02ClZZPPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=gaisler.com;
	spf=pass smtp.mailfrom=gaisler.com;
	dkim=pass header.d=gaisler.com header.i=@gaisler.com header.a=rsa-sha256 header.s=selector1 header.b=O0PAsJSm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.76.100
Received: from MM0P280CU009.outbound.protection.outlook.com (mail-swedensouthazon11021100.outbound.protection.outlook.com [52.101.76.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BC8606A31A;
	Mon, 21 Dec 2026 11:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=gaisler.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gaisler.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gaisler.com header.i=@gaisler.com header.a=rsa-sha256 header.s=selector1 header.b=O0PAsJSm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hbFqVgMeeDTrxQXBKCSk4lCcEnHk/NsDZaQhuu002XuBgre8alQkvpPna5wmz8jqSuG1EtRcJii82QP1pb6U6UgSR4EY15kgjytkvu+nKneFeQ5ys2gToaZnuKkm5sWOVNLQ/e593UkmLScepagVVkzfaG3//NsoTxOrNxoeIfbG0ylA//JIUMlc3RVaEzV7EN4fS4/hAaU3EX97LDx77lUly+nCJK1nOg8TKgBKVKVLiX1OXR33NAzgcsPk6kxilKa57uTpmVHNmNrHl+PmfPNTxC1sDBfc1v85m51jRvM7l8WCmVhUYpHTXAT+fn57+fcClmvUH6t8CxriD+jX/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TtYrTfyLSlByUgNRmDp7xAoq3N/q4I7wgGsWh6fQ7xI=;
 b=Yd70iIsn/XNJuB6TeiJIdIrmiBaaiDthJ0Ur9ouK1sJB61S5zVwymsfFPIUFenC+6pp5RUkh/KyYAEXjechnmvZRV+1VYYfKArUvrws3C+MmJzm7HYgnKFT9of7ZUpnwGM0UTxxXnMqpHTD2CzpRuzieayyEIcV49Qd4TqJhsZo9qpCTKyvUSlC5XKSGlkxuYApSa10FTz0hxVMKcRwKr7E8DpZLJlFVfr/llt/EGBriiIYEY+P5FENUeQi1TDVpsKz5RR6IIKwznCgt7jSnTDa3INrzNoxE6MgvRfh38AzOYSoUb0AJzkOI70Vq1nqdKCoxoTJXQSxl1XrLAzTUAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=gaisler.com; dmarc=pass action=none header.from=gaisler.com;
 dkim=pass header.d=gaisler.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gaisler.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TtYrTfyLSlByUgNRmDp7xAoq3N/q4I7wgGsWh6fQ7xI=;
 b=O0PAsJSm+SVlH+5zCgJ2KnVJ35rc6Wi32PBd443osvBYOtY1+OHHXdSj0C4AUeuynCDAHVkFZuAJ7ekY/guloMM5PuOF7D5zO0w/rg/OpoBcMHYf9mw9k3goO+aDY645TQE0XLBZefgNGJ+5kyPo7Cz3EhJd11diLznJcC7FfaFM+nIRCG8zkyvi1KZw1ObxNKpVudnGh+OoxZTHF3HYBtTDDfa2JyJB6Gr6fbgmC+xNEYLLxY6aRJ9owjLmPjw38kbMXHk2Bttco9A1/quAh4cxCDZ4KyQweCQ95n5d17InJtfXkKImqV1SUkGrcYkoXePITYe9NcCTqNo9fq6Kyw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=gaisler.com;
Received: from MM0P280MB495062.SWEP280.PROD.OUTLOOK.COM (2603:10a6:190:2f::5)
 by GVZP280MB0728.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:f6::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:39:25 +0000
Received: from MM0P280MB495062.SWEP280.PROD.OUTLOOK.COM
 ([fe80::1f13:f10:e16b:7939]) by MM0P280MB495062.SWEP280.PROD.OUTLOOK.COM
 ([fe80::1f13:f10:e16b:7939%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:39:25 +0000
Message-ID: <a3d6f90c-c6b1-4e6e-a112-9853387110e6@gaisler.com>
Date: Mon, 21 Dec 2026 12:39:24 +0100
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Andreas Larsson <andreas@gaisler.com>
Subject: [GIT PULL] sparc updates for v7.5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: David Miller <davem@davemloft.net>, sparclinux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GVX0EPF0009E2EC.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::40f) To MM0P280MB495062.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:2f::5)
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
X-MS-TrafficTypeDiagnostic: MM0P280MB495062:EE_|GVZP280MB0728:EE_
X-MS-Office365-Filtering-Correlation-Id: bfc6de87-a490-48f1-ac23-08df5f571094
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|10067099003|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261022115727099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	cSylY/76d2Dc5yjoVF1+DIno4OAkgtVVohwWBxLMnr81boXZxKgc02CPMtWuaphRCyoEP0ZN4YI9P4UVNcVRKznu5EiifKepXanqHnRHNKCGWObVwaayQprtnHMQV9FRMqNAOsaanu9nubFNJ9W8F09yEzofNdpj+ECLr3f/TOnDVX/zsFpn7qSWCsKWTlZUawfLm208wqx8fxPst/imh7BBFRNArGhNF9uGVsEfb5G/JDJDtTFPU7whlWY9+gCniv2L3p2IvShITGoBbbJRSK45S3LQeE0YzNWOT6fnDOWQS5p/CUc0cIYvIKBlym5xoNKCYghwAzmrJ7Awh+r9JLPplALpy/djnZXsfzO/WVr5Mi+t3EOyVUM6Yuyyv79uuaBHbUmMWUxRlMRaEkaHpgzQPMC33m1ABnBEn12IYHJakAoGGxGtPYDC6EiDtmPpUfN57hDZT2BVzVPtwaHr+8CZOf7Ci2t0dyR5eeRN6S266rE6JTLM+1FpljapkWQHBDNL9HD7vO0XQ8ncKZn9Q+hWTgYy8VvW/WRTThZHA+e53+kxOVbR56hdwX0vrDEQiQ79qJ7xYSIM8A/bRXgZ5CqMTEysyhD/xW+IcQTe+Vatgc9BxyqTWEo6J+Oc+VjTADa4Dw8PgyvtuFuPXfDpJ802t17hskFG/F+uxMVT/zc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MM0P280MB495062.SWEP280.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022115727099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Wm5XQmxhU1lqd01RQ3ZiUktMcGVkYjRyUVJ4VmZOZmFjdVJNekUzQ0lTUHh0?=
 =?utf-8?B?QklzVTRsc21DK3FBZ2tyUEpSMUt1d2hiMTZkNkVYcXU1MDlMc0FhWHRVbC9X?=
 =?utf-8?B?K08xWjI2UjVETmhZTnh6M3UrSUtMSEtxektFcEpnWUExZHBJczAyV1docU5k?=
 =?utf-8?B?ZlN1WWRwK3hhODY4TmkyQmFNR1ZwdkFTSXgxN240UzI4NzFNWWdZOGwzZ0Zv?=
 =?utf-8?B?RWt6dTFJNXVsU3c2VnlZTVR5eDRPczM5Y1lUaDhkQ1NwZTA0bXZRQlZrK1dt?=
 =?utf-8?B?TGxzcy9BZnc4Q2ZDdTRKajQzakVPR3I2NW1QMGg0L1Mrc0dBUno1Wk9oUHlD?=
 =?utf-8?B?b3lMVmJKRHBxN0ZDMnozUlMweS9DVEcxWUlPdzUvSzBPR1E1SFdQZGxQa0ZT?=
 =?utf-8?B?N1JwQmZseGowKzlxcVM1QzM4b0FhTzBEYWwwN016MjdCM2ZZWlRvRTZHWlhB?=
 =?utf-8?B?Mm1xaEZ5WldSTkRURVFpS3NTUm8xK0JyQ29zY3BEL3U2bjdGUmxIVWFFV1hv?=
 =?utf-8?B?c1FkOWFnVkNSSFJPT0laa1Z3WERWbFZxWWNKNFFIVGx6Q1JvMkhmMU4vK2Nw?=
 =?utf-8?B?elljbGswYWhuOUhRemNucWNaemZBRE9Fc3lkb050UGE0ZEc0RDkzaTBWMXJR?=
 =?utf-8?B?WXFpbnNNcmJtZDNsdmt4VTFKSXJDaUVoNTNNclNVZ1lBZkNsZzZOK1ZFNTcw?=
 =?utf-8?B?cUhmcEg0aTBxUWJlU21qSXpBNzY5dmVTKzRleHN6S2t3VE1mRFVkNlZLdHBQ?=
 =?utf-8?B?MkFlelVvOHdIbU5vZDNBWm56ZTZQR2RqTEk1bG9QWGlsa1RobWpLdXlMSlB5?=
 =?utf-8?B?clJYSjhEbHpEVG1wOFRubjl3aWJ6SXQ2eUszSlhhbHdnY2ZkcXNlamt1YlV2?=
 =?utf-8?B?WWY3aE5kVk1LdHJWVkR6TjA0WjlqdXQ0VVhVR1JGR0dvbW5UZXFSWEsxV3VX?=
 =?utf-8?B?eWZmNGdYQnVFU09mOUxtN2hweFRkWjRiQjVNTVpkZVF1Q2xBN01YRXJvVDBj?=
 =?utf-8?B?aFRZRGVwYnpJWTFCMFBjampvY1dmYmIyUVRBQUtCdWNmNzExWWg0TExGMDU5?=
 =?utf-8?B?Z1lHeUVDeVM2M2thTzZZWXJhVnJDVUpzcFVxUzVuc21GZ0orNXBIY3RnUGVX?=
 =?utf-8?B?bmM3SDFIcUs5amJ2ZDFHQXRUMFlGSmZEUFpuNWhyZTQ0L2pLbkZOVCtKZklT?=
 =?utf-8?B?S2t5WVV4bUhiQzlQVTRrby9VbFh2Qk5hZHZhSmJOT2R2OEx4NytoMzdtcmF6?=
 =?utf-8?B?eWRHVWd1RFlYaGd1M1dGWXNxQ3A2TXlDclRLSjVpY3lVVUdmVkxVL1A5ZzNV?=
 =?utf-8?B?L0RIMi9Ud1RVYlNNMklUejJCR2g3ZUU1YU5WZ1dJTXppZzIrakNRa25XRFFr?=
 =?utf-8?B?R1grUzlBNGdhS2hnbzFnVW5OWm9BWndxOTdzSGN2VDM1OThnbWpxRUpBQ2ta?=
 =?utf-8?B?YXVEY3FCcVR3RjgzWkhEK1hYVE5zVjlEZ21BL3Q0MExneWpidVJaSlVxKzdU?=
 =?utf-8?B?cGJ2TFJKaVE1R24wVkdOTzNvZ3lPWUlwUXRnTjlQS0k4M08vek9kajg4TGlv?=
 =?utf-8?B?K2VYVU5CcTNUZUE0WC94S2ZLT0trbUhCaTA4aEFaSEpwcDFvdDlYL09QOEpk?=
 =?utf-8?B?WUxCNjZuTk1nQ1pHR0lGcVBqNUkrcFphS1ZtTXg4NWxxb1VoOGNhUnFHb3FQ?=
 =?utf-8?B?SHlTeEZ2YkRVQnRpOEl2bTJJb1FCc0xlLzlxTkEvL2pvTjRSS3UvZUQrRzYz?=
 =?utf-8?B?dWxBZ3pub1pJdmVDL21RbWhrTnM4WlhpZ2tZSHBpMnlnVG5zR2JLcEdyUnZn?=
 =?utf-8?B?akZPeFU1ZlNYZy9GeUhSbTRDbGxIaUxBN1JoOVEvbWVXV2t6TnBLNGNFTG5a?=
 =?utf-8?B?U2pBSWc4Ym1LUDhsbWVVVEJVRHFYeHlYYkFsWTJMSlJVVldnS1FjdTlGeWps?=
 =?utf-8?B?SDlnaC9pV1J3YzVUZE13d0x5K052aWlmY1ZGdFVISGg4VXE5TURrRHdEdExz?=
 =?utf-8?B?bmxpbVExeTBxODFRUDY0NlpSMjdFdG1OWjdneTNHR3JrMisxT0kwdFVFTEMz?=
 =?utf-8?B?N2c3dVRQbVFYdlNDTzIrOGFhQWY3Z3ZwcThQNi9CUHJLazNmOWZxamdTaUJH?=
 =?utf-8?B?MVhjZW94SXZzTVRrYzdxMVRGd2IyamVkSkg0b3RmM3g5b1k5MG9MQVpSR1Ar?=
 =?utf-8?B?RXVxeHZyYlVFSUtqdzdSYXdkQ3pUZ0VwTlA1S2VaU0JHWEJKWm15UXI5T1Nm?=
 =?utf-8?B?NEtvZ3JMQms0WXJQUlMzcXlQeTBhaXJkYXZ6YTJIcUtJUkkwOHVub0xyeG9R?=
 =?utf-8?B?WnBPNnNidnhua2JMMFhqMmptS1cvYjJKVUpkS3FSeHdpenRFWTNhek9qQjBX?=
 =?utf-8?Q?YTb9YgGKtbtDHCoI=3D?=
X-OriginatorOrg: gaisler.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfc6de87-a490-48f1-ac23-08df5f571094
X-MS-Exchange-CrossTenant-AuthSource: MM0P280MB495062.SWEP280.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:39:25.5637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 91fa4a59-2167-458a-8318-e45d80469d7e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mvcn9Uk222I0nMa7b+wK0PTLjMWB8PaSQi5/QwTZN7Dd5VkIBfjik1d7gjhXhzJL4/oBfsua7SJsrQTuxklKgy96TMkGeH2N4TQ4J8VE+Qg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVZP280MB0728

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/alarsson/linux-sparc.git tags/sparc-for-7.5-tag1

for you to fetch changes up to c95443b98771a74c6689f5e7bbc56794fe95f550:

  sparc64: flush vmalloc ranges from the D-cache on map and unmap (2026-11-02 08:42:34 +0100)

----------------------------------------------------------------
This includes the following changes related to sparc for v7.5:

- Allow loading sparc32 kernels on Sun machines away from start of RAM

- Fix timer comparator problem for sparc64 resulting in RCU stalls

- Increase kernel thread stack size for sparc64

- Fix bug in fault handling during window fill for sparc64

- Fix bug in vmalloc fault handling for sparc32

- Fix fault address reporting bugs for both sparc32 and sparc64

- Use membanks for early memory setup, removing legacy sp_banks construction for
  sparc32

- Add seccomp filter support for sparc64 and seccomp support for sparc32

- Fix problem with nested tick interrupts and IPIs leading to stack overflow for
  sparc32

- Fix missing cache flushes as well as optimise away redundant cache flushes for
  sparc64

- Clean up dead/unnecessary code and obsolete comments

----------------------------------------------------------------
Imre Kaloz (4):
      sparc32: keep PIL raised on the SMP ticker and LEON IPI exit paths
      sparc64: skip the trap block in xcall_deliver() when there is no target
      sparc64: flush only the aliased page, not its whole folio
      sparc64: flush vmalloc ranges from the D-cache on map and unmap

Ludwig Rydberg (5):
      sparc32: Split common syscall_trace() to syscall_trace_{enter|leave}()
      sparc32: add seccomp filter support
      selftests/seccomp: add sparc32 support
      sparc32: Avoid NULL pointer dereference in fault handler
      sparc32: Fix pgd lookup in vmalloc fault handling

Magnus Lindholm (9):
      sparc32: honour phys_base in the viking cache flush routines
      sparc32: derive phys_base from the PAGE_OFFSET mapping
      sparc32: advertise relocatable kernel with HdrS 0x0300
      sparc32: use memblock when mapping the kernel
      sparc32: use memblock to find available system memory
      sparc32: populate memblock from the PROM memory map
      sparc32: drop unused valid address bitmap
      sparc32: move early memory setup to setup_arch
      sparc32: drop sp_banks

Manuel Ebner (1):
      sparc: NMI: Remove obsolete comment

Sang-Heon Jeon (1):
      sparc32: remove redundant memset in srmmu_nocache_init()

Stian Halseth (6):
      sparc64: remove dead THREAD_SIZE branches for non-8K pages
      sparc64: restore %asi in user_rtt_fill_fixup_common
      sparc64: use the fault address for si_addr on window fixup faults
      sparc64: decide the TSB huge-page window fixup before the bank switch
      sparc64: add seccomp filter support
      selftests/seccomp: add sparc64 support

Tony Rodriguez (2):
      sparc64: Fix comparator problem with timer interrupts
      sparc64: increase kernel thread stack size to 32K

 arch/sparc/Kconfig                            |   2 +-
 arch/sparc/include/asm/cacheflush_64.h        |   9 +-
 arch/sparc/include/asm/highmem.h              |   3 -
 arch/sparc/include/asm/leon.h                 |   2 +-
 arch/sparc/include/asm/page_32.h              |  16 ---
 arch/sparc/include/asm/pgtable_32.h           |   3 +-
 arch/sparc/include/asm/pgtable_64.h           |   8 +-
 arch/sparc/include/asm/pgtsrmmu.h             |   1 -
 arch/sparc/include/asm/seccomp.h              |  15 +++
 arch/sparc/include/asm/syscall.h              |  11 +-
 arch/sparc/include/asm/thread_info_32.h       |   2 +
 arch/sparc/include/asm/thread_info_64.h       |  15 +--
 arch/sparc/kernel/entry.S                     |  42 ++++---
 arch/sparc/kernel/entry.h                     |   2 +-
 arch/sparc/kernel/head_32.S                   |   2 +-
 arch/sparc/kernel/kernel.h                    |   3 +-
 arch/sparc/kernel/nmi.c                       |   2 +-
 arch/sparc/kernel/ptrace_32.c                 |  26 ++--
 arch/sparc/kernel/ptrace_64.c                 |  28 +++--
 arch/sparc/kernel/setup_32.c                  |  91 +++++++++++---
 arch/sparc/kernel/smp_64.c                    |  51 ++++++--
 arch/sparc/kernel/syscalls.S                  |  28 ++++-
 arch/sparc/kernel/time_64.c                   |   6 +-
 arch/sparc/kernel/tsb.S                       |  24 +++-
 arch/sparc/kernel/urtt_fill.S                 |  10 ++
 arch/sparc/mm/fault_32.c                      |  32 ++---
 arch/sparc/mm/fault_64.c                      |   9 ++
 arch/sparc/mm/init_32.c                       | 167 +-------------------------
 arch/sparc/mm/init_64.c                       |  65 ++++++++++
 arch/sparc/mm/leon_mm.c                       |   1 +
 arch/sparc/mm/srmmu.c                         |  70 ++++-------
 arch/sparc/mm/tlb.c                           |   2 +-
 arch/sparc/mm/ultra.S                         |  25 ++++
 arch/sparc/mm/viking.S                        |   6 +
 arch/sparc/prom/memory.c                      |  51 ++------
 tools/testing/selftests/seccomp/seccomp_bpf.c |  52 ++++++++
 36 files changed, 481 insertions(+), 401 deletions(-)

Thanks and Merry Christmas,
Andreas
