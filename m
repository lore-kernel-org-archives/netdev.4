Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648516;
	b=qpWSAuNejs2nNviaL/tlaLNTAFIFPHodNaBQNJkkqZHGrjRR+0Ibtnpmmx1fHOIxQNp8
	 hIEIOScX/PgVI1DGKsn8kSOpepzZ383pZBP3n0v+b6vig6fD3JTUFR2e1xm623bJzzn8x
	 dsdWhH5Znz0pmutsz+7kFlauDvCiaBBoyIUlu+gZVfor6zElFS85AhUMTRnnWYPOL7WTo
	 Js0RXQTZhDXU3Hf4ol6axkfJJuX3BdYOSjxJctBGANSSMoBU+UWGU6/rMXZxwrm68UoYF
	 lFPh8XRMVNTze/XFsUyBGiA9a96j2hpyd2TTA5ejKL4AeIxZ8Xwghoo9UVBnoBEmcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648516;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6mDaaacwdDnQYEfRi9S84y+49ecLIG5ydbq0rF/Rq3A=;
	b=oGJgwZkioV+mrwxCPlYCIVNh0Yw5MYpknOqHkrX+uiP9fgvRg02xGq7upEJq795yUaVl
	 WJn2GU+ZyaF8O4MXTy5eGGlFocVMvfQ3X5Gje5sM6ziswilKHKP6AlFxBRPY3RNPJuuFP
	 yjCy2fUd3e9WQkNOobef1pjcxoUTniJHco2spd/aIlssodyaNrd2OgFl0Lx2s75Lb4BrS
	 lnAoQbhTkLqwjrkp3KRRX/0QKnQA9eD9LAIlH4TzDf4XVrGZu/Q68aPGQLEyiCD/MXnt1
	 9ZNNMubZJ3yOPMGjlqyxbzHZBgPQcLfUCkbguBnPYSyqdo2xHXW5VC1oLlOHgB3DF/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="v42PPK/T";
	arc=none smtp.remote-ip=95.215.58.203
Received: from mta1.migadu.com (out-203.mta1.migadu.com [95.215.58.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACC4606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v42PPK/T
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hxgWzRWpItBwiOGzE25I0GjnE0DBiT3hJvKu2rQcUE4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796648513; v=1; x=1797253313;
 b=v42PPK/TZR2zbfgueTwS/MdBYjWi5RgWJ3bgm1m+iO3y9vBvRnUTZs/C+u4OhGjS/FevuEKk
 87wgXYAVA72sfAdYs3P5P9pn0382Jn3+Yj2X1Zi+d8Zs7bkBvmZRGsDKfFF/DxPHGd1Aq7twuhN
 tEmGIRtAx4DzYJzXKWfsfR2o=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db1f9d4e2539ee97;
	Mon, 07 Dec 2026 13:01:53 +0000
X-Mizu-Trace-ID: db1f9d4e2539ee97
X-Migadu-Flow: FLOW_OUT
Message-ID: <c1e11759-5020-4268-9b1d-b7a0c1bcde8b@linux.dev>
Date: Mon, 7 Dec 2026 13:01:48 +0000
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
Subject: Re: [PATCH net v7 1/2] ptp: serialize sysfs enable requests with
 ioctl paths
To: Ahmad Byagowi <ahmadexp@gmail.com>, netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com
References: <20261127-timecard-core-v7-0-ahmadexp@gmail.com>
 <20261127-timecard-core-v7-1-ahmadexp@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261127-timecard-core-v7-1-ahmadexp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/11/2026 19:20, Ahmad Byagowi wrote:
> Drivers may call ptp_find_pin() from their enable callback; that helper
> requires the caller to hold pincfg_mux. The ioctl paths hold the lock,
> but the EXTTS, PPS and periodic-output sysfs stores do not.
> 
> Take pincfg_mux around the three sysfs callbacks. Leave existing
> validation, permission checks and callback error handling unchanged.
> Return -ERESTARTSYS if lock acquisition is interrupted.
> 
> Developed with coding-assistant support during review and validation.
> 
> Fixes: 62582a7ee783 ("ptp: Avoid deadlocks in the programmable pin code.")
> Link: https://lore.kernel.org/r/179579937722.3135.2568812643544816671@kernel.org
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
> ---
>   drivers/ptp/ptp_sysfs.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
