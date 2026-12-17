Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534776;
	b=fRdjku84hCKEVuoYk4azxCbEhDPOUBEnXrPyKcNluBvFU8PZQuTNVnOOVmJTN45ugCnL
	 //823u/IUUKEegs3N8hlLhDprrSFnZzO4VqjrmKBFEIQyUyuHYX/uNlb2BltaU5NemAzJ
	 hkMVHdHakkjQUjaU7FCxW0AQbNVL2o4J9Xxqu/SllGQQiblDzSmnjt4S3xpWy66OgO08s
	 JEeOaiQV18vxSZwB7zvbtuw0MuGW1cb/K4NKUPQwRhIzFa5R1vngjW4pIO5V6Eua/2eNS
	 U0nyQD/qcloUCzNjsgHGNZhs1+Jbd8nQ35PDs2nD422ar++j5PQTUCzZwaISx1QLLCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
	b=pTSsww5EwoyClEXHUNO/jUSxSrsA67uss1CIUoiS4E6I4irTx2QsS65jlDEliNCxEcg8
	 kLj52TUSsYaS8HHvAfCoOmXiFLVTUtZJlM5v/VG6yh6HQhe4Tly+tmVyk0lxuaKz/UI+z
	 hPK6d8qBzvdSN7hz+Mg8c/V30LHymzmczGCErvms4/Rc8z2EVLyd51ftPG7LdTcP53EkE
	 HgUKSlh6ZeNRToj8DDsc/mROgOLZLmfkHs3pW/xV0I38+pxV62yXYE0uU3s92AXqipsdD
	 Wvu/u03bAkt1o7ZB+0vQI8ILIn8UV/WjUk/v6WAzjkUED+sB+fG6nqkHiHKW1ZsgwFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqW7NeLH;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76824606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76824606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqW7NeLH
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so1628314c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534776; x=1798139576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
        b=QqW7NeLHFHnwgIvbROXxrH3iSIAlrAtoDPukF+AfRVt7pNYGYOp/af6925mF5HEN9U
         ooEPWwCrkDxvxjCLKPFWdn/ST7iq9+t7sjC28cbvMpC8EHKIVQO/Ekh072MQsAUCTaJg
         292PM4JZpy/2R/7oEGccmvNhiwR+9rBFz3XNe/c+NRxfGwnzubquvYT+e6KSJ6BDBhW2
         iw/x9KH3GefFequUAwbZ6A0sAyJe0d7HgPbIYEuQDB//GJyigYOFyALW8Y6aZ/Ee4rVG
         KppWEI58Wrjwx2smJp64n8O+WT8ewPL/7NUF6twIZQbZsH1yypoCK+oxEjD0nSWBv+Wd
         csMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534776; x=1798139576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
        b=LH6/3+BAsYJyKjSFnBvdoPORgJmsY7rjVRc9xt2+hUfEwPpodtpqmNTgTfh34W4mEz
         XHN0i/D/n4P21whSmI8zc6HBC3NabHAuG5XCBmOI2zR4icUcGIjsRouwZC7nDbJHx7Je
         LYWbWPhsMPEE8jZojXsROKkOBnnq7rDmoXA2vRWrGSu6xVv9R1qXX2gJTpVYY+8x+3N1
         hVx4E+eJ7OO7VP1DngCPQB1REu00PRsxiDoYXbsTcYdLgZjEKAkFWf92woUI9k2J9Fdi
         3hnT4+d6DsSdtcRxhmmhAueHmGXW3UZS18VvX0Mq6gqXlhXxh4rAHAt28qtheuKNXQPg
         bi+A==
X-Gm-Message-State: AB4q+uGUDXT4DlJHQj/IuBUKwHZ4vVAvbghYSKF9sNdXNbKuAnw6Kl2F
	FRqUEXkmOtywMXlTsH0G6VtXQODWjR6loVA5JroBwk3pbYzAP/Iz6vlXC7ef5g==
