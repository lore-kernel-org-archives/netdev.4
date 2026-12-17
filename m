Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533806;
	b=B0dXpfTTgTq/EHbokC9YqoiMUOdu+8qTTAzO+ueeQ1RF73ZQ2zpd3n3QZVctp8p5Ii3o
	 g23ArcyGgUz+zFpWgH3umD/7W6C4vvA6lQT0brK6DjVn1pri4tGob674bWWCbLWArlcFT
	 paMzNxCzMRf1196OGFqEgibG96B0I+qiiNM9Ob3NDRSX62OV69bctsurItsQqzfEweY8Z
	 2aTm/ZQhGb6skJY7my0iix+q02rEOnkVbOJiQ4ATREh9JHkgOZ869bpTbLTrv95VGI6Ze
	 tOQ9oN3IIC0CuOz2NJbl1KLX5rW4WaPirdEwJpGYF6OsNRGRtgk2Pw1j3rd9iEhaJPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qGWhnEL0FYnGdFIfG+gtUKgnReHQV5MJObR8FflBAIg=;
	b=gwpwCKCyN1x4tmXvoeQsND6kg0AhYBWJElBUf++30umwXGvWHpo4ccfpOTzCiK9ELFQ2
	 cB1MJK0z3fQqsfN6BhF/DhrkImSFwf6UtMNla0H3doIbUL98hCBOPN5JFZ1KIMZqwoo6j
	 dDzYuOskVotT2ZDlLZvRD47XXeMou5+VsgeVGV/sxytLuqnJMQQElkqbQC7n01ZgZ+qBc
	 GtIg2/3F8YhcIB0vuQuyYj0YVuk31Br+D0ZJ9AWXebT4I4HtGUt7T/94/ZYvFfV7EkzAp
	 bQi0OuWM9sR1tQjsnoL+pWH21mvwvY8obxHDG9zCqoVkBN/4bzu3at/xVrPZ1mQQ4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyYGqhg9;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7782A606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7782A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyYGqhg9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1672354eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533805; x=1798138605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGWhnEL0FYnGdFIfG+gtUKgnReHQV5MJObR8FflBAIg=;
        b=UyYGqhg91EQOoyG7Yk9TCDsZF374tTVPFeq9vhrH1eYQgU8gTZWDnc0LzELjkA2gCh
         2qCRuS/5e+4FrOWhr7b/YCS+bPqjw2hpHWOdqVCQY7GeG7oMM3jSQByjIlqF7cJyp2WN
         nGlaNUmT33xV8vZZo3Io8+LdzwzMdROueJH6mQHad/h+clJ33FkW0E8BCtfO+aRibvAG
         OlfQoGie04TkifqUzKu/wQ36dyUyT/MCeFTJeNfw90WVsvuTumJBlcUmpcyW6FXAqfWR
         3i0PJUvjvFuov70sAnHpUirWBjOBLpLsKPvYqZkzhyjswCOmQHe+0S4U57hv2kIPHuQT
         44+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533805; x=1798138605;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGWhnEL0FYnGdFIfG+gtUKgnReHQV5MJObR8FflBAIg=;
        b=E8NV0f0RSRGo0LXW+cOaov9I/BrCV2LGcUd59BUdeLr0O7hTznVrcjr3jV2ROHx+Dz
         tlS44cjTN/uDq3SiEOCCPrlyn0PW6/jP1u75ACzWnAiVwNedTc9EKWQMayDJKZNF7Oll
         4mub4uNbUK93fHuwEfj9R9LUcqIFYAyKrs6czzQRKOHSR4ioa/j5WHFbwUPgICyvtmOr
         FHDNmbQfxETpJMuDrWMadiB/g95iknKNPnW7VEHfAlmubQL1w20XcfXH5YghB+1pUa/F
         g+5iUv6K3axr9QjIPXXTyh2Ej7KNwQxhJxUHzkNVi2OuvW7Rq6orM1MrZsZGiSW5aT2r
         xJaQ==
X-Gm-Message-State: AB4q+uHWjs+rnwFGboFv0ifvOAbLzGRs4WQdBmLuzMytu3pPq03VD4fL
	e1HQYQjwW+eg1S9oU4O7SrYhuyekXkDOdAHPBXOkGytJe9Iyp3B3eAHi
X-Gm-Gg: AZFdTZcbi0hhIGI6hTJ3lhN9seXgTRifUwpxdcVMT8Soy/HO8zPKRSMGXSn5NFgFfcu
	fek1xk6eqqAZEZTf1LFML3JQRkXdlgGCHYfEnv1/JtOkVzrxbIShGC4azkhWINGhV1fODZWSXU3
	nPTq+isANj+UcKbHmSnjreLfNTBuJy4LtNW8kjHRBNXc3N8yMMqZJ/CsVPvJD2uDJKOrAB3v8W0
	pbCQcRjklW5SFBtkpCrclal0gyl4BQYv/j8T7mym39Ohw+b9RNCvmQaLLGdYBa5BUOpaUJtW5n8
	9Xqr23fs12Z3HPS6rNOA+Qt2DvGN0JOwhuBzXEFtvf0e9S3vLpVaDoZC2hssHxqpSEahpSZLDcM
	TjnXKZHEzfOGwHQJ50NaJRZd99/I6h4xETke12eOC43wbzMieogJQRNaqACZHGJNGLmFEGyPGnF
	kSdROS1loMhKekhrOroUd5SX6Lywyz23G5lukwMJ+I1uJhec9IDi5tFYqclnic8Ee0ieNhi3I3Q
	V6mLPN1Zz1VTH1L/L5IhSMLLMFt/birdblohevxpgGMj8k1wvydY/gtoRLdRej4PoWLpPlfLZRC
	+xoOqi+USL3rF4HIxxQiqNcvZUVZ19tSFusn6l5sQhwrxJCoQK0VSmdOSBt/mlN8yeYnmzskcVi
	/9vKixp9rxltLa8WplKrexXhpNVGXV0s0PkHdJpuKOKM=
