Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874996;
	b=h0kJaKV14djj3/lEvA4qHtj39ZjJR8TxMqZs0KYRFsLpfSuXQCl0ZjsNzUv2JL9kHBhF
	 pcwvtvoom2ATxYkoc2ypXxtk4GiXbKfZZvCHIcAe2FFYmhe9Mnt55iz0lRTsGqukAQVlz
	 Jxz5BvYOHFEAUUxf/+aAf1curi8kSayj0BKSmmDUvhQwOrXRlFEVb6RADKQY4m14skd0o
	 6gn4M57ZFgHa+lQFlTum3Sm9oDNbT8c9lTt0QE7I2RAAIEyda7FGjnZGQogXE919wjVru
	 HhWGm/pWJQAkAT8vMNe+QOrc48YmzIh+VE5ivGmD2rrFICvZBDVlW8H9u4P6eCjZe1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p+6MZXkQ9BVuOM8FIag8z3nAZKEBKoZpEms0TzU86ME=;
	b=ge9evGmG/kTYzO9Hbseqz0/J8lhS0w1xoXHSVd19YVqyfT5htCbWbTNdgfjA1eljmFo9
	 lKFsTpUrWdi0dp4HJw5HYr8k43y88Vsxzv4sSrgMYdYl5KQoTt2WHrC6nMz8h+1XPEu9I
	 ZPv20SRu+3LosTjCalNcvkCWofzo1NBe3l4w8gf66Zxe4ThFU4wSbkqPIt9KYbkayQJHm
	 /X/2b2sn/XE8auI/7e9TtNk6/KTvviSF5nV5xQiWOw6dB6rvgS7ve0Q9ypVRKejDtRNmU
	 5zV4XTL7sYOZ4OYNM1CfRkt2yK8wwlViORx6LwoSrjFn9UoBJJb+hrvaH/aaV047j4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=F2X7SLHo;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B306606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 07:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B306606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=F2X7SLHo
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso64786625e9.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 23:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798874994; x=1799479794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p+6MZXkQ9BVuOM8FIag8z3nAZKEBKoZpEms0TzU86ME=;
        b=F2X7SLHoQRMXKnrtm6BMs3kDrSmARrZPXQAxR6p1Ugj7sJKWv1DWv8tMCqchBlA9p6
         E5rfr8mt1BGrKchbwHNCnqlTV6EwNcCZA1TLpOdVCE/xM8R0G8YlLIaAyDmrMK+8aCrE
         MHY4llCaxis3s+tm4dbZ5RF4gOf+U86kvoOJkn+4XnOD3eiGniRq313iHbtv0l9ijvUC
         1sNzBjmBFXHrVYrL0QH2NHVqG5/72ZHVzdXj5Ud+WeJ31KGJREYbD1e+5z/8mtm8Yebi
         z3jyADzTXSpqUd1IQRL3FahPkFbSDLC5W2K/1UZCwkfsrfm4Q01JzQbTW9koUarld7C0
         66MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874994; x=1799479794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+6MZXkQ9BVuOM8FIag8z3nAZKEBKoZpEms0TzU86ME=;
        b=VoRrAaP4hxCDmP2aP00RVFsr1bzcmV9Oay41G5JD2AdlH4udzrkH/p46PhPAn0WYXG
         UeUL9HsMYRAK87cy1Waa5FFG1z8Moig8J9dO0/VeqUOc1OlsqaQZ21WU1R+nLlTwG6kK
         9zLpz2UMK0vXoNe6KOR5TyDObA6xPVjN8nWh6+i7yOx06BK+QOi9/h792sv336JJjUK6
         hS6k1DL2O8IAQcyi64VGFypnes35DQjrvZDwNPP/MMUE6RmdDkoSSMvg0Cp5C16HElB/
         BrURBpbMZ24TmWd1oNEV8b7BdHfyyj1oteP8YOFt3GHwHrbpdWkr9zBood5LI8vEL121
         1O1Q==
X-Forwarded-Encrypted: i=1; AL+hErHq6NxrWsd0UkgJr6LtIoRfpOl0MeONXbS6DIgWoUuWVL2fC15TtYJHQRXO4pCEjPADI4uJjWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsH5ArE6jA5qRQ00yOhFtIHgZzODag2KrL0/Iq6PcVkKCnpa7p
	wHEyVkyNGcHVhhPtiJ2YCRr64Gs+C+T033MImGqvPInGROwembPpR1ERTQdNHsA2bFY=