X-Gm-Gg: AZFdTZejW+ime5aVOZukfqRPVcaR2l13RsqTHj0Ua5QuG3W4lRsk5sTvzOEO9U0pxM3
	HHP1IjyVzpXviaBsXBzQZ1Sr48m75tRIK3qkk3pz/FMX7KjKQEgdXc07ONLs440CrvizcWb5ngM
	M/nx6GeLJuXUwe95n8vZwi4y9THbSH3PPOQgODukJ4/MpYltBh+Nex3SvBXBKYWmT+fNb9yWbga
	CGIyJ+HPT/Zk+6d0O4lphVF0rZr2S6Vbh33Z83Z92RSAwe2rxoctRJJ4DC/d/sxAVEcd8RLwVCp
	isR43nctRAk5D2cEGQIPJzWq/9a+q4MbaVu0oJK8fXasAqAfAaOTGKUaHhbq6rH1HWCnI745IwO
	gHB34IDGdb0L5AZr4k8L5iqBjsc8DYKWiP2hm6v0s3FCweriDxpHOIpOrs4c/ahRCMpVjDyKNoB
	xBFTHQoEgCmLmbTcg5zUEz+N7qjDVPAebaykU3DsSFWYVulkIXJraPlTmdabK6fPAWZfmZ0BeTW
	XrNWygfElu+FYg0dAbfRXy31C8JzLkxbaB0jHkLIqXX5B4w0Z21PR5ptJFTKNJaTbCUt8Il032O
	nvDlGkNIAd459QIltPqOTnU1zmYJc/qDsnRidHKTRqMLzaZsoygUMOyxsV73NQMhpBJhsIyyNTM
	WpaS6OKZGG03FJS1H6TrMoSYTIoSHFmn3m7Su2uoV3mw=
X-Received: by 2002:a05:701a:cb9c:10b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1bc0c200d7emr2421855c88.28.1797534775403;
        Thu, 17 Dec 2026 11:12:55 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm19616040c88.1.2026.12.17.11.12.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:12:55 -0800 (PST)
Message-ID: <0e4fa3b5-34b2-4bcf-b872-8ca2c6a5dcc0@gmail.com>
Date: Thu, 17 Dec 2026 11:12:53 -0800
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
Subject: Re: [PATCH net-next v3 09/11] selftests: drv-net: tc_flower_police:
 Test policing across reconfiguration
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-10-mohsin.bashr@gmail.com>
 <179751861251.3147.4921095422360279164@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751861251.3147.4921095422360279164@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> [Severity: Medium]
> Will this ksft_eq() give a false failure on drivers that round the
> requested ring size up to a descriptor multiple?
> 
> The cur // 2 fallback ignores any step the hardware needs. Some drivers
> accept a request that isn't aligned, round it up, and return success, so
> the KsftXfailEx path above never runs. For example:
> 
> drivers/net/ethernet/intel/i40e/i40e_ethtool.c:i40e_set_ringparam() {
>      ...
> 	new_rx_count = ALIGN(ring->rx_pending, I40E_REQ_DESCRIPTOR_MULTIPLE);
>      ...
> }
> 
> drivers/net/ethernet/intel/ice/ice_ethtool.c:ice_set_ringparam() {
>      ...
> 	new_rx_cnt = ALIGN(ring->rx_pending, ICE_REQ_DESC_MULTIPLE);
> 	if (new_rx_cnt != ring->rx_pending)
> 		netdev_info(netdev, "Requested Rx descriptor count rounded up to %d\n",
>      ...
> }
> 
> Both multiples are 32.
> 
> Take an XL710 or E810 port with the RX ring set to the maximum of 8160.
> Doubling would go over rx-max, so the test asks for 4080. The driver
> programs 4096 and returns 0. rings_get() then reports 4096, and
> ksft_eq(4096, 4080) fails before any policing traffic is sent. E830 does
> the same thing: its max is 8096, the test asks for 4048, and the driver
> programs 4064.
> 
> In general, any ring size above rx-max / 2 that is an odd multiple of 32
> hits this. The result is a FAIL unrelated to police offload, and the check
> that the policer survives the resize never runs.
> 
> Could the test compare against the size the device reports after the set,
> or pick a new size that is still aligned?
> 
>> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +    _check_rate(got, RATE_MBIT, "after ring resize")
> 
> [ ... ]
> 

As replied on v1, this follows ring_reconfig.py, which also checks the 
exact ring size it set.

Furthermore, the halving path is only taken when the ring is already 
above half of rx-max. For i40e and ice, the default sizes are powers of 
two, so doubling them stays aligned.