X-Received: by 2002:a05:7300:6d06:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a72595bc4mr3843515eec.9.1797533804270;
        Thu, 17 Dec 2026 10:56:44 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm24124277eec.8.2026.12.17.10.56.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:56:43 -0800 (PST)
Message-ID: <75bafd45-ad23-40fd-9543-9ae072217d40@gmail.com>
Date: Thu, 17 Dec 2026 10:56:43 -0800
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
Subject: Re: [PATCH net-next v3 07/11] selftests: drv-net: tc_flower_police:
 Test multiple policers
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-8-mohsin.bashr@gmail.com>
 <179751861128.3147.1161313515664534011@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751861128.3147.1161313515664534011@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] police_shared_action() in
>    tools/testing/selftests/drivers/net/hw/tc_flower_police.py checks the…
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test multiple policers
> 
> This commit adds three tests to tc_flower_police.py: police_independent,
> police_shared_action and police_priority. They check that a device keeps
> separate policers apart, shares a policer when rules use the same action
> index, and applies overlapping rules in priority order. A new helper,
> _iperf3_flows(), runs two iperf3 UDP flows at the same time.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> index 95f99bf0e1991..0940a25c29f3c 100755
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> @@ -381,6 +382,99 @@ def police_params(cfg, action, expect):
>>       _check_rate(got, expect, "policed flow")
>>   
>>   
>> +def _iperf3_flows(cfg, dsts, bw_mbit):
>> +    runners = [Iperf3Runner(cfg, port=port, server_ip=dst)
>> +               for dst, port in zip(dsts, rand_ports(len(dsts)))]
>> +    servers, clients = [], []
>> +    try:
>> +        for runner in runners:
>> +            servers.append(runner.start_server(json=True))
>> +        for runner in runners:
>> +            clients.append(runner.start_client(background=True,
>> +                                               duration=MEASURE_SEC, omit=1,
>> +                                               udp_mbit=_payload_mbit(bw_mbit),
>> +                                               length=UDP_PAYLOAD))
> 
> [ ... ]
> 
>> +    return [_rx_mbit(server.stdout) for server in servers]
> 
> [ ... ]
> 
>> +def police_shared_action(cfg):
> 
> [ ... ]
> 
>> +    total = sum(_iperf3_flows(cfg, [dst1, dst2], RATE_MBIT * 4 // 5))
>> +    _check_rate(total, RATE_MBIT, "aggregate of shared action")
> 
> [Severity: Medium]
> Can this check fail on a device that shares the policer correctly?
> 
> Each value that _iperf3_flows() returns is a _rx_mbit() average taken over
> that server's own non-omitted intervals. The two clients are started one
> after the other with background=True. On a remote host each one gets its
> own ssh Popen and its own iperf3 control handshake, so nothing limits the
> start gap d between them.
> 
> Once the first flow stops, the later flow runs alone for about |d| seconds
> at its full 80 Mbit/s offered rate. That is below the 100 Mbit/s policer,
> so none of it is dropped, and all of it falls inside that flow's measured
> window. The sum then comes out at roughly:
> 
>      100 + |d| * (80 - s_late) / MEASURE_SEC
> 
> Here s_late is the later flow's share of the policer while both flows are
> running.
> 
> The commit message says:
> 
>      The second flow starts slightly later, so with a shared
>      action the sum reads a few percent high, within the 10% tolerance.
> 
> That seems to hold only when d is small and the split is roughly fair.
> The docstring itself notes that a shared policer does not guarantee a fair
> share.
> 
> With s_late = 50, the 110 Mbit/s upper bound is crossed once |d| is above
> about 1.67s. With s_late = 20, it is crossed once |d| is above about
> 0.83s. If |d| is above 1s, the earlier flow also runs alone for part of
> its own window, which adds to the bias.
> 
> Would it be more robust to measure both flows over a common time window,
> for example by trimming the intervals to the overlap, or to synchronize
> the client starts?
> 

Right. The thing is clients are started back to back in the background, 
and the gap is only the difference between the two ssh connects and 
iperf3 handshakes which I expect to be a few ms maybe?. Even at 100 ms 
that adds about 1 Mbit/s to the sum, which is well within the tolerance.

In my testing on mlx5 over ssh, the sum was measured 99.6–99.7 Mbit/s.
