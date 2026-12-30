Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589704;
	b=AY/0vBCyCvnyY+gPFVPYnRnIws5JzzjVhMdv5F1jrA1Dk4MFpAc8VULMiFWZ06//64AX
	 TJN+dbGvz2hKnupuiJ738vLhKeKS5+kW2BfrbIOca7y9MGMufHMPqAfaOFtSFyLShrf7s
	 GWKt7jXNfpGkyi8jDqvmlJGWcw6wiQ/d4ama0xF2v2MyjonBS7HiTuqVLyF46qurnaDDZ
	 Dq1qlpuMib6DDoipyvgyU8xhNoFxOSuhu5CaR5SX2rIAvGKWbuHtHjnl1tzaC6qENWB9h
	 iRWIzQmva0ezEk13d64r+Bm42fh2jgWvPTHaDyxJwTPzxRzGi6bvJcmvchhFAjIpBeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u+50znocMn1f0c3d1VoYno47bU3FkMNV4hp1/uQDRlQ=;
	b=g9dnNU6Av7VePemZDRFxVlXc8/wuypH+k6C/U+9vlZMqB3pcPxMp303n/fyPceT+BJSR
	 56B9SBSBdfUUkEAe27OAbvEYLFrh2UsWVx3SBm2W/yAH5uPY+4CKzuIMuuhNW7RiTixRz
	 mQxm1X/37Z68+TZjT4wvgOTokHrUON/raBZjPGT1LR+lVYqD9aPw1C/8zjyEll/5z4CGQ
	 XspOkm3zzdVf4I3ndOsCOkuTfZ0EQuEly19v0FWSZ1VqchbJ9Uy9N+59kt/XX0Y4QjARN
	 LzLjT0U51iM0FWwTbfdwdBtDg5oGsi2NFK7k+FYORMFi3mwudUb1DmAUe8WRtnvYsdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m56+0Dt+;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12774606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12774606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m56+0Dt+
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so44356315e9.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798589702; x=1799194502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u+50znocMn1f0c3d1VoYno47bU3FkMNV4hp1/uQDRlQ=;
        b=m56+0Dt+nPIgCJGAif97/hRA+0HZM19sVvA85tvEAJ3xkePW/yyH0d+gTczUBdXyka
         dZYjWxEfWPNCSMsVY8w9gv+eBZ2AKp/d2WX8qjBsZsv62c6BZSzsrsmG6YplHqi1kaCG
         1D6RXslpxDh2K+NSRIY/Lf5TI7ky2CwL+rfj8zT6mxXg42iLaDOIveWtHOq0dkRCC2xB
         ZsvHwJ6vzJd7MWqk9ASK26F4t1A7cUoRiWMb3okH+YRWiUa0jkVUZ4krb7B9mFq4b/r/
         r/kio5VtcAw+zKzOOwMkFv9F+mpdG3RkZgqtYW8i6nnSUv/m8SNrR94vtUAnFKrAGkeT
         q4iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589702; x=1799194502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u+50znocMn1f0c3d1VoYno47bU3FkMNV4hp1/uQDRlQ=;
        b=e9A9HYnlzh8oX1UU6b0n97wOQENC+/wj6R0aaJOwJWA3krJIYCKOjNw/2SNbj3uGZh
         uNsEf7jmR8rbFhHuICAJg2igAFkj3QkRDO9ySqwUMIfR+Ub+X4InC1dZyoMNrR1948/M
         6ZkJRrc0MGkL4Z9QAKAIKGqiT3QrwcB52t70+lD6iL5FfsQYmScexpGg0JrQCvX5j5cy
         ih1HGbJR0RAh3J7+TQ2ZYwdAgrj7pALFmR2TM+3NdU2XxWCS8Czi2SA/cG3Hu5uqPF0C
         aLiFVCg9xM0485B0dJpxCQBK5iC53pSSqbo2wNrN2R3F9vZkLMg9Mk5GX4F/TscutOl9
         Vz2A==
X-Forwarded-Encrypted: i=1; AL+hErHiacPFCOEkOD0AIkNg1J0TeJ++EuRkgBwGOvedDkBV74gvm/3bfPFlluJPwUxuYLOoxbonIx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6pyDk2Iwp8JO86wieGsR7wWJx9XWKXfrMwc6bkFX19Ma5Yijl
	2sjeo9TwY7S21Oed+HK3Z6XzL/GvM8B8eyy68Qpu5k3BuZXprDq3WiX2
