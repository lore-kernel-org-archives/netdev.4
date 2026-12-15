Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336448;
	b=bYR+33RqxUFv+ZJgUtVgSrsfvbd6PZnnezwggazA+RbaTzyaRPdDcP06HyGkgcmiyECo
	 PBP8F+89SDFdb8npOQBT1phRetxqfflhcpZzdZJfIe9LQ7m5J6BmmRHKzhE/vgpdlRrRX
	 kaJucILaB8/DrcsMdpOnGCu36tHUf6tBUR0y/6cje89DuKRW8ymCWIMKEdNkAH2r+Gnek
	 KjbLsaAKyfNtmsH6dQfn8whRMvr05r1R3hfFZY7962cpEFLC0BX+u1yRqqWr1iI2x4FGO
	 ikQloisa6TaEPDwE6PmTVfY2SrSDKGWmQAr/3NmvBY5mcI4r9qnaJlJpIcrbaFAMRUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
	b=D8poEPD5w/XM2tDYVVEdJMaQpqiZR8RGCKG/C+byLDB8guEZ/oC1GuVrosx4RyJBYJtU
	 ldxh2NwavYoh3DmkW7Cf1DAe5eBvLNECEaSYiWD0KQHWBdPNMjCyganR/7L7G/WKe7c0t
	 4iCbWKiqfO+Cqj4MVxxDAcX8VUXxxyTWlv06odPKAzrPt2D5xbpNZqRu15OF3eFqDsIsY
	 Pbn8XBo9zjbvnaQd+yMPG/kAovM1KU9f7VqVRSILT0QSvNC5o62Cv3ruVml/yQqoriCAh
	 e07kKsfJMKYWXMVesYE8XqCdGBmm8ei8zLMJcvSWzek3RQ3o5PKTWAc2aHsc9bfsVOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB1A606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB1A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0621eec70so6288795ad.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797336446; x=1797941246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=juxai4V1NXRiDvUAxt4vZE4mEtgtvZZszhpzOIXtpwixCtKnSY6pKmYjQBGyJ9F83O
         YOUreuApzmmfUed7FRNfb+OifijNOPbSY0/WQJjae7Otu2xmcCQt0xEh2D/5lA1XBlIb
         JSwRHs1AyGJaLCVcxgMTnzvp99Wqh41WGIkJIEdbLUSBfLPVVXBJr6n3PtR7rOEsc7zS
         r4eKwi1sZ3KgHrTw4/cwov5CAmilMXYYS4Cv6Edu8+wfK3PvpXLJcKVoETbDqFdU1jhh
         zS5z7aXMdbVViIYq6dttDhYqBDTDb1UoEeCzahztkmih/OPSQb402cNo6YJfKuoBaEk7
         YFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336446; x=1797941246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=0iLGla2GahedpLGanioZq26dU/hzeirpjZxLwN700Bue04KNqzc/qrkk5AccB2vPV8
         6HFSAPJaLAd6cnlD42MsaDn6p43OepdhBWxmrssObIKaLhpQv0boJe50Njsi05hTktnR
         0F+bYyJo3lhlFC2UTKx29JbLZyBkvtNcf8GkVASeIhvg9MEwFpywPsaDIv71lPUOcuQ9
         srkmC4WarXkOxdzZeR63tced6UMwZqmnXgqesLwaS7JiPqLbZMMFJP9YFEOHQm/24wUa
         ochNNbFElkl+M/LuaWR1MsYyXNWxZ4IJ8YDpCwO5oJKPriBgIarXb0IKdh8ipWb6gSzm
         HczA==
X-Forwarded-Encrypted: i=1; AL+hErEWimPikCTIxJgyhYsHV7ajwADp0giauOYfK14a6PpfP4oU3A7Pof38hNWG4jakC0yNvhbezNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM5iQzBoS2WKpudVospiqDZsHnaEDIbiV+qHoUvq0xCLNX7VC2
	++6gf0fPZB+YKsOcQ50u3Nwkc6ZUdwF7nvhO0+g6qxb1xFe0MuPYfcwrjRPdGtqGh2k=
X-Gm-Gg: AZFdTZcD0jzRth/TJArBJAfI+W+qObsAnJAuUczjuFIdENsggw3OlJuM25i0ZODC/Zw
	WLln1yA9AX/vD1emA+rSGxzysMq6HuaZXLJpI0l4UhxuXEb1QnG7BxjacKjVNgatpi/5p/j5pCV
	a46aONsZUsOZo9wTxARGPkRMK4NGQJ80H9ftNlTMoceyRWbbQolLFCZcVz16oD0inyVckblJkp+
	0LpYcZpgzmlRKwgsxbfJjbs8rjcFmPssb4+jKdGobDCvoEbt7XMZ0Zke/NuorR3vfc02UV7pRCO
	CoS1uBxybT3fBdNtnNOC/pdn0yp/B9nzaZmdh6TFBkFFLUIaL+QfM72aLSrQ61ieoHSZE63IsNl
	T6gZS7KbKfVsFStefoCQyVGddJdSU6LLLm0skMZM2CWLtJVk1JZR100lqrVhNFws7zJAxPhNA+b
	74KnL17atGxEBwQXBIC45lKTMmb1TEWU2U6GkQjk0esgrn/I7pgbOJzhSxCPwdyU3RGaXXL6nR8
	MTNCj6qPtZht4WmMwns/OBilZkaEutFIM3fThXpm6jiyKQ1NgN0BmcGChDN0L6z2MuSllaDNubo
	Kb90qt6y/VuOfXLccgyCilGs8+MIDxGGIPRvTezhJzmh8HEZoHS/JFTWYgpfJrxWQvIppTkVEb2
	KhVM43n69pkBKELb25ph6olWsl+oGzidTcX3/ApNekuswYGQq
X-Received: by 2002:a17:903:3245:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f504803b67mr19050295ad.34.1797336445941;
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2d55asm17205835ad.25.2026.12.15.04.07.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Message-ID: <e9363a74-b2f0-435f-bf07-0edd9d0f0b0a@kernel.dk>
Date: Tue, 15 Dec 2026 05:07:23 -0700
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
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:39 AM, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 04:56:24PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> I've applied these now, thanks!  Let's see if testing has any problems,
> and if you want to address the sashiko comments, feel free to send
> follow-on patches.

Thanks! I'll go over the emails and see if anything warrants a followup
fix, and if so, send that out.

-- 
Jens Axboe
