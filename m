Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493228;
	b=e6hzfhoqfC6JLgc7IyNKro8K1TGmqYjvTw883D1BOHLbp8IEFvD9OykGzSrkCcgHLIJw
	 NR0RQlhEmMYMSkS7X8lRk+yZpD4Kf01hZggiGL9DxBoDSvr88LC2VhsfQZtBLXdEwrheo
	 JKKX2tFFhodf1DovKIqmf9M2gYcu8CgS7YC+i7JuSj+8QmreSLcLuuYUtHy7KS8bJgXzX
	 GVY9A3LWNPc9Ji+bLnGtKfjxCvo3O4jVldSyTgxwSnTFwKkhukkX/pZ8bHFLXfnODELno
	 /SUmMR079yuzSNcePvC0x6wDlVQEzB7G4wwpNHWsy19Qm624vHia9C1HF1RaXO1YxpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493228;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7mvzjgD33nz0BEDYvZ2czOeLv3zbYgx9ylbLBt2yTOU=;
	b=Xv2aonL2hIL1sPmDv1VUOFszEdf7Jo/zY3nvywQxA1myJR+4yoB7KEATLZQINrposwMz
	 xTuSmSPxjKdUcxPEAYNXF0pU2VKdO5MLM+9Un/I6jfLLYqds4uoWBvkScPyYYBpHhG5kj
	 yH2sJQaEbuEZCG96xGMX51Uw7rxDOsgnnMyedJNzYFXg/uY+U0d7ED97qLTDJx4bJ9lWF
	 yJj9CTJN9NzL3TGfyoAiS49i/vzjR8GdKyvTDK21WPNn/VG7GkCb0N3FdbbEorft18/DJ
	 hlKuAo0tMplBNUH6DJH8D6xmhHbZTvtFd2JweCs80OSvsC3JJKed/4aSn0spV+HFrlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mfgSVPZ0;
	arc=none smtp.remote-ip=95.215.58.212
Received: from out-212.mta1.migadu.com (out-212.mta1.migadu.com [95.215.58.212])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1269606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1269606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mfgSVPZ0
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=POFX7WGMwRS98ZXokuyxNpkiWjjZPSFlCLXirbqm2HM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798493221; v=1; x=1799098021;
 b=mfgSVPZ0SodMpRAoi85Tghk/yDuYDRQbndJP7kx74YMDVknkhdmhHFnyhgJZmOpHELUyuftH
 W7IuYg9cpPFOIULUFC/6pbMhYov+2Lr7rF7MKvEfYJb7HbqA8bfb98uTNpWo450o7VmcK9Mowwr
 NaIMioEKY9F7JDeJ65m8evFs=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f01ee54da263de3f;
	Mon, 28 Dec 2026 21:27:00 +0000
X-Mizu-Trace-ID: f01ee54da263de3f
X-Migadu-Flow: FLOW_OUT
Message-ID: <0480afb2-7cdb-4cc4-8a24-e5890872c4a4@linux.dev>
Date: Mon, 28 Dec 2026 21:26:59 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/3] ptp: Initialize sts for each sample in
 ptp_sys_offset_extended()
To: "Bshara, Saeed [C]" <saeedb@amazon.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen
 <shenjian15@huawei.com>, Jijie Shao <shaojijie@huawei.com>,
 Huazhong Tan <tanhuazhong@huawei.com>, Yufeng Mo <moyufeng@huawei.com>,
 Guangbin Huang <huangguangbin2@huawei.com>,
 Andrei Botila <andrei.botila@oss.nxp.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>,
 "Radu Pirea (NXP OSS)" <radu-nicolae.pirea@oss.nxp.com>,
 "Kiyanovski, Arthur" <akiyano@amazon.com>,
 "Bernstein, Amit" <amitbern@amazon.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
 <20261226114652.3854815-2-saeedb@amazon.com>
 <ef84493b-5449-4280-b693-0410c3293239@linux.dev>
 <DS4PR18MB988372A1214C17A6CD92354334B722A@DS4PR18MB988372.namprd18.prod.outlook.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <DS4PR18MB988372A1214C17A6CD92354334B722A@DS4PR18MB988372.namprd18.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28.12.2026 09:05, Bshara, Saeed [C] wrote:
>>>
>>> -     sts.clockid = extoff->clockid;
>>>        for (unsigned int i = 0; i < extoff->n_samples; i++) {
>>> +             struct ptp_system_timestamp sts = {
>>> +                     .clockid = extoff->clockid,
>>> +             };
>>
>> no need re-init it every time. single zero-init in the beginning of the function
>> will make it good enough
> 
> Indeed should be enough as long as gettimex calls ptp_read_system_prets/posts unless it returns an error, that will be the case once 2/3 and 3/3 applied.

I don't see any dependency on 2/3 and 3/3. These drivers were broken since
a6d799608e6a "ptp: Switch to ktime_get_snapshot_id() for pre/post timestamps"
have to be fixed. No reason to write defensive code for possible future bugs.
There is stable ABI, drivers have to follow it.

> However,  this per sample reset will catch future cases where the above won't hold due to some bug. From the other side, there is the overhead with this re-init (~104 bytes memset).
> Other option is to reset only sts.pre_sts.valid and sts.post_sts.valid per sample , should be cheap and robust.
> saeedb