X-Gm-Gg: AZFdTZdejV97HjNx6pjnmId2ZEg0RuCGDyDX2/xwgMaVOyAw6UKRiIsVioHEvtvLiId
	jb4rDDGek2lBVBBldG+1cJFKNuJvTPCvX2p/0A0XS0h3F8Qpa8Kb06JtRnayfu2uGzlpXOnDs8J
	tG5saBRgrbUu96WmTLxOhAmmVSfECq3uQqJrLO8uSmmXNI3UwsxPGWJoMyeiQGYqthbKB4ChNdm
	YFFXhwXn30Bk2swvMR2SkJcJfeKAS6bXI4jxx4OD9uCnscpiBaOIJDGxsrB/9vrkXZpmZM6Hbga
	nYeWjxCDxGj2tNFz3T761WxI1nyqvJQBzvuG+d7nCECwzsVUbVnF4mM42RNg0Hvssyhar4G/wQW
	YJiLuEFSWMp2MA3UyPMYe1e529k+0aXHiIlrhoYh8S5HLYy92R87rrjoy1ns/ezZQe4fq42JkIQ
	TUVJyXWKHAgA5KpKS1iXQqvwDMssB4HPbX9bpZltuyIzMoBmsCBfG25ihtw24xoUkhmXni0j1fy
	1CEyqXtv4YQAdi+ViObHBI9DOOG8Sb7oVhM3tCiAH4fRJOdV+EyAIO28yBXkTu1s0hJZsItrJ9B
	x121sVDZU0AQs7mTDnOkk0o59GbU/9Tbw/9z6ULbeNYxvgxopeX4BLgUFstz
X-Received: by 2002:a05:600c:4e91:b0:4bd:a2ff:c0c6 with SMTP id 5b1f17b1804b1-4bdcf8bfc73mr366241215e9.32.1798589702270;
        Tue, 29 Dec 2026 16:15:02 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm506148315e9.10.2026.12.29.16.15.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 16:15:01 -0800 (PST)
Message-ID: <0fda1834-81af-4d37-951d-00a6841a20f8@gmail.com>
Date: Wed, 30 Dec 2026 03:14:59 +0300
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
Subject: Re: [PATCH net] tun: purge the write queue when a detached queue is
 closed
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
References: <20261228202335.412249-1-omermetekaya0@gmail.com>
 <20261229181558-mutt-send-email-mst@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <20261229181558-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/30/26 02:16, Michael S. Tsirkin wrote:
> On Mon, Dec 28, 2026 at 11:22:35PM +0300, Ömer Mete Kaya wrote:
>> A queue detached with IFF_DETACH_QUEUE still accepts packets from
>> tun_get_user(), and with rx-frames set they can stay in sk_write_queue.
>> When the file is then closed, __tun_detach() skips tun_queue_purge() for a
>> detached queue. The queued skbs hold sk_wmem_alloc, so the socket, the
>> skbs and the netns are leaked.
>>
>> Purge the queue in that case too.
>>
>> Found with Sashiko. Tested in QEMU with vhost-net
>> leaving one batched packet on a detached queue: the netns was never
>> released before and is released after the change.
>>
>> Fixes: 5503fcecd49f ("tun: rx batching")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> 
> 
> This has a potential to break workflows where people
> detach reattach and currently do not experience any
> packet loss, right?
> 

detach and reattach do not reach this line. The branch is only taken
while clean is true, and the only caller that passes it is
tun_chr_close(). IFF_DETACH_QUEUE calls __tun_detach(tfile, false), and
IFF_ATTACH_QUEUE goes through tun_attach(). After the last close nobody
can reattach the queue, so these packets could never be delivered. And
tested both cases, with one packet batched by vhost-net on a
detached queue. reattach, then send another packet: both packets are
received, 3 of 3 runs, with and without the patch. close: the netns is
leaked in 5 of 5 runs without the patch, 0 of 5 with it.

Thanks,
Mete

> or for the benefit of an issue no one has seen
> "found with sashiko".
> 
> 
>> ---
>>  drivers/net/tun.c | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/net/tun.c b/drivers/net/tun.c
>> index a177a35ee..2780a8512 100644
>> --- a/drivers/net/tun.c
>> +++ b/drivers/net/tun.c
>> @@ -643,6 +643,7 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
>>  		tun_set_real_num_queues(tun);
>>  	} else if (tfile->detached && clean) {
>>  		tun = tun_enable_queue(tfile);
>> +		tun_queue_purge(tfile);
>>  		sock_put(&tfile->sk);
>>  	}
>>  
>> -- 
>> 2.43.0
>>