X-Gm-Gg: AZFdTZfZ5VTyvcaCJncYqKLYCJGLdKvSkDJQC9t0YA+7fgmPfmA5bkHRg7yEqUXgSUs
	hVGwx+6SDM+VPvfZVCqEwV7WeOisad8ZA8fV/yXlgEaLKx9QjsjhC25zsMy1vOVSNkTRElnb1X6
	2B8VZVWs/g1yAyrKGTGC/bNdVhtgFCnEGeUnOx4761lt9v+NIxdzP67Xk/U8MvTo1BUq0VGaEiD
	XB2B9ovcAyQrII+teIDOR789AgdTOO8F4phiH+gNPTmOMXKPGEmfEoffGaRKINe5qjY9pyaCE6R
	j+Em5R5naal4kwK1BivqLAIv5EqGAHAGGe2XpkUQuuBUE4cMSRVa3FSVFs9N07TmNjmKvxsvtju
	WNj3voN9d1DxQKCSIM4F8ItnLwusiQQ03NyYJmj3PMWyXD0vju+4ZUdGCFLysrLU4lUZ4Hi9EFg
	LIOApKGzEMuwWSygLVLordxfe+CWG0DSGd10/GcFlUpjbvCuM9uA3Gz2uxTMRYCBhu4V+RXFmcA
	XTGEk62pGOk0tQkmyrsbNldyr1ATiF+s+VgEGekOCUDCcNAwBHIBTJVJfdtzs3yEu0rBGr2oofl
	MWfl0T3zmjuiP26SHNHACr+1gQdbAMZ8XNx6Os2yJ3I6QLy1CWoe6TClU95h+zisOUi7N0OlsiD
	1Pif/Pl6S+3I/rlx2OUpHqQ5v
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr565851825e9.27.1798874994009;
        Fri, 01 Jan 2027 23:29:54 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm705145995e9.2.2027.01.01.23.29.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 23:29:53 -0800 (PST)
Message-ID: <24ec7db6-202c-4e9c-9c27-337c22a00007@blackwall.org>
Date: Sat, 2 Jan 2027 09:29:52 +0200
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
Subject: Re: [PATCH net] net: bridge: reschedule FDB GC work on STP topology
 change
To: Tao Gong <gongtao0607@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org
References: <20270102062752.62114-1-gongtao0607@gmail.com>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20270102062752.62114-1-gongtao0607@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/01/2027 08:27, Tao Gong wrote:
> When kernel STP enters topology change, hold_time() drops from
> br->ageing_time (default 300s) to br->forward_delay, but br->gc_work
> stays scheduled according to the old hold time. Stale FDB entries may
> therefore not be purged during the topology change window, and become
> valid again once it ends.
> 

[snip]
Hi,
The change looks correct to me, but I think it should target net-next. This is
quite a corner case: it needs the in-kernel STP, an indirect failure (local port
going down already flushes its entries) and a receiver which stays completely
silent. The entry still ages out normally and it has been like this since 2010.
The patch also changes behaviour for everyone using kernel STP, so I'd prefer
not to rush it to net. Please drop the stable Cc as well.

A few more comments:

- Mention in the commit message that every topology change will now
   flush dynamic entries idle for longer than forward_delay, causing
   more unknown unicast flooding. Kernel STP has no edge ports (unlike RSTP)
   so any port going into forwarding can trigger it.

- If the topology change starts while br_fdb_cleanup is running, the
   mod_delayed_work at its end can overwrite the immediate run with the
   old, longer delay. It's harmless and hard to hit, but rearming with
   queue_delayed_work in br_fdb_cleanup can avoid it.

- checkpatch complains about the Assisted-by tag:
     WARNING: Non-standard signature: Assisted-by:
     ERROR: Unrecognized email address: 'LLM'
   The tag is no longer used see commit 1e035297ffda ("docs: remove
   Assisted-by references") and drop it. You can describe how the tools were
   used below the --- line instead.

TBH although it is in a slow path and follows the standard, I'm not convinced
it is even worth it as the side effect of more flooding during TC would be felt
more than the fix because the use case is very uncommon. We definitely need to
revisit the GC cleanup floor though, I have a net-next patch that would avoid
too many unnecessary calls per second in some scenarios.

Thanks,
  Nik

--
pw-bot: cr
